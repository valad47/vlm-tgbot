--!strict
local network = require_shared("network")
local json = require_shared("json")
local task = require_shared("task")
local io = require_shared("io")
local color = require_shared("color")
local signal = require_shared("signal")
local types = require("tgbot_types")

export type Update = types.Update
export type CommandUpdate = Update & {message: types.Message}
export type Message = types.Message
export type BusinessConnection = types.BusinessConnection
export type BusinessMessagesDeleted = types.BusinessMessagesDeleted
export type MessageReactionUpdated = types.MessageReactionUpdated
export type MessageReactionCountUpdated = types.MessageReactionCountUpdated
export type InlineQuery = types.InlineQuery
export type ChosenInlineResult = types.ChosenInlineResult
export type CallbackQuery = types.CallbackQuery
export type WidgetQuery = types.WidgetQuery
export type SharedWidgetQuery = types.SharedWidgetQuery
export type ShippingQuery = types.ShippingQuery
export type PreCheckoutQuery = types.PreCheckoutQuery
export type PaidMediaPurchased = types.PaidMediaPurchased
export type Poll = types.Poll
export type PollAnswer = types.PollAnswer
export type ChatMemberUpdated = types.ChatMemberUpdated
export type ChatJoinRequest = types.ChatJoinRequest
export type ChatBoostUpdated = types.ChatBoostUpdated
export type ChatBoostRemoved = types.ChatBoostRemoved
export type ManagedBotUpdated = types.ManagedBotUpdated
export type BotSubscriptionUpdated = types.BotSubscriptionUpdated
export type MessageGenerationStopped = types.MessageGenerationStopped
export type DirectMessagesTopic = types.DirectMessagesTopic
export type User = types.User
export type Chat = types.Chat
export type MessageOrigin = types.MessageOrigin
export type ExternalReplyInfo = types.ExternalReplyInfo
export type TextQuote = types.TextQuote
export type Story = types.Story
export type MessageEntity = types.MessageEntity
export type LinkPreviewOptions = types.LinkPreviewOptions
export type SuggestedPostInfo = types.SuggestedPostInfo
export type RichMessage = types.RichMessage
export type Animation = types.Animation
export type Audio = types.Audio
export type Document = types.Document
export type LivePhoto = types.LivePhoto
export type PaidMediaInfo = types.PaidMediaInfo
export type PhotoSize = types.PhotoSize
export type Sticker = types.Sticker
export type Video = types.Video
export type VideoNote = types.VideoNote
export type Voice = types.Voice
export type Widget = types.Widget
export type Checklist = types.Checklist
export type Contact = types.Contact
export type Dice = types.Dice
export type Game = types.Game
export type Venue = types.Venue
export type Location = types.Location
export type ChatOwnerLeft = types.ChatOwnerLeft
export type ChatOwnerChanged = types.ChatOwnerChanged
export type MessageAutoDeleteTimerChanged = types.MessageAutoDeleteTimerChanged
export type MaybeInaccessibleMessage = types.MaybeInaccessibleMessage
export type Invoice = types.Invoice
export type SuccessfulPayment = types.SuccessfulPayment
export type RefundedPayment = types.RefundedPayment
export type UsersShared = types.UsersShared
export type ChatShared = types.ChatShared
export type GiftInfo = types.GiftInfo
export type UniqueGiftInfo = types.UniqueGiftInfo
export type WriteAccessAllowed = types.WriteAccessAllowed
export type PassportData = types.PassportData
export type ProximityAlertTriggered = types.ProximityAlertTriggered
export type ChatBoostAdded = types.ChatBoostAdded
export type ChatBackground = types.ChatBackground
export type ChecklistTasksDone = types.ChecklistTasksDone
export type ChecklistTasksAdded = types.ChecklistTasksAdded
export type CommunityChatAdded = types.CommunityChatAdded
export type CommunityChatJoined = types.CommunityChatJoined
export type CommunityChatRemoved = types.CommunityChatRemoved
export type DirectMessagePriceChanged = types.DirectMessagePriceChanged
export type ForumTopicCreated = types.ForumTopicCreated
export type ForumTopicEdited = types.ForumTopicEdited
export type ForumTopicClosed = types.ForumTopicClosed
export type ForumTopicReopened = types.ForumTopicReopened
export type GeneralForumTopicHidden = types.GeneralForumTopicHidden
export type GeneralForumTopicUnhidden = types.GeneralForumTopicUnhidden
export type GiveawayCreated = types.GiveawayCreated
export type Giveaway = types.Giveaway
export type GiveawayWinners = types.GiveawayWinners
export type GiveawayCompleted = types.GiveawayCompleted
export type ManagedBotCreated = types.ManagedBotCreated
export type PaidMessagePriceChanged = types.PaidMessagePriceChanged
export type PaidMessagesWaived = types.PaidMessagesWaived
export type PollOptionAdded = types.PollOptionAdded
export type PollOptionDeleted = types.PollOptionDeleted
export type SuggestedPostApproved = types.SuggestedPostApproved
export type SuggestedPostApprovalFailed = types.SuggestedPostApprovalFailed
export type SuggestedPostDeclined = types.SuggestedPostDeclined
export type SuggestedPostPaid = types.SuggestedPostPaid
export type SuggestedPostRefunded = types.SuggestedPostRefunded
export type TonWalletTransfer = types.TonWalletTransfer
export type VideoChatScheduled = types.VideoChatScheduled
export type VideoChatStarted = types.VideoChatStarted
export type VideoChatEnded = types.VideoChatEnded
export type VideoChatParticipantsInvited = types.VideoChatParticipantsInvited
export type WebAppData = types.WebAppData
export type InlineKeyboardMarkup = types.InlineKeyboardMarkup
export type BusinessBotRights = types.BusinessBotRights
export type ReactionType = types.ReactionType
export type ReactionCount = types.ReactionCount
export type WidgetQueryType = types.WidgetQueryType
export type ShippingAddress = types.ShippingAddress
export type OrderInfo = types.OrderInfo
export type PollOption = types.PollOption
export type PollMedia = types.PollMedia
export type ChatMember = types.ChatMember
export type ChatInviteLink = types.ChatInviteLink
export type ChatBoost = types.ChatBoost
export type ChatBoostSource = types.ChatBoostSource
export type MessageOriginUser = types.MessageOriginUser
export type MessageOriginHiddenUser = types.MessageOriginHiddenUser
export type MessageOriginChat = types.MessageOriginChat
export type MessageOriginChannel = types.MessageOriginChannel
export type RichText = types.RichText
export type SuggestedPostPrice = types.SuggestedPostPrice
export type RichBlock = types.RichBlock
export type PaidMedia = types.PaidMedia
export type File = types.File
export type MaskPosition = types.MaskPosition
export type VideoQuality = types.VideoQuality
export type ChecklistTask = types.ChecklistTask
export type InaccessibleMessage = types.InaccessibleMessage
export type SharedUser = types.SharedUser
export type Gift = types.Gift
export type UniqueGift = types.UniqueGift
export type EncryptedPassportElement = types.EncryptedPassportElement
export type EncryptedCredentials = types.EncryptedCredentials
export type BackgroundType = types.BackgroundType
export type Community = types.Community
export type StarAmount = types.StarAmount
export type InlineKeyboardButton = types.InlineKeyboardButton
export type ReactionTypeEmoji = types.ReactionTypeEmoji
export type ReactionTypeCustomEmoji = types.ReactionTypeCustomEmoji
export type ReactionTypePaid = types.ReactionTypePaid
export type WidgetQueryTypeData = types.WidgetQueryTypeData
export type WidgetQueryTypeSignData = types.WidgetQueryTypeSignData
export type WidgetQueryTypeSentTransaction = types.WidgetQueryTypeSentTransaction
export type Link = types.Link
export type ChatMemberOwner = types.ChatMemberOwner
export type ChatMemberAdministrator = types.ChatMemberAdministrator
export type ChatMemberMember = types.ChatMemberMember
export type ChatMemberRestricted = types.ChatMemberRestricted
export type ChatMemberLeft = types.ChatMemberLeft
export type ChatMemberBanned = types.ChatMemberBanned
export type ChatBoostSourcePremium = types.ChatBoostSourcePremium
export type ChatBoostSourceGiftCode = types.ChatBoostSourceGiftCode
export type ChatBoostSourceGiveaway = types.ChatBoostSourceGiveaway
export type RichTextBold = types.RichTextBold
export type RichTextItalic = types.RichTextItalic
export type RichTextUnderline = types.RichTextUnderline
export type RichTextStrikethrough = types.RichTextStrikethrough
export type RichTextSpoiler = types.RichTextSpoiler
export type RichTextDateTime = types.RichTextDateTime
export type RichTextTextMention = types.RichTextTextMention
export type RichTextSubscript = types.RichTextSubscript
export type RichTextSuperscript = types.RichTextSuperscript
export type RichTextMarked = types.RichTextMarked
export type RichTextCode = types.RichTextCode
export type RichTextCustomEmoji = types.RichTextCustomEmoji
export type RichTextMathematicalExpression = types.RichTextMathematicalExpression
export type RichTextUrl = types.RichTextUrl
export type RichTextEmailAddress = types.RichTextEmailAddress
export type RichTextPhoneNumber = types.RichTextPhoneNumber
export type RichTextBankCardNumber = types.RichTextBankCardNumber
export type RichTextTonAddress = types.RichTextTonAddress
export type RichTextMention = types.RichTextMention
export type RichTextHashtag = types.RichTextHashtag
export type RichTextCashtag = types.RichTextCashtag
export type RichTextBotCommand = types.RichTextBotCommand
export type RichTextButton = types.RichTextButton
export type RichTextAnchor = types.RichTextAnchor
export type RichTextAnchorLink = types.RichTextAnchorLink
export type RichTextReference = types.RichTextReference
export type RichTextReferenceLink = types.RichTextReferenceLink
export type RichBlockParagraph = types.RichBlockParagraph
export type RichBlockSectionHeading = types.RichBlockSectionHeading
export type RichBlockPreformatted = types.RichBlockPreformatted
export type RichBlockFooter = types.RichBlockFooter
export type RichBlockDivider = types.RichBlockDivider
export type RichBlockMathematicalExpression = types.RichBlockMathematicalExpression
export type RichBlockAnchor = types.RichBlockAnchor
export type RichBlockList = types.RichBlockList
export type RichBlockBlockQuotation = types.RichBlockBlockQuotation
export type RichBlockExpandableBlockQuotation = types.RichBlockExpandableBlockQuotation
export type RichBlockPullQuotation = types.RichBlockPullQuotation
export type RichBlockCollage = types.RichBlockCollage
export type RichBlockSlideshow = types.RichBlockSlideshow
export type RichBlockTable = types.RichBlockTable
export type RichBlockDetails = types.RichBlockDetails
export type RichBlockMap = types.RichBlockMap
export type RichBlockButtons = types.RichBlockButtons
export type RichBlockAnimation = types.RichBlockAnimation
export type RichBlockAudio = types.RichBlockAudio
export type RichBlockDocument = types.RichBlockDocument
export type RichBlockPhoto = types.RichBlockPhoto
export type RichBlockVideo = types.RichBlockVideo
export type RichBlockVoiceNote = types.RichBlockVoiceNote
export type RichBlockThinking = types.RichBlockThinking
export type PaidMediaLivePhoto = types.PaidMediaLivePhoto
export type PaidMediaPhoto = types.PaidMediaPhoto
export type PaidMediaPreview = types.PaidMediaPreview
export type PaidMediaVideo = types.PaidMediaVideo
export type GiftBackground = types.GiftBackground
export type UniqueGiftModel = types.UniqueGiftModel
export type UniqueGiftSymbol = types.UniqueGiftSymbol
export type UniqueGiftBackdrop = types.UniqueGiftBackdrop
export type UniqueGiftColors = types.UniqueGiftColors
export type PassportFile = types.PassportFile
export type BackgroundTypeFill = types.BackgroundTypeFill
export type BackgroundTypeWallpaper = types.BackgroundTypeWallpaper
export type BackgroundTypePattern = types.BackgroundTypePattern
export type BackgroundTypeChatTheme = types.BackgroundTypeChatTheme
export type WebAppInfo = types.WebAppInfo
export type LoginUrl = types.LoginUrl
export type SwitchInlineQueryChosenChat = types.SwitchInlineQueryChosenChat
export type CopyTextButton = types.CopyTextButton
export type CallbackGame = types.CallbackGame
export type DisabledButton = types.DisabledButton
export type TonWalletCard = types.TonWalletCard
export type WidgetQueryWallet = types.WidgetQueryWallet
export type RichMessageButton = types.RichMessageButton
export type RichBlockListItem = types.RichBlockListItem
export type RichBlockCaption = types.RichBlockCaption
export type RichBlockTableCell = types.RichBlockTableCell
export type UniqueGiftBackdropColors = types.UniqueGiftBackdropColors
export type BackgroundFill = types.BackgroundFill
export type TonWalletCardSticker = types.TonWalletCardSticker
export type BackgroundFillSolid = types.BackgroundFillSolid
export type BackgroundFillGradient = types.BackgroundFillGradient
export type BackgroundFillFreeformGradient = types.BackgroundFillFreeformGradient
export type AreaPosition = types.AreaPosition
export type TonNft = types.TonNft
export type TonNftAttribute = types.TonNftAttribute
export type WebhookInfo = types.WebhookInfo
export type BotFullInfo = types.BotFullInfo
export type ChatFullInfo = types.ChatFullInfo
export type MessageId = types.MessageId
export type ReplyParameters = types.ReplyParameters
export type EphemeralMessageParameters = types.EphemeralMessageParameters
export type InputPollMedia = types.InputPollMedia
export type InputPollOptionMedia = types.InputPollOptionMedia
export type InputPollOption = types.InputPollOption
export type InputChecklistTask = types.InputChecklistTask
export type InputChecklist = types.InputChecklist
export type SuggestedPostParameters = types.SuggestedPostParameters
export type UserProfilePhotos = types.UserProfilePhotos
export type UserProfileAudios = types.UserProfileAudios
export type ReplyKeyboardMarkup = types.ReplyKeyboardMarkup
export type KeyboardButton = types.KeyboardButton
export type KeyboardButtonRequestUsers = types.KeyboardButtonRequestUsers
export type KeyboardButtonRequestChat = types.KeyboardButtonRequestChat
export type KeyboardButtonRequestManagedBot = types.KeyboardButtonRequestManagedBot
export type KeyboardButtonPollType = types.KeyboardButtonPollType
export type ReplyKeyboardRemove = types.ReplyKeyboardRemove
export type ForceReply = types.ForceReply
export type ChatPhoto = types.ChatPhoto
export type ChatAdministratorRights = types.ChatAdministratorRights
export type ChatPermissions = types.ChatPermissions
export type Birthdate = types.Birthdate
export type BusinessIntro = types.BusinessIntro
export type BusinessLocation = types.BusinessLocation
export type BusinessOpeningHoursInterval = types.BusinessOpeningHoursInterval
export type BusinessOpeningHours = types.BusinessOpeningHours
export type UserRating = types.UserRating
export type EmojiType = types.EmojiType
export type EmojiTypeEmoji = types.EmojiTypeEmoji
export type EmojiTypeCustomEmoji = types.EmojiTypeCustomEmoji
export type ChatShareTheme = types.ChatShareTheme
export type ChatShareThemeEmoji = types.ChatShareThemeEmoji
export type ChatShareThemeUniqueGift = types.ChatShareThemeUniqueGift
export type ChatShareThemeBackdrops = types.ChatShareThemeBackdrops
export type ChatShareThemeBackdrop = types.ChatShareThemeBackdrop
export type LocationAddress = types.LocationAddress
export type StoryAreaType = types.StoryAreaType
export type StoryAreaTypeLocation = types.StoryAreaTypeLocation
export type StoryAreaTypeSuggestedReaction = types.StoryAreaTypeSuggestedReaction
export type StoryAreaTypeLink = types.StoryAreaTypeLink
export type StoryAreaTypeWeather = types.StoryAreaTypeWeather
export type StoryAreaTypeUniqueGift = types.StoryAreaTypeUniqueGift
export type StoryArea = types.StoryArea
export type ChatLocation = types.ChatLocation
export type ForumTopic = types.ForumTopic
export type Gifts = types.Gifts
export type OwnedGift = types.OwnedGift
export type OwnedGiftRegular = types.OwnedGiftRegular
export type OwnedGiftUnique = types.OwnedGiftUnique
export type OwnedGifts = types.OwnedGifts
export type BotAccessSettings = types.BotAccessSettings
export type AcceptedGiftTypes = types.AcceptedGiftTypes
export type BotCommand = types.BotCommand
export type BotCommandScope = types.BotCommandScope
export type BotCommandScopeDefault = types.BotCommandScopeDefault
export type BotCommandScopeAllPrivateChats = types.BotCommandScopeAllPrivateChats
export type BotCommandScopeAllGroupChats = types.BotCommandScopeAllGroupChats
export type BotCommandScopeAllChatAdministrators = types.BotCommandScopeAllChatAdministrators
export type BotCommandScopeChat = types.BotCommandScopeChat
export type BotCommandScopeChatAdministrators = types.BotCommandScopeChatAdministrators
export type BotCommandScopeChatMember = types.BotCommandScopeChatMember
export type BotName = types.BotName
export type BotDescription = types.BotDescription
export type BotShortDescription = types.BotShortDescription
export type MenuButton = types.MenuButton
export type MenuButtonCommands = types.MenuButtonCommands
export type MenuButtonWebApp = types.MenuButtonWebApp
export type MenuButtonDefault = types.MenuButtonDefault
export type UserChatBoosts = types.UserChatBoosts
export type SentWebAppMessage = types.SentWebAppMessage
export type SentGuestMessage = types.SentGuestMessage
export type PreparedInlineMessage = types.PreparedInlineMessage
export type PreparedKeyboardButton = types.PreparedKeyboardButton
export type ResponseParameters = types.ResponseParameters
export type InputMedia = types.InputMedia
export type InputMediaAnimation = types.InputMediaAnimation
export type InputMediaAudio = types.InputMediaAudio
export type InputMediaDocument = types.InputMediaDocument
export type InputMediaLink = types.InputMediaLink
export type InputMediaLivePhoto = types.InputMediaLivePhoto
export type InputMediaLocation = types.InputMediaLocation
export type InputMediaPhoto = types.InputMediaPhoto
export type InputMediaSticker = types.InputMediaSticker
export type InputMediaVenue = types.InputMediaVenue
export type InputMediaVideo = types.InputMediaVideo
export type InputMediaVoiceNote = types.InputMediaVoiceNote
export type InputFile = types.InputFile
export type InputPaidMedia = types.InputPaidMedia
export type InputPaidMediaLivePhoto = types.InputPaidMediaLivePhoto
export type InputPaidMediaPhoto = types.InputPaidMediaPhoto
export type InputPaidMediaVideo = types.InputPaidMediaVideo
export type InputProfilePhoto = types.InputProfilePhoto
export type InputProfilePhotoStatic = types.InputProfilePhotoStatic
export type InputProfilePhotoAnimated = types.InputProfilePhotoAnimated
export type InputStoryContent = types.InputStoryContent
export type InputStoryContentPhoto = types.InputStoryContentPhoto
export type InputStoryContentVideo = types.InputStoryContentVideo
export type StickerSet = types.StickerSet
export type InputSticker = types.InputSticker
export type InputRichMessage = types.InputRichMessage
export type InputRichMessageMedia = types.InputRichMessageMedia
export type InputRichBlockListItem = types.InputRichBlockListItem
export type InputRichBlock = types.InputRichBlock
export type InputRichBlockParagraph = types.InputRichBlockParagraph
export type InputRichBlockSectionHeading = types.InputRichBlockSectionHeading
export type InputRichBlockPreformatted = types.InputRichBlockPreformatted
export type InputRichBlockFooter = types.InputRichBlockFooter
export type InputRichBlockDivider = types.InputRichBlockDivider
export type InputRichBlockMathematicalExpression = types.InputRichBlockMathematicalExpression
export type InputRichBlockAnchor = types.InputRichBlockAnchor
export type InputRichBlockList = types.InputRichBlockList
export type InputRichBlockBlockQuotation = types.InputRichBlockBlockQuotation
export type InputRichBlockExpandableBlockQuotation = types.InputRichBlockExpandableBlockQuotation
export type InputRichBlockPullQuotation = types.InputRichBlockPullQuotation
export type InputRichBlockCollage = types.InputRichBlockCollage
export type InputRichBlockSlideshow = types.InputRichBlockSlideshow
export type InputRichBlockTable = types.InputRichBlockTable
export type InputRichBlockDetails = types.InputRichBlockDetails
export type InputRichBlockMap = types.InputRichBlockMap
export type InputRichBlockButtons = types.InputRichBlockButtons
export type InputRichBlockAnimation = types.InputRichBlockAnimation
export type InputRichBlockAudio = types.InputRichBlockAudio
export type InputRichBlockDocument = types.InputRichBlockDocument
export type InputRichBlockPhoto = types.InputRichBlockPhoto
export type InputRichBlockVideo = types.InputRichBlockVideo
export type InputRichBlockVoiceNote = types.InputRichBlockVoiceNote
export type InputRichBlockThinking = types.InputRichBlockThinking
export type InlineQueryResultsButton = types.InlineQueryResultsButton
export type InlineQueryResult = types.InlineQueryResult
export type InlineQueryResultArticle = types.InlineQueryResultArticle
export type InlineQueryResultPhoto = types.InlineQueryResultPhoto
export type InlineQueryResultGif = types.InlineQueryResultGif
export type InlineQueryResultMpeg4Gif = types.InlineQueryResultMpeg4Gif
export type InlineQueryResultVideo = types.InlineQueryResultVideo
export type InlineQueryResultAudio = types.InlineQueryResultAudio
export type InlineQueryResultVoice = types.InlineQueryResultVoice
export type InlineQueryResultDocument = types.InlineQueryResultDocument
export type InlineQueryResultLocation = types.InlineQueryResultLocation
export type InlineQueryResultVenue = types.InlineQueryResultVenue
export type InlineQueryResultContact = types.InlineQueryResultContact
export type InlineQueryResultGame = types.InlineQueryResultGame
export type InlineQueryResultCachedPhoto = types.InlineQueryResultCachedPhoto
export type InlineQueryResultCachedGif = types.InlineQueryResultCachedGif
export type InlineQueryResultCachedMpeg4Gif = types.InlineQueryResultCachedMpeg4Gif
export type InlineQueryResultCachedSticker = types.InlineQueryResultCachedSticker
export type InlineQueryResultCachedDocument = types.InlineQueryResultCachedDocument
export type InlineQueryResultCachedVideo = types.InlineQueryResultCachedVideo
export type InlineQueryResultCachedVoice = types.InlineQueryResultCachedVoice
export type InlineQueryResultCachedAudio = types.InlineQueryResultCachedAudio
export type InputMessageContent = types.InputMessageContent
export type InputTextMessageContent = types.InputTextMessageContent
export type InputRichMessageContent = types.InputRichMessageContent
export type InputLocationMessageContent = types.InputLocationMessageContent
export type InputVenueMessageContent = types.InputVenueMessageContent
export type InputContactMessageContent = types.InputContactMessageContent
export type InputInvoiceMessageContent = types.InputInvoiceMessageContent
export type InputWidgetMessageContent = types.InputWidgetMessageContent
export type InputSharedWidgetMessageContent = types.InputSharedWidgetMessageContent
export type LabeledPrice = types.LabeledPrice
export type ShippingOption = types.ShippingOption
export type RevenueWithdrawalState = types.RevenueWithdrawalState
export type RevenueWithdrawalStatePending = types.RevenueWithdrawalStatePending
export type RevenueWithdrawalStateSucceeded = types.RevenueWithdrawalStateSucceeded
export type RevenueWithdrawalStateFailed = types.RevenueWithdrawalStateFailed
export type AffiliateInfo = types.AffiliateInfo
export type TransactionPartner = types.TransactionPartner
export type TransactionPartnerUser = types.TransactionPartnerUser
export type TransactionPartnerChat = types.TransactionPartnerChat
export type TransactionPartnerAffiliateProgram = types.TransactionPartnerAffiliateProgram
export type TransactionPartnerFragment = types.TransactionPartnerFragment
export type TransactionPartnerTelegramAds = types.TransactionPartnerTelegramAds
export type TransactionPartnerTelegramApi = types.TransactionPartnerTelegramApi
export type TransactionPartnerOther = types.TransactionPartnerOther
export type StarTransaction = types.StarTransaction
export type StarTransactions = types.StarTransactions
export type PassportElementError = types.PassportElementError
export type PassportElementErrorDataField = types.PassportElementErrorDataField
export type PassportElementErrorFrontSide = types.PassportElementErrorFrontSide
export type PassportElementErrorReverseSide = types.PassportElementErrorReverseSide
export type PassportElementErrorSelfie = types.PassportElementErrorSelfie
export type PassportElementErrorFile = types.PassportElementErrorFile
export type PassportElementErrorFiles = types.PassportElementErrorFiles
export type PassportElementErrorTranslationFile = types.PassportElementErrorTranslationFile
export type PassportElementErrorTranslationFiles = types.PassportElementErrorTranslationFiles
export type PassportElementErrorUnspecified = types.PassportElementErrorUnspecified
export type GameHighScore = types.GameHighScore

