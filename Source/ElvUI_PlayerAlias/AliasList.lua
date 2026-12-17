local _, A = ...
local E = A.E
local kind = 'MortoizePlayerAliasList'

-- Only visible, complete row slots have keys and active mouse handlers. Native
-- ScrollFrame clipping alone does not bound child button hit regions on 3.3.5.
function A:AliasListControl()
 local gui = E and E.Libs and E.Libs.AceGUI or (LibStub and LibStub('AceGUI-3.0', true))
 if not (gui and gui.RegisterWidgetType and gui.RegisterAsWidget) then return end
 if (gui:GetWidgetVersion(kind) or 0) < 2 then
  gui:RegisterWidgetType(kind, function()
   local frame = CreateFrame('Frame', nil, UIParent)
   if frame.SetTemplate then frame:SetTemplate('Transparent') end
   local viewport = CreateFrame('Frame', nil, frame)
   local bar = CreateFrame('Slider', nil, frame)
   bar:SetOrientation('VERTICAL');bar:SetWidth(12)
   bar:SetPoint('TOPRIGHT',-4,-32);bar:SetPoint('BOTTOMRIGHT',-4,4)
   bar:SetMinMaxValues(0,0);bar:SetValueStep(1);bar:SetValue(0)
   local thumb=bar:CreateTexture(nil,'OVERLAY');thumb:SetTexture(1,.82,0,.85);thumb:SetSize(12,24);bar:SetThumbTexture(thumb)
   bar:SetBackdrop({bgFile='Interface\\Buttons\\WHITE8X8'});bar:SetBackdropColor(0,0,0,.4)
   local widget={type=kind,frame=frame,scroll=viewport,content=viewport,scrollbar=bar,rows={},values={},order={},offset=0}
   frame.obj=widget
   local function hideTooltip(row)
    if GameTooltip:GetOwner()==row then GameTooltip:Hide() end
   end
   local function label(parent)
    local text=parent:CreateFontString(nil,'OVERLAY','GameFontHighlightSmall')
    if text.FontTemplate then text:FontTemplate() end
    text:SetJustifyH('LEFT');text:SetHeight(20)
    if text.SetWordWrap then text:SetWordWrap(false) end
    return text
   end
   widget.headers={label(frame),label(frame),label(frame)}
   function widget:AcceptMouse(row)
    if self.disabled or not row.key or not row:IsShown() then return false end
    if MouseIsOver then
     if not MouseIsOver(viewport) then return false end
     local parent=self.frame:GetParent()
     for _=1,12 do
      if not parent then break end
      local owner=parent.obj
      if owner and owner.type=='ScrollFrame' and owner.scrollframe and not MouseIsOver(owner.scrollframe) then return false end
      parent=parent:GetParent()
     end
    end
    return true
   end
   function widget:RefreshRows()
    if not self.capacity then return end
    self.maximum=math.max(0,#self.order-self.capacity)
    self.offset=math.max(0,math.min(math.floor(self.offset+.5),self.maximum))
    for i=1,self.capacity do
     local row=self.rows[i]
     if not row then
      row=CreateFrame('Button',nil,viewport);self.rows[i]=row
      row:SetHighlightTexture('Interface\\QuestFrame\\UI-QuestTitleHighlight')
      row.labels={label(row),label(row),label(row)}
      row:SetScript('OnClick',function(button)if self:AcceptMouse(button) then self:Fire('OnValueChanged',button.key) end end)
      row:SetScript('OnEnter',function(button)
       if not self:AcceptMouse(button) then return end
       GameTooltip:SetOwner(button,'ANCHOR_RIGHT');GameTooltip:AddLine(self.values[button.key] or '',1,1,1,true);GameTooltip:Show()
      end)
      row:SetScript('OnLeave',hideTooltip)
      row:EnableMouseWheel(true);row:SetScript('OnMouseWheel',function(_,delta)self:MoveScroll(delta)end)
     end
     local key=self.order[self.offset+i]
     if row.key~=key then hideTooltip(row) end
     row.key=key;row:ClearAllPoints();row:SetHeight(self.rowHeight)
     row:SetPoint('TOPLEFT',viewport,'TOPLEFT',0,-(i-1)*self.rowHeight)
     row:SetPoint('TOPRIGHT',viewport,'TOPRIGHT',0,-(i-1)*self.rowHeight)
     for n,text in ipairs(row.labels)do
      if text.FontTemplate then text:FontTemplate()end
      text:ClearAllPoints();text:SetPoint('LEFT',row,'LEFT',self.columns[n]+4,0);text:SetWidth(math.max(20,self.sizes[n]-12));text:SetHeight(self.textHeight)
     end
     if key then
      row.labels[1]:SetText(A:DisplayName(key));row.labels[2]:SetText(A.records[key] or '')
      row.labels[3]:SetText(A.sources[key]=='manual' and A.Translate('Manual','Kézi') or A.Translate('Automatic','Automatikus'))
      row:Show();row:EnableMouse(not self.disabled)
      if self.disabled then row:Disable()else row:Enable()end
      if key==self.value then row:LockHighlight()else row:UnlockHighlight()end
     else hideTooltip(row);row:Hide();row:Disable();row:EnableMouse(false)end
    end
    for i=self.capacity+1,#self.rows do local row=self.rows[i];hideTooltip(row);row.key=nil;row:Hide();row:Disable();row:EnableMouse(false)end
    self.updatingBar=true;bar:SetMinMaxValues(0,self.maximum);bar:SetValue(self.offset);self.updatingBar=nil
    bar:EnableMouse(not self.disabled)
    if self.maximum>0 then bar:Show()else bar:Hide()end
   end
   function widget:Reflow()
    if self.reflowing then return end
    self.reflowing=true
    local height=20
    for _,header in ipairs(self.headers)do
     if header.FontTemplate then header:FontTemplate()end
     height=math.max(height,math.ceil(header:GetStringHeight()))
    end
    self.textHeight=height;self.rowHeight=height+4
    local available=math.max(0,self.frame:GetHeight()-height-12)
    self.capacity=math.min(20,math.floor(available/self.rowHeight))
    local scrolling=#self.order>self.capacity
    local width=math.max(80,self.frame:GetWidth()-(scrolling and 28 or 12))
    self.columns={0,width*.37,width*.74};self.sizes={width*.37,width*.37,width*.26}
    viewport:ClearAllPoints();viewport:SetPoint('TOPLEFT',4,-height-8);viewport:SetSize(width,self.capacity*self.rowHeight)
    bar:SetPoint('TOPRIGHT',-4,-height-8)
    for i,header in ipairs(self.headers)do
     header:ClearAllPoints();header:SetPoint('TOPLEFT',self.frame,'TOPLEFT',self.columns[i]+8,-4);header:SetHeight(height);header:SetWidth(math.max(20,self.sizes[i]-12))
    end
    self:RefreshRows();self.reflowing=nil
   end
   function widget:FitHeight()
    -- Use the owning ScrollFrame's viewport, never its auto-sized content.
    local parent=self.frame:GetParent();local available
    for _=1,12 do
     if not parent then break end
     local owner=parent.obj
     if owner and owner.type=='ScrollFrame'and owner.scrollframe then available=owner.scrollframe:GetHeight();break end
     parent=parent:GetParent()
    end
    local height=available and available>0 and math.max(140,math.min(520,available-170))or 360
    if self.frame:GetHeight()~=height then self:SetHeight(height)end
   end
   function widget:OnWidthSet()self:FitHeight();self:Reflow()end
   function widget:OnHeightSet()self:Reflow()end
   function widget:MoveScroll(delta)
    if self.disabled then return end
    self.offset=self.offset-delta*2;self:RefreshRows()
   end
   function widget:SetList(values,sorting)
    self.values=values or {};self.order={}
    if sorting then for _,key in ipairs(sorting)do if self.values[key]then self.order[#self.order+1]=key end end
    else for key in pairs(self.values)do self.order[#self.order+1]=key end;table.sort(self.order,function(a,b)return tostring(a):lower()<tostring(b):lower()end)end
    self:Reflow()
   end
   function widget:SetValue(value)self.value=value;self:RefreshRows()end
   function widget:SetLabel(value)self.label=value end
   function widget:SetMultiselect()end
   function widget:SetDisabled(value)
    self.disabled=value;self.frame:SetAlpha(value and .5 or 1)
    if value then for _,row in ipairs(self.rows)do hideTooltip(row)end end
    self:RefreshRows()
   end
   function widget:OnAcquire()
    self.offset=0;self.value=nil;self.disabled=false;self.frame:SetAlpha(1);self:SetHeight(360)
    self.headers[1]:SetText(A.Translate('Character','Karakter'));self.headers[2]:SetText('Main / alias');self.headers[3]:SetText(A.Translate('Source','Forrás'))
    self:Reflow()
   end
   function widget:OnRelease()
    self.values={};self.order={};self.value=nil;self.offset=0
    for _,row in ipairs(self.rows)do hideTooltip(row);row.key=nil;row:Hide();row:Disable();row:EnableMouse(false)end
    bar:Hide()
   end
   frame:SetScript('OnShow',function()widget:FitHeight();widget:Reflow()end)
   bar:SetScript('OnValueChanged',function(_,value)if not widget.updatingBar and not widget.disabled then widget.offset=value;widget:RefreshRows()end end)
   for _,target in ipairs({viewport,bar})do target:EnableMouseWheel(true);target:SetScript('OnMouseWheel',function(_,delta)widget:MoveScroll(delta)end)end
   return gui:RegisterAsWidget(widget)
  end,2)
 end
 return kind
end
