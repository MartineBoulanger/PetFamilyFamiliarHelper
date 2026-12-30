local _, addon = ...

addon.L = addon.L or {}

local L = addon.L

function addon:GetLocalizedString(key)
  return L[key] or key
end

L["LOADED"] =
" - open with |cffFFFF00/pffh|r, or when the addon FamilyFamiliarHelper is not installed/enabled, you can also use |cffFFFF00/ffh|r"
L["KEEP"] = "Keep the window open when pressing Escape"
L["LOCK"] = "Require Shift to move the window"
L["AUTO"] = "Show progress when targeting an unfinished opponent"
L["ONCE"] = "Only once until a different opponent is selected"
L["HIDE"] = "Hide achievement tooltips in the overview"
L["MINIMAP"] = "Show the minimap button"
L["DESCRIPTION"] = "Displays progress on the Family Familiar battle pet achievements."
L["INFO"] = "Left-click to toggle the window. Right-click for settings.\nShift + right-click to reset the window position.\nDrag to move the minimap button."

if GetLocale() == "deDE" then
  L["LOADED"] =
  " – Öffnen mit |cffFFFF00/pffh|r; falls das Addon „FamilyFamiliarHelper“ nicht installiert oder aktiviert ist, kannst du stattdessen auch |cffFFFF00/ffh|r verwenden."
  L["KEEP"] = "Fenster beim Drücken der Escape-Taste geöffnet lassen"
  L["LOCK"] = "Fenster nur bei gedrückter Umschalttaste (Shift) verschiebbar"
  L["AUTO"] = "Fortschritt anzeigen, wenn ein noch nicht abgeschlossener Gegner anvisiert wird"
  L["ONCE"] = "Nur einmal anzeigen, bis ein anderer Gegner ausgewählt wird"
  L["HIDE"] = "Erfolgs-Tooltips in der Übersicht ausblenden"
  L["MINIMAP"] = "Minikarten-Symbol anzeigen"
  L["DESCRIPTION"] = "Zeigt den Fortschritt bei den „Familienbande“-Erfolgen für Haustierkämpfe an."
  L["INFO"] = "Linksklick zum Ein- oder Ausblenden. Rechtsklick für Einstellungen.\nUmschalt + Rechtsklick zum Zurücksetzen der Fensterposition.\nZiehen, um den Minikartenbutton zu verschieben."
end

if GetLocale() == "esES" then
  L["LOADED"] =
  " - abre la ventana con |cffFFFF00/pffh|r; si el addon FamilyFamiliarHelper no está instalado o habilitado, también puedes usar |cffFFFF00/ffh|r"
  L["KEEP"] = "Mantener la ventana abierta al pulsar Escape"
  L["LOCK"] = "Requiere mantener pulsada la tecla Mayús (Shift) para mover la ventana"
  L["AUTO"] = "Mostrar el progreso al seleccionar un oponente contra el que aún no se ha completado el logro"
  L["ONCE"] = "Solo una vez, hasta que se seleccione un oponente diferente"
  L["HIDE"] = "Ocultar las descripciones emergentes (tooltips) de los logros en la vista general"
  L["MINIMAP"] = "Mostrar el botón en el minimapa"
  L["DESCRIPTION"] = "Muestra el progreso de los logros de «Familia de mascotas» (Family Familiar)."
  L["INFO"] = "Clic izquierdo para mostrar u ocultar la ventana. Clic derecho para abrir los ajustes.\nMayús + clic derecho para restablecer la posición de la ventana.\nArrastra para mover el botón del minimapa."
end

if GetLocale() == "esMX" then
  L["LOADED"] =
  " - abre la ventana con |cffFFFF00/pffh|r; si el addon FamilyFamiliarHelper no está instalado o habilitado, también puedes usar |cffFFFF00/ffh|r"
  L["KEEP"] = "Mantener la ventana abierta al pulsar Escape"
  L["LOCK"] = "Requiere mantener pulsada la tecla Mayús (Shift) para mover la ventana"
  L["AUTO"] = "Mostrar el progreso al seleccionar un oponente contra el que aún no se ha completado el logro"
  L["ONCE"] = "Solo una vez, hasta que se seleccione un oponente diferente"
  L["HIDE"] = "Ocultar las descripciones emergentes (tooltips) de los logros en la vista general"
  L["MINIMAP"] = "Mostrar el botón en el minimapa"
  L["DESCRIPTION"] = "Muestra el progreso de los logros de «Familia de mascotas» (Family Familiar)."
  L["INFO"] = "Clic izquierdo para mostrar u ocultar la ventana. Clic derecho para abrir los ajustes.\nMayús + clic derecho para restablecer la posición de la ventana.\nArrastra para mover el botón del minimapa."