export type Connection = {Disconnect: () -> ()}
export type Event<T> = {
    Connect: (self: Event<T>, func: (data: T, update_id: number) -> ()) -> Connection,
    ConnectOnce: (self: Event<T>, func: (data: T, update_id: number) -> ()) -> Connection,
}

export type Events = {
    message: Event<Message>,
    edited_message: Event<Message>,
    channel_post: Event<Message>,
    edited_channel_post: Event<Message>,
    business_connection: Event<BusinessConnection>,
    business_message: Event<Message>,
    edited_business_message: Event<Message>,
    deleted_business_messages: Event<BusinessMessagesDeleted>,
    guest_message: Event<Message>,
    inline_query: Event<InlineQuery>,
    chosen_inline_result: Event<ChosenInlineResult>,
    callback_query: Event<CallbackQuery>,
    widget_query: Event<WidgetQuery>,
    shared_widget_query: Event<SharedWidgetQuery>,
    shipping_query: Event<ShippingQuery>,
    pre_checkout_query: Event<PreCheckoutQuery>,
    purchased_paid_media: Event<PaidMediaPurchased>,
    poll: Event<Poll>,
    poll_answer: Event<PollAnswer>,
    my_chat_member: Event<ChatMemberUpdated>,
    chat_join_request: Event<ChatJoinRequest>,
    chat_boost: Event<ChatBoostUpdated>,
    removed_chat_boost: Event<ChatBoostRemoved>,
    managed_bot: Event<ManagedBotUpdated>,
    subscription: Event<BotSubscriptionUpdated>,
    stopped_message_generation: Event<MessageGenerationStopped>,
}

