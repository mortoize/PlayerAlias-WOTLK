local _, A = ...
local E = A.E
local kind = 'MortoizePlayerAliasList'

-- A single-select AceConfig control. Rows are owned by this widget and clipped
-- by its ScrollFrame; the native EC leaf owns the surrounding page scroll.
function A:AliasListControl()
 local gui = E and E.Libs and E.Libs.AceGUI or (LibStub and LibStub('AceGUI-3.0', true))
 if not (gui and gui.RegisterWidgetType and gui.RegisterAsWidget) then return end
 if not gui:GetWidgetVersion(kind) then
  gui:RegisterWidgetType(kind, function()
   local frame = CreateFrame('Frame', nil, UIParent)
   frame:SetHeight(240)
   if frame.SetTemplate then frame:SetTemplate('Transparent') end
   local scroll = CreateFrame('ScrollFrame', nil, frame)
   scroll:SetPoint('TOPLEFT', 4, -26);scroll:SetPoint('BOTTOMRIGHT', -4, 4)
   local content = CreateFrame('Frame', nil, scroll);scroll:SetScrollChild(content)
   local widget = {type=kind,frame=frame,scroll=scroll,content=content,rows={},values={},order={},offset=0}
   frame.obj=widget
   local function label(parent)
    local text=parent:CreateFontString(nil,'OVERLAY','GameFontHighlightSmall')
    if text.FontTemplate then text:FontTemplate() end
    text:SetJustifyH('LEFT');text:SetHeight(20)
    if text.SetWordWrap then text:SetWordWrap(false) end
    return text
   end
   widget.headers={label(frame),label(frame),label(frame)}
   function widget:Reflow()
    local width=math.max(120,self.frame:GetWidth()-12)
    local columns={0,width*.37,width*.74};local sizes={width*.37,width*.37,width*.26}
    local height=20
    for _,header in ipairs(self.headers)do
     if header.FontTemplate then header:FontTemplate()end
     height=math.max(height,math.ceil(header:GetStringHeight()))
    end
    self.rowHeight=height+4
    self.scroll:ClearAllPoints();self.scroll:SetPoint('TOPLEFT',4,-height-8);self.scroll:SetPoint('BOTTOMRIGHT',-4,4)
    for i,header in ipairs(self.headers) do header:ClearAllPoints();header:SetPoint('TOPLEFT',self.frame,'TOPLEFT',columns[i]+8,-4);header:SetHeight(height);header:SetWidth(math.max(20,sizes[i]-12)) end
    self.content:SetWidth(width);self.content:SetHeight(math.max(1,#self.order*self.rowHeight))
    for index,row in ipairs(self.rows) do
     row:ClearAllPoints();row:SetHeight(self.rowHeight);row:SetPoint('TOPLEFT',self.content,'TOPLEFT',0,-(index-1)*self.rowHeight);row:SetPoint('RIGHT',self.content,'RIGHT',0,0)
     for i,text in ipairs(row.labels) do
      if text.FontTemplate then text:FontTemplate()end
      text:ClearAllPoints();text:SetPoint('LEFT',row,'LEFT',columns[i]+4,0);text:SetHeight(height);text:SetWidth(math.max(20,sizes[i]-12))
     end
    end
    self.offset=math.max(0,math.min(self.offset,math.max(0,self.content:GetHeight()-self.scroll:GetHeight())))
    self.scroll:SetVerticalScroll(self.offset)
   end
   function widget:SetList(values, sorting)
    self.values=values or {};self.order={}
    if sorting then for _,key in ipairs(sorting) do if self.values[key] then self.order[#self.order+1]=key end end
    else for key in pairs(self.values) do self.order[#self.order+1]=key end;table.sort(self.order,function(a,b)return tostring(a):lower()<tostring(b):lower()end) end
    for i,key in ipairs(self.order) do
     local row=self.rows[i]
     if not row then
      row=CreateFrame('Button',nil,self.content);self.rows[i]=row
      row:SetHeight(22);row:SetPoint('TOPLEFT',self.content,'TOPLEFT',0,-(i-1)*22);row:SetPoint('RIGHT',self.content,'RIGHT',0,0)
      row:SetHighlightTexture('Interface\\QuestFrame\\UI-QuestTitleHighlight')
      row.labels={label(row),label(row),label(row)}
      row:SetScript('OnClick',function(button)if not self.disabled then self:Fire('OnValueChanged',button.key) end end)
      row:SetScript('OnEnter',function(button)
       GameTooltip:SetOwner(button,'ANCHOR_RIGHT');GameTooltip:AddLine(self.values[button.key] or '',1,1,1,true);GameTooltip:Show()
      end)
      row:SetScript('OnLeave',function(button)if GameTooltip:GetOwner()==button then GameTooltip:Hide() end end)
     end
     row.key=key;row.labels[1]:SetText(A:DisplayName(key));row.labels[2]:SetText(A.records[key] or '')
     row.labels[3]:SetText(A.sources[key]=='manual' and A.Translate('Manual','Kézi') or A.Translate('Automatic','Automatikus'))
     row:Show()
    end
    for i=#self.order+1,#self.rows do self.rows[i].key=nil;self.rows[i]:Hide() end
    self:Reflow();self:SetValue(self.value);self:SetDisabled(self.disabled)
   end
   function widget:SetValue(value)
    self.value=value
    for _,row in ipairs(self.rows) do
     if row.key and row.key==value then row:LockHighlight() else row:UnlockHighlight() end
    end
   end
   function widget:SetLabel(value)self.label=value end
   function widget:SetMultiselect()end
   function widget:SetDisabled(value)
    self.disabled=value;self.frame:SetAlpha(value and .5 or 1)
    for _,row in ipairs(self.rows) do if value then row:Disable() else row:Enable() end end
   end
   function widget:OnAcquire()
    self.offset=0;self.value=nil;self:SetDisabled(false);self.frame:SetHeight(240)
    self.headers[1]:SetText(A.Translate('Character','Karakter'));self.headers[2]:SetText('Main / alias');self.headers[3]:SetText(A.Translate('Source','Forrás'))
   end
   function widget:OnRelease()
    self.values={};self.order={};self.value=nil;self.offset=0
    for _,row in ipairs(self.rows) do
     if GameTooltip:GetOwner()==row then GameTooltip:Hide() end
     row.key=nil;row:Hide()
    end
   end
   frame:SetScript('OnSizeChanged',function()widget:Reflow()end)
   frame:SetScript('OnShow',function()
    local parent=frame:GetParent();local available=parent and parent:GetHeight() or 420
    frame:SetHeight(math.max(120,math.min(240,available-180)));widget:Reflow()
   end)
   scroll:EnableMouseWheel(true);scroll:SetScript('OnMouseWheel',function(_,delta)
    widget.offset=math.max(0,math.min(widget.offset-delta*(widget.rowHeight or 24)*2,math.max(0,content:GetHeight()-scroll:GetHeight())));scroll:SetVerticalScroll(widget.offset)
   end)
   return gui:RegisterAsWidget(widget)
  end,1)
 end
 return kind
end