end

if GetLocale() == "frFR" then
  L["LOADED"] =
  " - ouvrez avec |cffFFFF00/pffh|r ; si l'addon FamilyFamiliarHelper n'est pas installé ou activé, vous pouvez également utiliser |cffFFFF00/ffh|r"
  L["KEEP"] = "Maintenir la fenêtre ouverte lors de l'appui sur la touche Échap"
  L["LOCK"] = "Nécessiter la touche Maj pour déplacer la fenêtre"
  L["AUTO"] = "Afficher la progression en ciblant un adversaire non encore vaincu"
  L["ONCE"] = "Une seule fois, jusqu'à ce qu'un autre adversaire soit sélectionné"
  L["HIDE"] = "Masquer les infobulles des hauts faits dans l'aperçu"
  L["MINIMAP"] = "Afficher le bouton sur la minicarte"
  L["DESCRIPTION"] =
  "Affiche la progression des hauts faits de combat de mascottes liés à la série « Famille de mascottes »."
  L["INFO"] = "Clic gauche pour afficher ou masquer la fenêtre. Clic droit pour les paramètres.\nMaj + clic droit pour réinitialiser la position de la fenêtre.\nFaites glisser le bouton de la minicarte pour le déplacer."
end

if GetLocale() == "itIT" then
  L["LOADED"] =
  " - apri con |cffFFFF00/pffh|r; in alternativa, se l'addon FamilyFamiliarHelper non è installato o abilitato, puoi usare |cffFFFF00/ffh|r"
  L["KEEP"] = "Mantieni la finestra aperta premendo Esc"
  L["LOCK"] = "Richiedi il tasto Shift per spostare la finestra"
  L["AUTO"] = "Mostra i progressi quando si seleziona un avversario non ancora completato"
  L["ONCE"] = "Una sola volta, finché non viene selezionato un avversario diverso"
  L["HIDE"] = "Nascondi i tooltip degli obiettivi nella panoramica"
  L["MINIMAP"] = "Mostra il pulsante sulla minimappa"
  L["DESCRIPTION"] = "Visualizza i progressi negli obiettivi per le lotte tra mascotte della serie 'Family Familiar'."
  L["INFO"] = "Clic sinistro per mostrare o nascondere la finestra. Clic destro per le impostazioni.\nMaiusc + clic destro per ripristinare la posizione della finestra.\nTrascina per spostare il pulsante della minimappa."
end

if GetLocale() == "koKR" then
  L["LOADED"] =
  " - |cffFFFF00/pffh|r 명령어로 창을 열 수 있습니다. 'FamilyFamiliarHelper' 애드온이 설치되어 있지 않거나 활성화되지 않은 경우에는 |cffFFFF00/ffh|r 명령어를 사용할 수도 있습니다."
  L["KEEP"] = "Esc 키를 눌러도 창을 닫지 않음"
  L["LOCK"] = "Shift 키를 누른 상태에서만 창 이동 가능"
  L["AUTO"] = "아직 완료하지 않은 상대를 대상으로 지정하면 진행 상황 표시"
  L["ONCE"] = "다른 상대를 선택하기 전까지 한 번만 표시"
  L["HIDE"] = "개요에서 업적 툴팁 숨기기"
  L["MINIMAP"] = "미니맵 버튼 표시"
  L["DESCRIPTION"] = "'가족의 친구(Family Familiar)' 전투 애완동물 업적의 진행 상황을 표시합니다."
  L["INFO"] = "좌클릭으로 창을 열거나 닫습니다. 우클릭으로 설정을 엽니다.\nShift + 우클릭으로 창 위치를 초기화합니다.\n드래그하여 미니맵 버튼을 이동합니다."
end