-- InlineKeyboardMarkup, ReplyKeyboardMarkup, ReplyKeyboardRemove and ForceReply merged: Luau rejects table literals for a union of them
export type ReplyMarkup = {
    inline_keyboard: {{InlineKeyboardButton}}?,
    force_reply: boolean?,
    keyboard: {{KeyboardButton}}?,
    is_persistent: boolean?,
    resize_keyboard: boolean?,
    one_time_keyboard: boolean?,
    input_field_placeholder: string?,
    selective: boolean?,
    remove_keyboard: true?,
}

local tgbot = {}
local events = {}

tgbot.Events = (setmetatable({}, {
    __index = function(t, key)
        events[key] = events[key] or signal.new()
        return events[key]
    end
}) :: any) :: Events

tgbot.BotName = (nil :: any) :: string
tgbot.MethodWithRet = (nil :: any) :: (method_name: string, body: {[string]: any}?, headers: {string}?) -> any

local bot_token: string?
local TG_API = "https://api.telegram.org"
local callbacks: {[string]: {func: (update: CommandUpdate) -> (), desc: string?}} = {}
local all_callback: ((update: Update) -> ())?

local function check(): ()
    if not bot_token then
        bot_token = io.ReadFile(".token")
        tgbot.BotName = tgbot.GetMe().username :: string
    end
    if(not bot_token) then
        error("Bot token was not providen, please use tgbot.SetToken() or fill in [.token] file to do so.")
    end
