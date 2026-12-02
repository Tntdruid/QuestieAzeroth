---@type l10n
local l10n = QuestieLoader:ImportModule("l10n")

local staticPopup = {
    -------------------------------------------------------------------------------------------
    -- QuestEventHandler - StaticPopup_Show hook - "DELETE_ITEM" Static Popup
    ["Quest Item %%s might be needed for the quest %%s. \n\nAre you sure you want to delete this?"] = {
        ["ptBR"] = "O item de missão %%s pode ser necessário para a missão %%s. \n\nTem certeza de que deseja excluir isso?",
        ["ruRU"] = "Предмет %%s может понадобиться для задания %%s. \n\nВы уверены, что хотите удалить его?",
        ["deDE"] = "Questgegenstand %%s wird für die Quest %%s benötigt. \n\nMöchtest du ihn wirklich löschen?",
        ["koKR"] = "퀘스트 아이템 %%s 가 %%s 수행을 위해 필요할 수 있습니다. \n\n그래도 해당 아이템을 파괴하시겠습니까?",
        ["esMX"] = "El objeto de misión %%s podría ser necesario para la misión %%s. \n\n¿Estás seguro de que quieres eliminarlo?",
        ["enUS"] = true,
        ["zhCN"] = false,
        ["zhTW"] = "物品 %%s 可能是任務 %%s 會用到。 \n\n是否確定要刪除?",
        ["esES"] = "El objeto de misión %%s podría ser necesario para la misión %%s. \n\n¿Estás seguro de que quieres eliminarlo?",
        ["frFR"] = "L'objet de quête %%s pourrait être nécessaire pour la quête %%s. \n\nÊtes-vous sûr de vouloir supprimer cela ?",
    },
    -------------------------------------------------------------------------------------------
    -- GameVersionError - "QUESTIE_VERSION_ERROR" Static Popup
    ["QuestieAzeroth did not load correctly."] = {
        ["ptBR"] = "QuestieAzeroth não carregou corretamente.",
        ["ruRU"] = "QuestieAzeroth загрузился некорректно.",
        ["deDE"] = "QuestieAzeroth wurde nicht korrekt geladen.",
        ["koKR"] = "QuestieAzeroth가 올바르게 로드되지 않았습니다.",
        ["esMX"] = "QuestieAzeroth no se cargó correctamente.",
        ["enUS"] = true,
        ["zhCN"] = "QuestieAzeroth 未正确加载。",
        ["zhTW"] = "QuestieAzeroth 未正確載入。",
        ["esES"] = "QuestieAzeroth no se cargó correctamente.",
        ["frFR"] = "QuestieAzeroth ne s'est pas chargé correctement.",
    },
    ["The AddOns folder name is likely wrong."] = {
        ["ptBR"] = "O nome da pasta AddOns provavelmente está errado.",
        ["ruRU"] = "Вероятно, имя папки AddOns указано неверно.",
        ["deDE"] = "Der Name des AddOns-Ordners ist wahrscheinlich falsch.",
        ["koKR"] = "AddOns 폴더 이름이 잘못된 것 같습니다.",
        ["esMX"] = "El nombre de la carpeta AddOns probablemente es incorrecto.",
        ["enUS"] = true,
        ["zhCN"] = "AddOns 文件夹名称可能不正确。",
        ["zhTW"] = "AddOns 資料夾名稱可能不正確。",
        ["esES"] = "El nombre de la carpeta AddOns probablemente es incorrecto.",
        ["frFR"] = "Le nom du dossier AddOns est probablement incorrect.",
    },
    ["Rename the folder to QuestieAzeroth"] = {
        ["ptBR"] = "Renomeie a pasta para QuestieAzeroth",
        ["ruRU"] = "Переименуйте папку в QuestieAzeroth",
        ["deDE"] = "Benenne den Ordner in QuestieAzeroth um",
        ["koKR"] = "폴더 이름을 QuestieAzeroth로 바꾸세요",
        ["esMX"] = "Cambia el nombre de la carpeta a QuestieAzeroth",
        ["enUS"] = true,
        ["zhCN"] = "将文件夹重命名为 QuestieAzeroth",
        ["zhTW"] = "將資料夾重新命名為 QuestieAzeroth",
        ["esES"] = "Cambia el nombre de la carpeta a QuestieAzeroth",
        ["frFR"] = "Renommez le dossier en QuestieAzeroth",
    },
    ["so WoW loads QuestieAzeroth.toc."] = {
        ["ptBR"] = "para que o WoW carregue QuestieAzeroth.toc.",
        ["ruRU"] = "чтобы WoW загрузил QuestieAzeroth.toc.",
        ["deDE"] = "damit WoW QuestieAzeroth.toc lädt.",
        ["koKR"] = "WoW가 QuestieAzeroth.toc를 로드하도록 하세요.",
        ["esMX"] = "para que WoW cargue QuestieAzeroth.toc.",
        ["enUS"] = true,
        ["zhCN"] = "以便 WoW 加载 QuestieAzeroth.toc。",
        ["zhTW"] = "讓 WoW 載入 QuestieAzeroth.toc。",
        ["esES"] = "para que WoW cargue QuestieAzeroth.toc.",
        ["frFR"] = "afin que WoW charge QuestieAzeroth.toc.",
    },
    ["Do not rename QuestieAzeroth.toc"] = {
        ["ptBR"] = "Não renomeie QuestieAzeroth.toc",
        ["ruRU"] = "Не переименовывайте QuestieAzeroth.toc",
        ["deDE"] = "Benenne QuestieAzeroth.toc nicht um",
        ["koKR"] = "QuestieAzeroth.toc의 이름을 바꾸지 마세요",
        ["esMX"] = "No cambies el nombre de QuestieAzeroth.toc",
        ["enUS"] = true,
        ["zhCN"] = "不要重命名 QuestieAzeroth.toc",
        ["zhTW"] = "不要重新命名 QuestieAzeroth.toc",
        ["esES"] = "No cambies el nombre de QuestieAzeroth.toc",
        ["frFR"] = "Ne renommez pas QuestieAzeroth.toc",
    },
    ["to Questie.toc."] = {
        ["ptBR"] = "para Questie.toc.",
        ["ruRU"] = "в Questie.toc.",
        ["deDE"] = "in Questie.toc.",
        ["koKR"] = "Questie.toc로.",
        ["esMX"] = "a Questie.toc.",
        ["enUS"] = true,
        ["zhCN"] = "为 Questie.toc。",
        ["zhTW"] = "為 Questie.toc。",
        ["esES"] = "a Questie.toc.",
        ["frFR"] = "en Questie.toc.",
    },
    -------------------------------------------------------------------------------------------
    -- Add new Static Popup translations below. Please reference where it's located.
}

for k, v in pairs(staticPopup) do
    l10n.translations[k] = v
end