if GetLocale() == "ptBR" then
  L["LOADED"] =
  " - abra usando |cffFFFF00/pffh|r; caso o addon FamilyFamiliarHelper não esteja instalado ou ativado, você também pode usar |cffFFFF00/ffh|r"
  L["KEEP"] = "Manter a janela aberta ao pressionar Esc"
  L["LOCK"] = "Exigir Shift para mover a janela"
  L["AUTO"] = "Mostrar progresso ao selecionar um oponente ainda não derrotado"
  L["ONCE"] = "Apenas uma vez, até que um oponente diferente seja selecionado"
  L["HIDE"] = "Ocultar dicas (tooltips) de conquistas na visão geral"
  L["MINIMAP"] = "Exibir botão no minimapa"
  L["DESCRIPTION"] =
  "Exibe o progresso nas conquistas de batalha de mascotes da categoria 'Família Familiar' (Family Familiar)."
  L["INFO"] = "Clique esquerdo para mostrar ou ocultar a janela. Clique direito para abrir as configurações.\nShift + clique direito para redefinir a posição da janela.\nArraste para mover o botão do minimapa."
end

if GetLocale() == "ruRU" then
  L["LOADED"] =
  " — откройте с помощью команды |cffFFFF00/pffh|r; если же аддон FamilyFamiliarHelper не установлен или отключен, можно также использовать |cffFFFF00/ffh|r"
  L["KEEP"] = "Не закрывать окно при нажатии клавиши Escape"
  L["LOCK"] = "Перемещение окна только при удерживании клавиши Shift"
  L["AUTO"] = "Показывать прогресс при выборе противника, для которого достижение еще не выполнено"
  L["ONCE"] = "Показывать только один раз, пока не будет выбран другой противник"
  L["HIDE"] = "Скрывать подсказки к достижениям в общем обзоре"
  L["MINIMAP"] = "Показывать кнопку у мини-карты"
  L["DESCRIPTION"] = "Отображает прогресс выполнения достижений серии «Семейные питомцы» (Family Familiar)."
  L["INFO"] = "Левая кнопка мыши — показать или скрыть окно. Правая — открыть настройки.\nShift + правая кнопка мыши — сбросить положение окна.\nПеретащите кнопку на мини-карте, чтобы переместить её."
end

if GetLocale() == "zhCN" then
  L["LOADED"] =
  " - 使用 |cffFFFF00/pffh|r 打开；若未安装或未启用插件 FamilyFamiliarHelper，也可使用 |cffFFFF00/ffh|r"
  L["KEEP"] = "按下 Esc 键时保持窗口开启"
  L["LOCK"] = "需按住 Shift 键才能移动窗口"
  L["AUTO"] = "当目标为尚未完成成就的对手时，显示进度"
  L["ONCE"] = "仅显示一次，直到选择其他对手"
  L["HIDE"] = "在概览中隐藏成就提示信息"
  L["MINIMAP"] = "显示小地图按钮"
  L["DESCRIPTION"] = "显示“家族熟手”(Family Familiar) 宠物对战成就的进度。"
  L["INFO"] = "左键点击显示或隐藏窗口。右键点击打开设置。\n按住 Shift 并点击右键可重置窗口位置。\n拖动可移动小地图按钮。"
end

if GetLocale() == "zhTW" then
  L["LOADED"] =
  " - 使用 |cffFFFF00/pffh|r 開啟；若未安裝或啟用 FamilyFamiliarHelper 插件，也可使用 |cffFFFF00/ffh|r"
  L["KEEP"] = "按下 Esc 鍵時保持視窗開啟"
  L["LOCK"] = "需按住 Shift 鍵才能移動視窗"
  L["AUTO"] = "鎖定尚未完成的對手時顯示進度"
  L["ONCE"] = "僅顯示一次，直到選取其他對手為止"
  L["HIDE"] = "在總覽中隱藏成就提示資訊"
  L["MINIMAP"] = "顯示小地圖按鈕"
  L["DESCRIPTION"] = "顯示「家族寵物大師」(Family Familiar) 戰鬥寵物成就的進度。"
  L["INFO"] = "左鍵點擊顯示或隱藏視窗。右鍵點擊開啟設定。\n按住 Shift 並點擊右鍵可重設視窗位置。\n拖曳可移動小地圖按鈕。"
end