end

local function Post(method: string, data: {[string]: any}?, headers: {string}?): (boolean, any)
    check()
    return pcall(function()
        local _headers, body = network.RequestPost(`{TG_API}/bot{bot_token}/{method}`, headers or {"Content-Type: application/json"}, json.encode(data))

        return json.decode(body)
    end)
end

local function PostFile(method: string, data: {[string]: any}?, files: {[string]: string}?): (boolean, any)
    check()
    return pcall(function()
        local _headers, body = network.RequestPostForm(`{TG_API}/bot{bot_token}/{method}`,
                                                      data or {},
                                                      files or {})

        return json.decode(body)
    end)
end

function tgbot.Method(method_name: string, body: {[string]: any}?, headers: {string}?): any
    local ok, response = Post(method_name, body, headers)
    if not ok or not response.ok then
        print(`[{color(response.error_code, color.RED)}]`..
              `[{color(tgbot.BotName, color.GREEN)}]`..
              ` Error: {response.description or response}`)
    end
    return response.result
end

function tgbot._AsyncNoRet(): ()
    local method = tgbot.Method
    tgbot.Method = function(a, b, c) task.truethread(function() method(a, b, c) end) end
    tgbot.MethodWithRet = method
end

function tgbot.MethodFile(method_name: string, body: {[string]: any}?, files: {[string]: string}?): any
    local ok, response = PostFile(method_name, body, files)
    if not ok or not response.ok then
       error(`[{response.error_code}] Error: {response.description or response}`)
    end
    return response.result
