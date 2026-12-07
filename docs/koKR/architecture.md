# 메모리와 ElvUI 연동

PlayerAlias는 ElvUI Chat에 전달하는 표시 이름을 바꾸고 원래 플레이어 대상과 GUID는 유지합니다. 메시지 내용 속 이름을 바꾸지 않으며 별도의 장비 데이터베이스를 만들거나 점수를 계산하지 않습니다.

짧게 유지하는 추가 정보 캐시는 최대 48개 항목을 각각 최대 2초 보관합니다. 캐시에 없는 정보 조회는 초당 최대 8회입니다. 대화가 많으면 일부 줄에 이름만 나타날 수 있습니다. InspectData 정보와 명단 변경으로 추가 정보가 무효화될 수 있습니다. 쪽지에서 읽은 별칭 목록은 별도입니다.

다른 애드온은 ElvUI[1]:GetPlayerAlias(name, realm)과 RegisterPlayerAliasCallback을 사용할 수 있습니다. 같은 함수 참조로 UnregisterPlayerAliasCallback을 호출하면 등록을 해제합니다. 등록 즉시 콜백을 실행하지는 않습니다. 공유 표는 읽기 전용이며 점수 표시는 별칭 API와 구분됩니다.