end

function tgbot.SetToken(token: string): ()
    bot_token = token
    tgbot.BotName = tgbot.GetMe().username :: string
end

function tgbot.GetMe(): BotFullInfo
    return tgbot.Method("getMe")
end

function tgbot.SendMessage(chat_id: number | string, text: string, parse_mode: string?, reply_to: number?, replymarkup: ReplyMarkup?): Message
    return tgbot.Method("sendMessage", {chat_id = chat_id,
                          text = text,
                          parse_mode = parse_mode,
                          reply_parameters = if reply_to then {message_id = reply_to} else nil,
                          reply_markup = replymarkup,
                          link_preview_options = {is_disabled = true}
    })
end

function tgbot.SendPhoto(chat_id: number | string, photo: string, caption: string?, parse_mode: string?, replymarkup: ReplyMarkup?): Message
    return tgbot.MethodFile("sendPhoto", {chat_id = chat_id, caption = caption, parse_mode = parse_mode, reply_markup = json.encode(replymarkup or {})}, {photo = photo})
end

function tgbot.AddCommand(command: string, func: (update: CommandUpdate) -> (), desc: string?): ()
    callbacks[command] = {func = func, desc = desc}
end

function tgbot.SetTextHandler(func: (update: Update) -> ()): ()
    all_callback = func
end

function tgbot.StartLoop(): ()
    print("Starting loop")

    Post("deleteMyCommands", {})
    local list = {}
    for i, v in callbacks do
       table.insert(list, {command = i, description = v.desc or i})
    end
    Post("setMyCommands", {commands = list})

    local update_id = 0
    task.spawn(function()
        while task.wait(.1) do
        local error, msg = pcall(function()
            local ok, ret = Post("getUpdates", {offset = update_id+1, timeout = if task.__closest_time() > 0 then task.__closest_time() else 10, allowed_updates = {}})

            if not ok or not ret.ok then
                print(`[{color("ERROR", color.RED)}][@{color(tgbot.BotName, color.GREEN)}]: {ret}`)
                return
            else
                for i, v: Update in ret.result do
                   update_id = v.update_id

                   if v.message and v.message.from then
                       local arg = (if v.message.text then string.split(v.message.text, " ")[1] else "")
                                   :split("@")[1]
                                   :split("/")[2]
                       local cmd = callbacks[arg]
                       if cmd then
                           task.spawn(cmd.func, v)
                           print(`[{color(`@{tgbot.BotName}`, color.GREEN)}]`..
                                 `[{color(update_id, 11)}]`..
                                 `[{os.date("%X")}]`..
                                 `[{color(`@{v.message.from.username or v.message.from.id}`, color.GREEN)}]`..
                                 `[{color("/"..arg, 45)}]`)
                           continue
                       end
                   end
                   if all_callback then
                       task.spawn(all_callback, v)
                       print(`[{color("@"..tgbot.BotName, color.GREEN)}]`..
                             `[{color(update_id, 11)}]`..
                             `[{os.date("%X")}]`..
                             `[{color(`@{if v.message and v.message.from then v.message.from.username or v.message.from.id else "unknown"}`, color.GREEN)}]`)
                       continue
                   end
                   for event, data in v :: any do
                       if event == "update_id" then continue end
                       if events[event] then events[event]:Fire(data, update_id) end
                       print(`[{color("@"..tgbot.BotName, color.GREEN)}]`..
                             `[{color(update_id, 11)}]`..
                             `[{os.date("%X")}]`..
                             `[{color(event, color.YELLOW)}]`..
                             `[{color(`@{if v.message and v.message.from  then v.message.from.username or v.message.from.id else "unknown"}`, color.GREEN)}]`)
                   end
                end
            end
        end)
        if not error then
            print(`[{color("TGBOT ERROR", color.RED)}]`..
                  `[@{color(tgbot.BotName, color.GREEN)}]`..
                  ` {msg}`) end
        end
    end)

    task.loop()
end

return tgbot
