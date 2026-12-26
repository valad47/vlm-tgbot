-- Every type of Bot API 10.5: https://core.telegram.org/bots/api

export type Update = {
    update_id: number,
    message: Message?,
    edited_message: Message?,
    channel_post: Message?,
    edited_channel_post: Message?,
    business_connection: BusinessConnection?,
    business_message: Message?,
    edited_business_message: Message?,
    deleted_business_messages: BusinessMessagesDeleted?,
    guest_message: Message?,
    message_reaction: MessageReactionUpdated?,
    message_reaction_count: MessageReactionCountUpdated?,
    inline_query: InlineQuery?,
    chosen_inline_result: ChosenInlineResult?,
    callback_query: CallbackQuery?,
    widget_query: WidgetQuery?,
    shared_widget_query: SharedWidgetQuery?,
    shipping_query: ShippingQuery?,
    pre_checkout_query: PreCheckoutQuery?,
    purchased_paid_media: PaidMediaPurchased?,
    poll: Poll?,
    poll_answer: PollAnswer?,
    my_chat_member: ChatMemberUpdated?,
    chat_member: ChatMemberUpdated?,
    chat_join_request: ChatJoinRequest?,
    chat_boost: ChatBoostUpdated?,
    removed_chat_boost: ChatBoostRemoved?,
    managed_bot: ManagedBotUpdated?,
    subscription: BotSubscriptionUpdated?,
    stopped_message_generation: MessageGenerationStopped?,
}

export type Message = {
    message_id: number,
    message_thread_id: number?,
    direct_messages_topic: DirectMessagesTopic?,
    from: User?,
    sender_chat: Chat?,
    sender_boost_count: number?,
    sender_business_bot: User?,
    sender_tag: string?,
    receiver_user: User?,
    ephemeral_message_id: number?,
    date: number,
    guest_query_id: string?,
    business_connection_id: string?,
    chat: Chat,
    forward_origin: MessageOrigin?,
    is_topic_message: true?,
    is_automatic_forward: true?,
    reply_to_message: Message?,
    external_reply: ExternalReplyInfo?,
    quote: TextQuote?,
    reply_to_story: Story?,
    reply_to_checklist_task_id: number?,
    reply_to_poll_option_id: string?,
    via_bot: User?,
    guest_bot_caller_user: User?,
    guest_bot_caller_chat: Chat?,
    edit_date: number?,
    has_protected_content: true?,
    is_from_offline: true?,
    is_paid_post: true?,
    media_group_id: string?,
    author_signature: string?,
    paid_star_count: number?,
    text: string?,
    entities: {MessageEntity}?,
    link_preview_options: LinkPreviewOptions?,
    suggested_post_info: SuggestedPostInfo?,
    effect_id: string?,
    rich_message: RichMessage?,
    animation: Animation?,
    audio: Audio?,
    document: Document?,
    live_photo: LivePhoto?,
    paid_media: PaidMediaInfo?,
    photo: {PhotoSize}?,
    sticker: Sticker?,
    story: Story?,
    video: Video?,
    video_note: VideoNote?,
    voice: Voice?,
    widget: Widget?,
    caption: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: true?,
    has_media_spoiler: true?,
    checklist: Checklist?,
    contact: Contact?,
    dice: Dice?,
    game: Game?,
    poll: Poll?,
    venue: Venue?,
    location: Location?,
    new_chat_members: {User}?,
    left_chat_member: User?,
    chat_owner_left: ChatOwnerLeft?,
    chat_owner_changed: ChatOwnerChanged?,
    new_chat_title: string?,
    new_chat_photo: {PhotoSize}?,
    delete_chat_photo: true?,
    group_chat_created: true?,
    supergroup_chat_created: true?,
    channel_chat_created: true?,
    message_auto_delete_timer_changed: MessageAutoDeleteTimerChanged?,
    migrate_to_chat_id: number?,
    migrate_from_chat_id: number?,
    pinned_message: MaybeInaccessibleMessage?,
    invoice: Invoice?,
    successful_payment: SuccessfulPayment?,
    refunded_payment: RefundedPayment?,
    users_shared: UsersShared?,
    chat_shared: ChatShared?,
    gift: GiftInfo?,
    unique_gift: UniqueGiftInfo?,
    gift_upgrade_sent: GiftInfo?,
    connected_website: string?,
    write_access_allowed: WriteAccessAllowed?,
    passport_data: PassportData?,
    proximity_alert_triggered: ProximityAlertTriggered?,
    boost_added: ChatBoostAdded?,
    chat_background_set: ChatBackground?,
    checklist_tasks_done: ChecklistTasksDone?,
    checklist_tasks_added: ChecklistTasksAdded?,
    community_chat_added: CommunityChatAdded?,
    community_chat_joined: CommunityChatJoined?,
    community_chat_removed: CommunityChatRemoved?,
    direct_message_price_changed: DirectMessagePriceChanged?,
    forum_topic_created: ForumTopicCreated?,
    forum_topic_edited: ForumTopicEdited?,
    forum_topic_closed: ForumTopicClosed?,
    forum_topic_reopened: ForumTopicReopened?,
    general_forum_topic_hidden: GeneralForumTopicHidden?,
    general_forum_topic_unhidden: GeneralForumTopicUnhidden?,
    giveaway_created: GiveawayCreated?,
    giveaway: Giveaway?,
    giveaway_winners: GiveawayWinners?,
    giveaway_completed: GiveawayCompleted?,
    managed_bot_created: ManagedBotCreated?,
    paid_message_price_changed: PaidMessagePriceChanged?,
    paid_messages_waived: PaidMessagesWaived?,
    poll_option_added: PollOptionAdded?,
    poll_option_deleted: PollOptionDeleted?,
    suggested_post_approved: SuggestedPostApproved?,
    suggested_post_approval_failed: SuggestedPostApprovalFailed?,
    suggested_post_declined: SuggestedPostDeclined?,
    suggested_post_paid: SuggestedPostPaid?,
    suggested_post_refunded: SuggestedPostRefunded?,
    ton_wallet_transfer: TonWalletTransfer?,
    video_chat_scheduled: VideoChatScheduled?,
    video_chat_started: VideoChatStarted?,
    video_chat_ended: VideoChatEnded?,
    video_chat_participants_invited: VideoChatParticipantsInvited?,
    web_app_data: WebAppData?,
    reply_markup: InlineKeyboardMarkup?,
}

export type BusinessConnection = {
    id: string,
    user: User,
    user_chat_id: number,
    date: number,
    rights: BusinessBotRights?,
    is_enabled: boolean,
}

export type BusinessMessagesDeleted = {
    business_connection_id: string,
    chat: Chat,
    message_ids: {number},
}

export type MessageReactionUpdated = {
    chat: Chat,
    message_id: number,
    user: User?,
    actor_chat: Chat?,
    date: number,
    old_reaction: {ReactionType},
    new_reaction: {ReactionType},
}

export type MessageReactionCountUpdated = {
    chat: Chat,
    message_id: number,
    date: number,
    reactions: {ReactionCount},
}

export type InlineQuery = {
    id: string,
    from: User,
    query: string,
    offset: string,
    chat_type: string?,
    location: Location?,
}

export type ChosenInlineResult = {
    result_id: string,
    from: User,
    location: Location?,
    inline_message_id: string?,
    query: string,
}

export type CallbackQuery = {
    id: string,
    from: User,
    message: MaybeInaccessibleMessage?,
    inline_message_id: string?,
    chat_instance: string,
    data: string?,
    game_short_name: string?,
}

export type WidgetQuery = {
    id: string,
    from: User,
    chat: Chat?,
    message_id: number?,
    inline_message_id: string?,
    chat_instance: string,
    chat_type: string?,
    type: WidgetQueryType,
    data: string,
    widget_id: string?,
}

export type SharedWidgetQuery = {
    id: string,
    from: User,
    type: WidgetQueryType,
    data: string,
    widget_id: string,
}

export type ShippingQuery = {
    id: string,
    from: User,
    invoice_payload: string,
    shipping_address: ShippingAddress,
}

export type PreCheckoutQuery = {
    id: string,
    from: User,
    currency: string,
    total_amount: number,
    invoice_payload: string,
    shipping_option_id: string?,
    order_info: OrderInfo?,
}

export type PaidMediaPurchased = {
    from: User,
    paid_media_payload: string,
}

export type Poll = {
    id: string,
    question: string,
    question_entities: {MessageEntity}?,
    options: {PollOption},
    total_voter_count: number,
    is_closed: boolean,
    is_anonymous: boolean,
    type: string,
    allows_multiple_answers: boolean,
    allows_revoting: boolean,
    members_only: boolean,
    country_codes: {string}?,
    correct_option_ids: {number}?,
    explanation: string?,
    explanation_entities: {MessageEntity}?,
    explanation_media: PollMedia?,
    open_period: number?,
    close_date: number?,
    description: string?,
    description_entities: {MessageEntity}?,
    media: PollMedia?,
}

export type PollAnswer = {
    poll_id: string,
    voter_chat: Chat?,
    user: User?,
    option_ids: {number},
    option_persistent_ids: {string},
}

export type ChatMemberUpdated = {
    chat: Chat,
    from: User,
    date: number,
    old_chat_member: ChatMember,
    new_chat_member: ChatMember,
    invite_link: ChatInviteLink?,
    via_join_request: boolean?,
    via_chat_folder_invite_link: boolean?,
}

export type ChatJoinRequest = {
    chat: Chat,
    from: User,
    user_chat_id: number,
    date: number,
    bio: string?,
    invite_link: ChatInviteLink?,
    query_id: string?,
}

export type ChatBoostUpdated = {
    chat: Chat,
    boost: ChatBoost,
}

export type ChatBoostRemoved = {
    chat: Chat,
    boost_id: string,
    remove_date: number,
    source: ChatBoostSource,
}

export type ManagedBotUpdated = {
    user: User,
    bot: User,
}

export type BotSubscriptionUpdated = {
    user: User,
    invoice_payload: string,
    state: string,
}

export type MessageGenerationStopped = {
    chat: Chat,
    message_thread_id: number?,
    draft_id: number,
}

export type DirectMessagesTopic = {
    topic_id: number,
    user: User?,
}

export type User = {
    id: number,
    is_bot: boolean,
    first_name: string,
    last_name: string?,
    username: string?,
    language_code: string?,
    is_premium: true?,
    added_to_attachment_menu: true?,
}

export type Chat = {
    id: number,
    type: string,
    title: string?,
    username: string?,
    first_name: string?,
    last_name: string?,
    is_forum: true?,
    is_direct_messages: true?,
}

export type MessageOrigin =
    | MessageOriginUser
    | MessageOriginHiddenUser
    | MessageOriginChat
    | MessageOriginChannel

export type ExternalReplyInfo = {
    origin: MessageOrigin,
    chat: Chat?,
    message_id: number?,
    link_preview_options: LinkPreviewOptions?,
    animation: Animation?,
    audio: Audio?,
    document: Document?,
    live_photo: LivePhoto?,
    paid_media: PaidMediaInfo?,
    photo: {PhotoSize}?,
    sticker: Sticker?,
    story: Story?,
    video: Video?,
    video_note: VideoNote?,
    voice: Voice?,
    widget: Widget?,
    has_media_spoiler: true?,
    checklist: Checklist?,
    contact: Contact?,
    dice: Dice?,
    game: Game?,
    giveaway: Giveaway?,
    giveaway_winners: GiveawayWinners?,
    invoice: Invoice?,
    location: Location?,
    poll: Poll?,
    venue: Venue?,
}

export type TextQuote = {
    text: string,
    entities: {MessageEntity}?,
    rich_texts: {RichText}?,
    position: number,
    is_manual: true?,
}

export type Story = {
    chat: Chat,
    id: number,
}

export type MessageEntity = {
    type: string,
    offset: number,
    length: number,
    url: string?,
    user: User?,
    language: string?,
    custom_emoji_id: string?,
    unix_time: number?,
    date_time_format: string?,
}

export type LinkPreviewOptions = {
    is_disabled: boolean?,
    url: string?,
    prefer_small_media: boolean?,
    prefer_large_media: boolean?,
    show_above_text: boolean?,
}

export type SuggestedPostInfo = {
    state: string,
    price: SuggestedPostPrice?,
    send_date: number?,
}

export type RichMessage = {
    blocks: {RichBlock},
    is_rtl: boolean?,
}

export type Animation = {
    file_id: string,
    file_unique_id: string,
    width: number,
    height: number,
    duration: number,
    thumbnail: PhotoSize?,
    file_name: string?,
    mime_type: string?,
    file_size: number?,
}

export type Audio = {
    file_id: string,
    file_unique_id: string,
    duration: number,
    performer: string?,
    title: string?,
    file_name: string?,
    mime_type: string?,
    file_size: number?,
    thumbnail: PhotoSize?,
}

export type Document = {
    file_id: string,
    file_unique_id: string,
    thumbnail: PhotoSize?,
    file_name: string?,
    mime_type: string?,
    file_size: number?,
}

export type LivePhoto = {
    photo: {PhotoSize}?,
    file_id: string,
    file_unique_id: string,
    width: number,
    height: number,
    duration: number,
    mime_type: string?,
    file_size: number?,
}

export type PaidMediaInfo = {
    star_count: number,
    paid_media: {PaidMedia},
}

export type PhotoSize = {
    file_id: string,
    file_unique_id: string,
    width: number,
    height: number,
    file_size: number?,
}

export type Sticker = {
    file_id: string,
    file_unique_id: string,
    type: string,
    width: number,
    height: number,
    is_animated: boolean,
    is_video: boolean,
    thumbnail: PhotoSize?,
    emoji: string?,
    set_name: string?,
    premium_animation: File?,
    mask_position: MaskPosition?,
    custom_emoji_id: string?,
    needs_repainting: true?,
    file_size: number?,
}

export type Video = {
    file_id: string,
    file_unique_id: string,
    width: number,
    height: number,
    duration: number,
    thumbnail: PhotoSize?,
    cover: {PhotoSize}?,
    start_timestamp: number?,
    qualities: {VideoQuality}?,
    file_name: string?,
    mime_type: string?,
    file_size: number?,
}

export type VideoNote = {
    file_id: string,
    file_unique_id: string,
    length: number,
    duration: number,
    thumbnail: PhotoSize?,
    file_size: number?,
}

export type Voice = {
    file_id: string,
    file_unique_id: string,
    duration: number,
    mime_type: string?,
    file_size: number?,
}

export type Widget = {
    id: string?,
    width: number?,
    height: number?,
    html: string,
    public_data: string?,
    chat_data: string?,
}

export type Checklist = {
    title: string,
    title_entities: {MessageEntity}?,
    tasks: {ChecklistTask},
    others_can_add_tasks: true?,
    others_can_mark_tasks_as_done: true?,
}

export type Contact = {
    phone_number: string,
    first_name: string,
    last_name: string?,
    user_id: number?,
    vcard: string?,
}

export type Dice = {
    emoji: string,
    value: number,
}

export type Game = {
    title: string,
    description: string,
    photo: {PhotoSize},
    text: string?,
    text_entities: {MessageEntity}?,
    animation: Animation?,
}

export type Venue = {
    location: Location,
    title: string,
    address: string,
    foursquare_id: string?,
    foursquare_type: string?,
    google_place_id: string?,
    google_place_type: string?,
}

export type Location = {
    latitude: number,
    longitude: number,
    horizontal_accuracy: number?,
    live_period: number?,
    heading: number?,
    proximity_alert_radius: number?,
}

export type ChatOwnerLeft = {
    new_owner: User?,
}

export type ChatOwnerChanged = {
    new_owner: User,
}

export type MessageAutoDeleteTimerChanged = {
    message_auto_delete_time: number,
}

-- InaccessibleMessage (date = 0) has only fields that Message has too
export type MaybeInaccessibleMessage = Message

export type Invoice = {
    title: string,
    description: string,
    start_parameter: string,
    currency: string,
    total_amount: number,
}

export type SuccessfulPayment = {
    currency: string,
    total_amount: number,
    invoice_payload: string,
    subscription_expiration_date: number?,
    is_recurring: true?,
    is_first_recurring: true?,
    shipping_option_id: string?,
    order_info: OrderInfo?,
    telegram_payment_charge_id: string,
    provider_payment_charge_id: string,
}

export type RefundedPayment = {
    currency: string,
    total_amount: number,
    invoice_payload: string,
    telegram_payment_charge_id: string,
    provider_payment_charge_id: string?,
}

export type UsersShared = {
    request_id: number,
    users: {SharedUser},
}

export type ChatShared = {
    request_id: number,
    chat_id: number,
    title: string?,
    username: string?,
    photo: {PhotoSize}?,
}

export type GiftInfo = {
    gift: Gift,
    owned_gift_id: string?,
    convert_star_count: number?,
    prepaid_upgrade_star_count: number?,
    is_upgrade_separate: true?,
    can_be_upgraded: true?,
    text: string?,
    entities: {MessageEntity}?,
    is_private: true?,
    unique_gift_number: number?,
}

export type UniqueGiftInfo = {
    gift: UniqueGift,
    origin: string,
    text: string?,
    entities: {MessageEntity}?,
    is_private: true?,
    last_resale_currency: string?,
    last_resale_amount: number?,
    owned_gift_id: string?,
    transfer_star_count: number?,
    next_transfer_date: number?,
}

export type WriteAccessAllowed = {
    from_request: boolean?,
    web_app_name: string?,
    from_attachment_menu: boolean?,
    inviter: User?,
}

export type PassportData = {
    data: {EncryptedPassportElement},
    credentials: EncryptedCredentials,
}

export type ProximityAlertTriggered = {
    traveler: User,
    watcher: User,
    distance: number,
}

export type ChatBoostAdded = {
    boost_count: number,
}

export type ChatBackground = {
    type: BackgroundType,
}

export type ChecklistTasksDone = {
    checklist_message: Message?,
    marked_as_done_task_ids: {number}?,
    marked_as_not_done_task_ids: {number}?,
}

export type ChecklistTasksAdded = {
    checklist_message: Message?,
    tasks: {ChecklistTask},
}

export type CommunityChatAdded = {
    community: Community,
}

export type CommunityChatJoined = {
    community: Community,
}

export type CommunityChatRemoved = {}

export type DirectMessagePriceChanged = {
    are_direct_messages_enabled: boolean,
    direct_message_star_count: number?,
}

export type ForumTopicCreated = {
    name: string,
    icon_color: number,
    icon_custom_emoji_id: string?,
    is_name_implicit: true?,
}

export type ForumTopicEdited = {
    name: string?,
    icon_custom_emoji_id: string?,
}

export type ForumTopicClosed = {}

export type ForumTopicReopened = {}

export type GeneralForumTopicHidden = {}

export type GeneralForumTopicUnhidden = {}

export type GiveawayCreated = {
    prize_star_count: number?,
}

export type Giveaway = {
    chats: {Chat},
    winners_selection_date: number,
    winner_count: number,
    only_new_members: true?,
    has_public_winners: true?,
    prize_description: string?,
    country_codes: {string}?,
    prize_star_count: number?,
    premium_subscription_month_count: number?,
}

export type GiveawayWinners = {
    chat: Chat,
    giveaway_message_id: number,
    winners_selection_date: number,
    winner_count: number,
    winners: {User},
    additional_chat_count: number?,
    prize_star_count: number?,
    premium_subscription_month_count: number?,
    unclaimed_prize_count: number?,
    only_new_members: true?,
    was_refunded: true?,
    prize_description: string?,
}

export type GiveawayCompleted = {
    winner_count: number,
    unclaimed_prize_count: number?,
    giveaway_message: Message?,
    is_star_giveaway: true?,
}

export type ManagedBotCreated = {
    bot: User,
}

export type PaidMessagePriceChanged = {
    paid_message_star_count: number,
}

export type PaidMessagesWaived = {}

export type PollOptionAdded = {
    poll_message: MaybeInaccessibleMessage?,
    option_persistent_id: string,
    option_text: string,
    option_text_entities: {MessageEntity}?,
}

export type PollOptionDeleted = {
    poll_message: MaybeInaccessibleMessage?,
    option_persistent_id: string,
    option_text: string,
    option_text_entities: {MessageEntity}?,
}

export type SuggestedPostApproved = {
    suggested_post_message: Message?,
    price: SuggestedPostPrice?,
    send_date: number,
}

export type SuggestedPostApprovalFailed = {
    suggested_post_message: Message?,
    price: SuggestedPostPrice,
}

export type SuggestedPostDeclined = {
    suggested_post_message: Message?,
    comment: string?,
}

export type SuggestedPostPaid = {
    suggested_post_message: Message?,
    currency: string,
    amount: number?,
    star_amount: StarAmount?,
}

export type SuggestedPostRefunded = {
    suggested_post_message: Message?,
    reason: string,
}

export type TonWalletTransfer = {
    transaction_id: string,
    peer_address: string,
    amount: string,
    comment: string?,
}

export type VideoChatScheduled = {
    start_date: number,
}

export type VideoChatStarted = {}

export type VideoChatEnded = {
    duration: number,
}

export type VideoChatParticipantsInvited = {
    users: {User},
}

export type WebAppData = {
    data: string,
    button_text: string,
}

export type InlineKeyboardMarkup = {
    inline_keyboard: {{InlineKeyboardButton}},
    force_reply: boolean?,
}

export type BusinessBotRights = {
    can_reply: true?,
    can_read_messages: true?,
    can_delete_sent_messages: true?,
    can_delete_all_messages: true?,
    can_edit_name: true?,
    can_edit_bio: true?,
    can_edit_profile_photo: true?,
    can_edit_username: true?,
    can_change_gift_settings: true?,
    can_view_gifts_and_stars: true?,
    can_convert_gifts_to_stars: true?,
    can_transfer_and_upgrade_gifts: true?,
    can_transfer_stars: true?,
    can_manage_stories: true?,
}

export type ReactionType =
    | ReactionTypeEmoji
    | ReactionTypeCustomEmoji
    | ReactionTypePaid

export type ReactionCount = {
    type: ReactionType,
    total_count: number,
}

export type WidgetQueryType =
    | WidgetQueryTypeData
    | WidgetQueryTypeSignData
    | WidgetQueryTypeSentTransaction

export type ShippingAddress = {
    country_code: string,
    state: string,
    city: string,
    street_line1: string,
    street_line2: string,
    post_code: string,
}

export type OrderInfo = {
    name: string?,
    phone_number: string?,
    email: string?,
    shipping_address: ShippingAddress?,
}

export type PollOption = {
    persistent_id: string,
    text: string,
    text_entities: {MessageEntity}?,
    media: PollMedia?,
    voter_count: number,
    added_by_user: User?,
    added_by_chat: Chat?,
    addition_date: number?,
}

export type PollMedia = {
    animation: Animation?,
    audio: Audio?,
    document: Document?,
    link: Link?,
    live_photo: LivePhoto?,
    location: Location?,
    photo: {PhotoSize}?,
    sticker: Sticker?,
    venue: Venue?,
    video: Video?,
}

export type ChatMember =
    | ChatMemberOwner
    | ChatMemberAdministrator
    | ChatMemberMember
    | ChatMemberRestricted
    | ChatMemberLeft
    | ChatMemberBanned

export type ChatInviteLink = {
    invite_link: string,
    creator: User,
    creates_join_request: boolean,
    is_primary: boolean,
    is_revoked: boolean,
    name: string?,
    expire_date: number?,
    member_limit: number?,
    pending_join_request_count: number?,
    subscription_period: number?,
    subscription_price: number?,
}

export type ChatBoost = {
    boost_id: string,
    add_date: number,
    expiration_date: number,
    source: ChatBoostSource,
}

export type ChatBoostSource =
    | ChatBoostSourcePremium
    | ChatBoostSourceGiftCode
    | ChatBoostSourceGiveaway

export type MessageOriginUser = {
    type: "user",
    date: number,
    sender_user: User,
}

export type MessageOriginHiddenUser = {
    type: "hidden_user",
    date: number,
    sender_user_name: string,
}

export type MessageOriginChat = {
    type: "chat",
    date: number,
    sender_chat: Chat,
    author_signature: string?,
}

export type MessageOriginChannel = {
    type: "channel",
    date: number,
    chat: Chat,
    message_id: number,
    author_signature: string?,
}

export type RichText =
    | string
    | {RichText}
    | RichTextBold
    | RichTextItalic
    | RichTextUnderline
    | RichTextStrikethrough
    | RichTextSpoiler
    | RichTextDateTime
    | RichTextTextMention
    | RichTextSubscript
    | RichTextSuperscript
    | RichTextMarked
    | RichTextCode
    | RichTextCustomEmoji
    | RichTextMathematicalExpression
    | RichTextUrl
    | RichTextEmailAddress
    | RichTextPhoneNumber
    | RichTextBankCardNumber
    | RichTextTonAddress
    | RichTextMention
    | RichTextHashtag
    | RichTextCashtag
    | RichTextBotCommand
    | RichTextButton
    | RichTextAnchor
    | RichTextAnchorLink
    | RichTextReference
    | RichTextReferenceLink

export type SuggestedPostPrice = {
    currency: string,
    amount: number,
}

export type RichBlock =
    | RichBlockParagraph
    | RichBlockSectionHeading
    | RichBlockPreformatted
    | RichBlockFooter
    | RichBlockDivider
    | RichBlockMathematicalExpression
    | RichBlockAnchor
    | RichBlockList
    | RichBlockBlockQuotation
    | RichBlockExpandableBlockQuotation
    | RichBlockPullQuotation
    | RichBlockCollage
    | RichBlockSlideshow
    | RichBlockTable
    | RichBlockDetails
    | RichBlockMap
    | RichBlockButtons
    | RichBlockAnimation
    | RichBlockAudio
    | RichBlockDocument
    | RichBlockPhoto
    | RichBlockVideo
    | RichBlockVoiceNote
    | RichBlockThinking

export type PaidMedia =
    | PaidMediaLivePhoto
    | PaidMediaPhoto
    | PaidMediaPreview
    | PaidMediaVideo

export type File = {
    file_id: string,
    file_unique_id: string,
    file_size: number?,
    file_path: string?,
}

export type MaskPosition = {
    point: string,
    x_shift: number,
    y_shift: number,
    scale: number,
}

export type VideoQuality = {
    file_id: string,
    file_unique_id: string,
    width: number,
    height: number,
    codec: string,
    file_size: number?,
}

export type ChecklistTask = {
    id: number,
    text: string,
    text_entities: {MessageEntity}?,
    completed_by_user: User?,
    completed_by_chat: Chat?,
    completion_date: number?,
}

export type InaccessibleMessage = {
    chat: Chat,
    message_id: number,
    date: number,
}

export type SharedUser = {
    user_id: number,
    first_name: string?,
    last_name: string?,
    username: string?,
    photo: {PhotoSize}?,
}

export type Gift = {
    id: string,
    sticker: Sticker,
    star_count: number,
    upgrade_star_count: number?,
    is_premium: true?,
    has_colors: true?,
    total_count: number?,
    remaining_count: number?,
    personal_total_count: number?,
    personal_remaining_count: number?,
    background: GiftBackground?,
    unique_gift_variant_count: number?,
    publisher_chat: Chat?,
}

export type UniqueGift = {
    gift_id: string,
    base_name: string,
    name: string,
    number: number,
    model: UniqueGiftModel,
    symbol: UniqueGiftSymbol,
    backdrop: UniqueGiftBackdrop,
    is_premium: true?,
    is_burned: true?,
    is_from_blockchain: true?,
    colors: UniqueGiftColors?,
    publisher_chat: Chat?,
}

export type EncryptedPassportElement = {
    type: string,
    data: string?,
    phone_number: string?,
    email: string?,
    files: {PassportFile}?,
    front_side: PassportFile?,
    reverse_side: PassportFile?,
    selfie: PassportFile?,
    translation: {PassportFile}?,
    hash: string,
}

export type EncryptedCredentials = {
    data: string,
    hash: string,
    secret: string,
}

export type BackgroundType =
    | BackgroundTypeFill
    | BackgroundTypeWallpaper
    | BackgroundTypePattern
    | BackgroundTypeChatTheme

export type Community = {
    id: number,
    name: string,
}

export type StarAmount = {
    amount: number,
    nanostar_amount: number?,
}

export type InlineKeyboardButton = {
    text: string,
    icon_custom_emoji_id: string?,
    style: string?,
    url: string?,
    callback_data: string?,
    web_app: WebAppInfo?,
    login_url: LoginUrl?,
    switch_inline_query: string?,
    switch_inline_query_current_chat: string?,
    switch_inline_query_chosen_chat: SwitchInlineQueryChosenChat?,
    copy_text: CopyTextButton?,
    callback_game: CallbackGame?,
    pay: boolean?,
    disabled: DisabledButton?,
}

export type ReactionTypeEmoji = {
    type: "emoji",
    emoji: string,
}

export type ReactionTypeCustomEmoji = {
    type: "custom_emoji",
    custom_emoji_id: string,
}

export type ReactionTypePaid = {
    type: "paid",
}

export type WidgetQueryTypeData = {
    type: "data",
    wallet_card: TonWalletCard?,
}

export type WidgetQueryTypeSignData = {
    type: "sign_data",
    wallet: WidgetQueryWallet,
    sign_data: string,
}

export type WidgetQueryTypeSentTransaction = {
    type: "sent_transaction",
    wallet: WidgetQueryWallet,
    msg_hash: string,
}

export type Link = {
    url: string,
}

export type ChatMemberOwner = {
    status: "creator",
    user: User,
    is_anonymous: boolean,
    custom_title: string?,
}

export type ChatMemberAdministrator = {
    status: "administrator",
    user: User,
    can_be_edited: boolean,
    is_anonymous: boolean,
    can_manage_chat: boolean,
    can_delete_messages: boolean,
    can_manage_video_chats: boolean,
    can_restrict_members: boolean,
    can_promote_members: boolean,
    can_change_info: boolean,
    can_invite_users: boolean,
    can_post_stories: boolean,
    can_edit_stories: boolean,
    can_delete_stories: boolean,
    can_post_messages: boolean?,
    can_edit_messages: boolean?,
    can_pin_messages: boolean?,
    can_manage_topics: boolean?,
    can_manage_direct_messages: boolean?,
    can_manage_tags: boolean?,
    can_send_welcome_messages: boolean,
    custom_title: string?,
}

export type ChatMemberMember = {
    status: "member",
    tag: string?,
    user: User,
    until_date: number?,
}

export type ChatMemberRestricted = {
    status: "restricted",
    tag: string?,
    user: User,
    is_member: boolean,
    can_send_messages: boolean,
    can_send_audios: boolean,
    can_send_documents: boolean,
    can_send_photos: boolean,
    can_send_videos: boolean,
    can_send_video_notes: boolean,
    can_send_voice_notes: boolean,
    can_send_polls: boolean,
    can_send_other_messages: boolean,
    can_add_web_page_previews: boolean,
    can_react_to_messages: boolean,
    can_edit_tag: boolean,
    can_change_info: boolean,
    can_invite_users: boolean,
    can_pin_messages: boolean,
    can_manage_topics: boolean,
    until_date: number,
}

export type ChatMemberLeft = {
    status: "left",
    user: User,
}

export type ChatMemberBanned = {
    status: "kicked",
    user: User,
    until_date: number,
}

export type ChatBoostSourcePremium = {
    source: "premium",
    user: User,
}

export type ChatBoostSourceGiftCode = {
    source: "gift_code",
    user: User,
}

export type ChatBoostSourceGiveaway = {
    source: "giveaway",
    giveaway_message_id: number,
    user: User?,
    prize_star_count: number?,
    is_unclaimed: true?,
}

export type RichTextBold = {
    type: "bold",
    text: RichText,
}

export type RichTextItalic = {
    type: "italic",
    text: RichText,
}

export type RichTextUnderline = {
    type: "underline",
    text: RichText,
}

export type RichTextStrikethrough = {
    type: "strikethrough",
    text: RichText,
}

export type RichTextSpoiler = {
    type: "spoiler",
    text: RichText,
}

export type RichTextDateTime = {
    type: "date_time",
    text: RichText,
    unix_time: number,
    date_time_format: string,
}

export type RichTextTextMention = {
    type: "text_mention",
    text: RichText,
    user: User,
}

export type RichTextSubscript = {
    type: "subscript",
    text: RichText,
}

export type RichTextSuperscript = {
    type: "superscript",
    text: RichText,
}

export type RichTextMarked = {
    type: "marked",
    text: RichText,
}

export type RichTextCode = {
    type: "code",
    text: RichText,
}

export type RichTextCustomEmoji = {
    type: "custom_emoji",
    custom_emoji_id: string,
    alternative_text: string,
}

export type RichTextMathematicalExpression = {
    type: "mathematical_expression",
    expression: string,
}

export type RichTextUrl = {
    type: "url",
    text: RichText,
    url: string,
}

export type RichTextEmailAddress = {
    type: "email_address",
    text: RichText,
    email_address: string,
}

export type RichTextPhoneNumber = {
    type: "phone_number",
    text: RichText,
    phone_number: string,
}

export type RichTextBankCardNumber = {
    type: "bank_card_number",
    text: RichText,
    bank_card_number: string,
}

export type RichTextTonAddress = {
    type: "ton_address",
    text: RichText,
    address: string,
}

export type RichTextMention = {
    type: "mention",
    text: RichText,
    username: string,
}

export type RichTextHashtag = {
    type: "hashtag",
    text: RichText,
    hashtag: string,
}

export type RichTextCashtag = {
    type: "cashtag",
    text: RichText,
    cashtag: string,
}

export type RichTextBotCommand = {
    type: "bot_command",
    text: RichText,
    bot_command: string,
}

export type RichTextButton = {
    type: "button",
    button: RichMessageButton,
}

export type RichTextAnchor = {
    type: "anchor",
    name: string,
}

export type RichTextAnchorLink = {
    type: "anchor_link",
    text: RichText,
    anchor_name: string,
}

export type RichTextReference = {
    type: "reference",
    text: RichText,
    name: string,
}

export type RichTextReferenceLink = {
    type: "reference_link",
    text: RichText,
    reference_name: string,
}

export type RichBlockParagraph = {
    type: "paragraph",
    text: RichText,
}

export type RichBlockSectionHeading = {
    type: "heading",
    text: RichText,
    size: number,
}

export type RichBlockPreformatted = {
    type: "pre",
    text: RichText,
    language: string?,
}

export type RichBlockFooter = {
    type: "footer",
    text: RichText,
}

export type RichBlockDivider = {
    type: "divider",
}

export type RichBlockMathematicalExpression = {
    type: "mathematical_expression",
    expression: string,
}

export type RichBlockAnchor = {
    type: "anchor",
    name: string,
}

export type RichBlockList = {
    type: "list",
    items: {RichBlockListItem},
}

export type RichBlockBlockQuotation = {
    type: "blockquote",
    blocks: {RichBlock},
    credit: RichText?,
}

export type RichBlockExpandableBlockQuotation = {
    type: "expandable_blockquote",
    blocks: {RichBlock},
    credit: RichText?,
}

export type RichBlockPullQuotation = {
    type: "pullquote",
    text: RichText,
    credit: RichText?,
}

export type RichBlockCollage = {
    type: "collage",
    blocks: {RichBlock},
    caption: RichBlockCaption?,
}

export type RichBlockSlideshow = {
    type: "slideshow",
    blocks: {RichBlock},
    caption: RichBlockCaption?,
}

export type RichBlockTable = {
    type: "table",
    cells: {{RichBlockTableCell}},
    is_bordered: true?,
    is_striped: true?,
    is_compact: true?,
    caption: RichText?,
}

export type RichBlockDetails = {
    type: "details",
    summary: RichText,
    blocks: {RichBlock},
    is_open: true?,
}

export type RichBlockMap = {
    type: "map",
    location: Location,
    zoom: number,
    width: number,
    height: number,
    caption: RichBlockCaption?,
}

export type RichBlockButtons = {
    type: "buttons",
    buttons: {RichMessageButton},
    align: string?,
}

export type RichBlockAnimation = {
    type: "animation",
    animation: Animation,
    has_spoiler: true?,
    caption: RichBlockCaption?,
}

export type RichBlockAudio = {
    type: "audio",
    audio: Audio,
    caption: RichBlockCaption?,
}

export type RichBlockDocument = {
    type: "document",
    document: Document,
    caption: RichBlockCaption?,
}

export type RichBlockPhoto = {
    type: "photo",
    photo: {PhotoSize},
    has_spoiler: true?,
    caption: RichBlockCaption?,
}

export type RichBlockVideo = {
    type: "video",
    video: Video,
    has_spoiler: true?,
    caption: RichBlockCaption?,
}

export type RichBlockVoiceNote = {
    type: "voice_note",
    voice_note: Voice,
    caption: RichBlockCaption?,
}

export type RichBlockThinking = {
    type: "thinking",
    text: RichText,
}

export type PaidMediaLivePhoto = {
    type: "live_photo",
    live_photo: LivePhoto,
}

export type PaidMediaPhoto = {
    type: "photo",
    photo: {PhotoSize},
}

export type PaidMediaPreview = {
    type: "preview",
    width: number?,
    height: number?,
    duration: number?,
}

export type PaidMediaVideo = {
    type: "video",
    video: Video,
}

export type GiftBackground = {
    center_color: number,
    edge_color: number,
    text_color: number,
}

export type UniqueGiftModel = {
    name: string,
    sticker: Sticker,
    rarity_per_mille: number,
    rarity: string?,
}

export type UniqueGiftSymbol = {
    name: string,
    sticker: Sticker,
    rarity_per_mille: number,
}

export type UniqueGiftBackdrop = {
    name: string,
    colors: UniqueGiftBackdropColors,
    rarity_per_mille: number,
}

export type UniqueGiftColors = {
    model_custom_emoji_id: string,
    symbol_custom_emoji_id: string,
    light_theme_main_color: number,
    light_theme_other_colors: {number},
    dark_theme_main_color: number,
    dark_theme_other_colors: {number},
}

export type PassportFile = {
    file_id: string,
    file_unique_id: string,
    file_size: number,
    file_date: number,
}

export type BackgroundTypeFill = {
    type: "fill",
    fill: BackgroundFill,
    dark_theme_dimming: number,
}

export type BackgroundTypeWallpaper = {
    type: "wallpaper",
    document: Document,
    dark_theme_dimming: number,
    is_blurred: true?,
    is_moving: true?,
}

export type BackgroundTypePattern = {
    type: "pattern",
    document: Document,
    fill: BackgroundFill,
    intensity: number,
    is_inverted: true?,
    is_moving: true?,
}

export type BackgroundTypeChatTheme = {
    type: "chat_theme",
    theme_name: string,
}

export type WebAppInfo = {
    url: string,
}

export type LoginUrl = {
    url: string,
    forward_text: string?,
    bot_username: string?,
    request_write_access: boolean?,
}

export type SwitchInlineQueryChosenChat = {
    query: string?,
    allow_user_chats: boolean?,
    allow_bot_chats: boolean?,
    allow_group_chats: boolean?,
    allow_channel_chats: boolean?,
}

export type CopyTextButton = {
    text: string,
}

export type CallbackGame = {}

export type DisabledButton = {}

export type TonWalletCard = {
    address: string,
    amount: string,
    stickers: {TonWalletCardSticker},
    background_nft_address: string?,
}

export type WidgetQueryWallet = {
    address: string,
    amount: string,
    public_key: string?,
    state_init: string?,
}

export type RichMessageButton = {
    text: RichText,
    style: string?,
    url: string?,
    callback_data: string?,
    web_app: WebAppInfo?,
    login_url: LoginUrl?,
    switch_inline_query: string?,
    switch_inline_query_current_chat: string?,
    switch_inline_query_chosen_chat: SwitchInlineQueryChosenChat?,
    copy_text: CopyTextButton?,
    disabled: DisabledButton?,
}

export type RichBlockListItem = {
    label: string,
    blocks: {RichBlock},
    has_checkbox: true?,
    is_checked: true?,
    value: number?,
    type: string?,
}

export type RichBlockCaption = {
    text: RichText,
    credit: RichText?,
}

export type RichBlockTableCell = {
    text: RichText?,
    is_header: true?,
    colspan: number?,
    rowspan: number?,
    align: string,
    valign: string,
}

export type UniqueGiftBackdropColors = {
    center_color: number,
    edge_color: number,
    symbol_color: number,
    text_color: number,
}

export type BackgroundFill =
    | BackgroundFillSolid
    | BackgroundFillGradient
    | BackgroundFillFreeformGradient

export type TonWalletCardSticker = {
    position: AreaPosition,
    nft: TonNft,
}

export type BackgroundFillSolid = {
    type: "solid",
    color: number,
}

export type BackgroundFillGradient = {
    type: "gradient",
    top_color: number,
    bottom_color: number,
    rotation_angle: number,
}

export type BackgroundFillFreeformGradient = {
    type: "freeform_gradient",
    colors: {number},
}

export type AreaPosition = {
    x_percentage: number,
    y_percentage: number,
    width_percentage: number,
    height_percentage: number,
    rotation_angle: number,
    corner_radius_percentage: number,
}

export type TonNft = {
    address: string,
    collection_address: string?,
    index: string,
    name: string,
    description: string,
    attributes: {TonNftAttribute}?,
    gift: UniqueGift?,
}

export type TonNftAttribute = {
    trait_type: string,
    value: string,
}

export type WebhookInfo = {
    url: string,
    has_custom_certificate: boolean,
    pending_update_count: number,
    ip_address: string?,
    last_error_date: number?,
    last_error_message: string?,
    last_synchronization_error_date: number?,
    max_connections: number?,
    allowed_updates: {string}?,
}

export type BotFullInfo = {
    id: number,
    is_bot: true,
    first_name: string,
    username: string?,
    active_usernames: {string}?,
    can_join_groups: boolean,
    can_read_all_group_messages: boolean,
    supports_guest_queries: boolean,
    supports_inline_queries: boolean,
    inline_query_placeholder: string?,
    needs_inline_query_location: boolean,
    can_connect_to_business: boolean,
    has_main_web_app: boolean,
    has_topics_enabled: boolean,
    allows_users_to_create_topics: boolean,
    has_topic_sidebar: boolean,
    can_manage_bots: boolean,
    supports_join_request_queries: boolean,
}

export type ChatFullInfo = {
    id: number,
    type: string,
    title: string?,
    username: string?,
    first_name: string?,
    last_name: string?,
    is_forum: true?,
    is_direct_messages: true?,
    accent_color_id: number,
    max_reaction_count: number,
    photo: ChatPhoto?,
    active_usernames: {string}?,
    birthdate: Birthdate?,
    business_intro: BusinessIntro?,
    business_location: BusinessLocation?,
    business_opening_hours: BusinessOpeningHours?,
    personal_chat: Chat?,
    parent_chat: Chat?,
    available_reactions: {ReactionType}?,
    background_custom_emoji_id: string?,
    profile_accent_color_id: number?,
    profile_background_custom_emoji_id: string?,
    emoji_status_custom_emoji_id: string?,
    emoji_status_expiration_date: number?,
    bio: string?,
    has_private_forwards: true?,
    has_restricted_voice_and_video_messages: true?,
    join_to_send_messages: true?,
    join_by_request: true?,
    description: string?,
    invite_link: string?,
    pinned_message: Message?,
    permissions: ChatPermissions?,
    accepted_gift_types: AcceptedGiftTypes,
    can_send_paid_media: true?,
    slow_mode_delay: number?,
    unrestrict_boost_count: number?,
    message_auto_delete_time: number?,
    has_aggressive_anti_spam_enabled: true?,
    has_hidden_members: true?,
    has_protected_content: true?,
    has_visible_history: true?,
    sticker_set_name: string?,
    can_set_sticker_set: true?,
    custom_emoji_sticker_set_name: string?,
    linked_chat_id: number?,
    location: ChatLocation?,
    rating: UserRating?,
    first_profile_audio: Audio?,
    unique_gift_colors: UniqueGiftColors?,
    paid_message_star_count: number?,
    guard_bot: User?,
    community: Community?,
    ton_wallet_card: TonWalletCard?,
    share_theme: ChatShareTheme?,
}

export type MessageId = {
    message_id: number,
}

export type ReplyParameters = {
    message_id: number?,
    chat_id: (number | string)?,
    ephemeral_message_id: number?,
    allow_sending_without_reply: boolean?,
    quote: string?,
    quote_parse_mode: string?,
    quote_entities: {MessageEntity}?,
    quote_rich_texts: {RichText}?,
    quote_position: number?,
    checklist_task_id: number?,
    poll_option_id: string?,
}

export type EphemeralMessageParameters = {
    receiver_user_id: number?,
    callback_query_id: string?,
    replace_callback_query_message: boolean?,
}

export type InputPollMedia =
    | InputMediaAnimation
    | InputMediaAudio
    | InputMediaDocument
    | InputMediaLivePhoto
    | InputMediaLocation
    | InputMediaPhoto
    | InputMediaVenue
    | InputMediaVideo

export type InputPollOptionMedia =
    | InputMediaAnimation
    | InputMediaLink
    | InputMediaLivePhoto
    | InputMediaLocation
    | InputMediaPhoto
    | InputMediaSticker
    | InputMediaVenue
    | InputMediaVideo

export type InputPollOption = {
    text: string,
    text_parse_mode: string?,
    text_entities: {MessageEntity}?,
    media: InputPollOptionMedia?,
}

export type InputChecklistTask = {
    id: number,
    text: string,
    parse_mode: string?,
    text_entities: {MessageEntity}?,
}

export type InputChecklist = {
    title: string,
    parse_mode: string?,
    title_entities: {MessageEntity}?,
    tasks: {InputChecklistTask},
    others_can_add_tasks: boolean?,
    others_can_mark_tasks_as_done: boolean?,
}

export type SuggestedPostParameters = {
    price: SuggestedPostPrice?,
    send_date: number?,
}

export type UserProfilePhotos = {
    total_count: number,
    photos: {{PhotoSize}},
}

export type UserProfileAudios = {
    total_count: number,
    audios: {Audio},
}

export type ReplyKeyboardMarkup = {
    keyboard: {{KeyboardButton}},
    is_persistent: boolean?,
    resize_keyboard: boolean?,
    one_time_keyboard: boolean?,
    input_field_placeholder: string?,
    selective: boolean?,
    force_reply: boolean?,
}

export type KeyboardButton = {
    text: string,
    icon_custom_emoji_id: string?,
    style: string?,
    request_users: KeyboardButtonRequestUsers?,
    request_chat: KeyboardButtonRequestChat?,
    request_managed_bot: KeyboardButtonRequestManagedBot?,
    request_contact: boolean?,
    request_location: boolean?,
    request_poll: KeyboardButtonPollType?,
    web_app: WebAppInfo?,
}

export type KeyboardButtonRequestUsers = {
    request_id: number,
    user_is_bot: boolean?,
    user_is_premium: boolean?,
    max_quantity: number?,
    request_name: boolean?,
    request_username: boolean?,
    request_photo: boolean?,
}

export type KeyboardButtonRequestChat = {
    request_id: number,
    chat_is_channel: boolean,
    chat_is_forum: boolean?,
    chat_has_username: boolean?,
    chat_is_created: boolean?,
    user_administrator_rights: ChatAdministratorRights?,
    bot_administrator_rights: ChatAdministratorRights?,
    bot_is_member: boolean?,
    request_title: boolean?,
    request_username: boolean?,
    request_photo: boolean?,
}

export type KeyboardButtonRequestManagedBot = {
    request_id: number,
    suggested_name: string?,
    suggested_username: string?,
}

export type KeyboardButtonPollType = {
    type: string?,
}

export type ReplyKeyboardRemove = {
    remove_keyboard: true,
    selective: boolean?,
}

export type ForceReply = {
    force_reply: true,
    input_field_placeholder: string?,
    selective: boolean?,
}

export type ChatPhoto = {
    small_file_id: string,
    small_file_unique_id: string,
    big_file_id: string,
    big_file_unique_id: string,
}

export type ChatAdministratorRights = {
    is_anonymous: boolean,
    can_manage_chat: boolean,
    can_delete_messages: boolean,
    can_manage_video_chats: boolean,
    can_restrict_members: boolean,
    can_promote_members: boolean,
    can_change_info: boolean,
    can_invite_users: boolean,
    can_post_stories: boolean,
    can_edit_stories: boolean,
    can_delete_stories: boolean,
    can_post_messages: boolean?,
    can_edit_messages: boolean?,
    can_pin_messages: boolean?,
    can_manage_topics: boolean?,
    can_manage_direct_messages: boolean?,
    can_manage_tags: boolean?,
    can_send_welcome_messages: boolean,
}

export type ChatPermissions = {
    can_send_messages: boolean?,
    can_send_audios: boolean?,
    can_send_documents: boolean?,
    can_send_photos: boolean?,
    can_send_videos: boolean?,
    can_send_video_notes: boolean?,
    can_send_voice_notes: boolean?,
    can_send_polls: boolean?,
    can_send_other_messages: boolean?,
    can_add_web_page_previews: boolean?,
    can_react_to_messages: boolean?,
    can_edit_tag: boolean?,
    can_change_info: boolean?,
    can_invite_users: boolean?,
    can_pin_messages: boolean?,
    can_manage_topics: boolean?,
}

export type Birthdate = {
    day: number,
    month: number,
    year: number?,
}

export type BusinessIntro = {
    title: string?,
    message: string?,
    sticker: Sticker?,
}

export type BusinessLocation = {
    address: string,
    location: Location?,
}

export type BusinessOpeningHoursInterval = {
    opening_minute: number,
    closing_minute: number,
}

export type BusinessOpeningHours = {
    time_zone_name: string,
    opening_hours: {BusinessOpeningHoursInterval},
}

export type UserRating = {
    level: number,
    rating: number,
    current_level_rating: number,
    next_level_rating: number?,
}

export type EmojiType =
    | EmojiTypeEmoji
    | EmojiTypeCustomEmoji

export type EmojiTypeEmoji = {
    type: "emoji",
    emoji: string,
}

export type EmojiTypeCustomEmoji = {
    type: "custom_emoji",
    custom_emoji_id: string,
}

export type ChatShareTheme =
    | ChatShareThemeEmoji
    | ChatShareThemeUniqueGift

export type ChatShareThemeEmoji = {
    type: "emoji",
    emojis: {EmojiType},
    background_backdrop_id: number?,
}

export type ChatShareThemeUniqueGift = {
    type: "unique_gift",
    gift: UniqueGift,
}

export type ChatShareThemeBackdrops = {
    backdrops: {ChatShareThemeBackdrop},
}

export type ChatShareThemeBackdrop = {
    id: number,
    name: string,
    colors: UniqueGiftBackdropColors,
}

export type LocationAddress = {
    country_code: string,
    state: string?,
    city: string?,
    street: string?,
}

export type StoryAreaType =
    | StoryAreaTypeLocation
    | StoryAreaTypeSuggestedReaction
    | StoryAreaTypeLink
    | StoryAreaTypeWeather
    | StoryAreaTypeUniqueGift

export type StoryAreaTypeLocation = {
    type: "location",
    latitude: number,
    longitude: number,
    address: LocationAddress?,
}

export type StoryAreaTypeSuggestedReaction = {
    type: "suggested_reaction",
    reaction_type: ReactionType,
    is_dark: boolean?,
    is_flipped: boolean?,
}

export type StoryAreaTypeLink = {
    type: "link",
    url: string,
}

export type StoryAreaTypeWeather = {
    type: "weather",
    temperature: number,
    emoji: string,
    background_color: number,
}

export type StoryAreaTypeUniqueGift = {
    type: "unique_gift",
    name: string,
}

export type StoryArea = {
    position: AreaPosition,
    type: StoryAreaType,
}

export type ChatLocation = {
    location: Location,
    address: string,
}

export type ForumTopic = {
    message_thread_id: number,
    name: string,
    icon_color: number,
    icon_custom_emoji_id: string?,
    is_name_implicit: true?,
}

export type Gifts = {
    gifts: {Gift},
}

export type OwnedGift =
    | OwnedGiftRegular
    | OwnedGiftUnique

export type OwnedGiftRegular = {
    type: "regular",
    gift: Gift,
    owned_gift_id: string?,
    sender_user: User?,
    send_date: number,
    text: string?,
    entities: {MessageEntity}?,
    is_private: true?,
    is_saved: true?,
    can_be_upgraded: true?,
    was_refunded: true?,
    convert_star_count: number?,
    prepaid_upgrade_star_count: number?,
    is_upgrade_separate: true?,
    unique_gift_number: number?,
}

export type OwnedGiftUnique = {
    type: "unique",
    gift: UniqueGift,
    owned_gift_id: string?,
    sender_user: User?,
    send_date: number,
    is_saved: true?,
    can_be_transferred: true?,
    transfer_star_count: number?,
    next_transfer_date: number?,
}

export type OwnedGifts = {
    total_count: number,
    gifts: {OwnedGift},
    next_offset: string?,
}

export type BotAccessSettings = {
    is_access_restricted: boolean,
    added_users: {User}?,
}

export type AcceptedGiftTypes = {
    unlimited_gifts: boolean,
    limited_gifts: boolean,
    unique_gifts: boolean,
    premium_subscription: boolean,
    gifts_from_channels: boolean,
}

export type BotCommand = {
    command: string,
    description: string,
    is_ephemeral: boolean?,
}

export type BotCommandScope =
    | BotCommandScopeDefault
    | BotCommandScopeAllPrivateChats
    | BotCommandScopeAllGroupChats
    | BotCommandScopeAllChatAdministrators
    | BotCommandScopeChat
    | BotCommandScopeChatAdministrators
    | BotCommandScopeChatMember

export type BotCommandScopeDefault = {
    type: "default",
}

export type BotCommandScopeAllPrivateChats = {
    type: "all_private_chats",
}

export type BotCommandScopeAllGroupChats = {
    type: "all_group_chats",
}

export type BotCommandScopeAllChatAdministrators = {
    type: "all_chat_administrators",
}

export type BotCommandScopeChat = {
    type: "chat",
    chat_id: number | string,
}

export type BotCommandScopeChatAdministrators = {
    type: "chat_administrators",
    chat_id: number | string,
}

export type BotCommandScopeChatMember = {
    type: "chat_member",
    chat_id: number | string,
    user_id: number,
}

export type BotName = {
    name: string,
}

export type BotDescription = {
    description: string,
}

export type BotShortDescription = {
    short_description: string,
}

export type MenuButton =
    | MenuButtonCommands
    | MenuButtonWebApp
    | MenuButtonDefault

export type MenuButtonCommands = {
    type: "commands",
}

export type MenuButtonWebApp = {
    type: "web_app",
    text: string,
    web_app: WebAppInfo,
}

export type MenuButtonDefault = {
    type: "default",
}

export type UserChatBoosts = {
    boosts: {ChatBoost},
}

export type SentWebAppMessage = {
    inline_message_id: string?,
}

export type SentGuestMessage = {
    inline_message_id: string,
}

export type PreparedInlineMessage = {
    id: string,
    expiration_date: number,
}

export type PreparedKeyboardButton = {
    id: string,
}

export type ResponseParameters = {
    migrate_to_chat_id: number?,
    retry_after: number?,
}

export type InputMedia =
    | InputMediaAnimation
    | InputMediaAudio
    | InputMediaDocument
    | InputMediaLivePhoto
    | InputMediaPhoto
    | InputMediaVideo

export type InputMediaAnimation = {
    type: "animation",
    media: string,
    thumbnail: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    width: number?,
    height: number?,
    duration: number?,
    has_spoiler: boolean?,
}

export type InputMediaAudio = {
    type: "audio",
    media: string,
    thumbnail: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    duration: number?,
    performer: string?,
    title: string?,
}

export type InputMediaDocument = {
    type: "document",
    media: string,
    thumbnail: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    disable_content_type_detection: boolean?,
}

export type InputMediaLink = {
    type: "link",
    url: string,
}

export type InputMediaLivePhoto = {
    type: "live_photo",
    media: string,
    photo: string,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    has_spoiler: boolean?,
}

export type InputMediaLocation = {
    type: "location",
    latitude: number,
    longitude: number,
    horizontal_accuracy: number?,
}

export type InputMediaPhoto = {
    type: "photo",
    media: string,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    has_spoiler: boolean?,
}

export type InputMediaSticker = {
    type: "sticker",
    media: string,
    emoji: string?,
}

export type InputMediaVenue = {
    type: "venue",
    latitude: number,
    longitude: number,
    title: string,
    address: string,
    foursquare_id: string?,
    foursquare_type: string?,
    google_place_id: string?,
    google_place_type: string?,
}

export type InputMediaVideo = {
    type: "video",
    media: string,
    thumbnail: string?,
    cover: string?,
    start_timestamp: number?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    width: number?,
    height: number?,
    duration: number?,
    supports_streaming: boolean?,
    has_spoiler: boolean?,
}

export type InputMediaVoiceNote = {
    type: "voice_note",
    media: string,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    duration: number?,
}

-- Path of the file to upload, as in the files argument of tgbot.MethodFile
export type InputFile = string

export type InputPaidMedia =
    | InputPaidMediaLivePhoto
    | InputPaidMediaPhoto
    | InputPaidMediaVideo

export type InputPaidMediaLivePhoto = {
    type: "live_photo",
    media: string,
    photo: string,
}

export type InputPaidMediaPhoto = {
    type: "photo",
    media: string,
}

export type InputPaidMediaVideo = {
    type: "video",
    media: string,
    thumbnail: string?,
    cover: string?,
    start_timestamp: number?,
    width: number?,
    height: number?,
    duration: number?,
    supports_streaming: boolean?,
}

export type InputProfilePhoto =
    | InputProfilePhotoStatic
    | InputProfilePhotoAnimated

export type InputProfilePhotoStatic = {
    type: "static",
    photo: string,
}

export type InputProfilePhotoAnimated = {
    type: "animated",
    animation: string,
    main_frame_timestamp: number?,
}

export type InputStoryContent =
    | InputStoryContentPhoto
    | InputStoryContentVideo

export type InputStoryContentPhoto = {
    type: "photo",
    photo: string,
}

export type InputStoryContentVideo = {
    type: "video",
    video: string,
    duration: number?,
    cover_frame_timestamp: number?,
    is_animation: boolean?,
}

export type StickerSet = {
    name: string,
    title: string,
    sticker_type: string,
    stickers: {Sticker},
    thumbnail: PhotoSize?,
}

export type InputSticker = {
    sticker: string,
    format: string,
    emoji_list: {string},
    mask_position: MaskPosition?,
    keywords: {string}?,
}

export type InputRichMessage = {
    blocks: {InputRichBlock}?,
    html: string?,
    markdown: string?,
    media: {InputRichMessageMedia}?,
    is_rtl: boolean?,
    skip_entity_detection: boolean?,
}

export type InputRichMessageMedia = {
    id: string,
    media: InputMediaAnimation | InputMediaAudio | InputMediaDocument | InputMediaPhoto | InputMediaVideo | InputMediaVoiceNote,
}

export type InputRichBlockListItem = {
    blocks: {InputRichBlock},
    has_checkbox: true?,
    is_checked: true?,
    value: number?,
    type: string?,
}

export type InputRichBlock =
    | InputRichBlockParagraph
    | InputRichBlockSectionHeading
    | InputRichBlockPreformatted
    | InputRichBlockFooter
    | InputRichBlockDivider
    | InputRichBlockMathematicalExpression
    | InputRichBlockAnchor
    | InputRichBlockList
    | InputRichBlockBlockQuotation
    | InputRichBlockExpandableBlockQuotation
    | InputRichBlockPullQuotation
    | InputRichBlockCollage
    | InputRichBlockSlideshow
    | InputRichBlockTable
    | InputRichBlockDetails
    | InputRichBlockMap
    | InputRichBlockButtons
    | InputRichBlockAnimation
    | InputRichBlockAudio
    | InputRichBlockDocument
    | InputRichBlockPhoto
    | InputRichBlockVideo
    | InputRichBlockVoiceNote
    | InputRichBlockThinking

export type InputRichBlockParagraph = {
    type: "paragraph",
    text: RichText,
}

export type InputRichBlockSectionHeading = {
    type: "heading",
    text: RichText,
    size: number,
}

export type InputRichBlockPreformatted = {
    type: "pre",
    text: RichText,
    language: string?,
}

export type InputRichBlockFooter = {
    type: "footer",
    text: RichText,
}

export type InputRichBlockDivider = {
    type: "divider",
}

export type InputRichBlockMathematicalExpression = {
    type: "mathematical_expression",
    expression: string,
}

export type InputRichBlockAnchor = {
    type: "anchor",
    name: string,
}

export type InputRichBlockList = {
    type: "list",
    items: {InputRichBlockListItem},
}

export type InputRichBlockBlockQuotation = {
    type: "blockquote",
    blocks: {InputRichBlock},
    credit: RichText?,
}

export type InputRichBlockExpandableBlockQuotation = {
    type: "expandable_blockquote",
    blocks: {InputRichBlock},
    credit: RichText?,
}

export type InputRichBlockPullQuotation = {
    type: "pullquote",
    text: RichText,
    credit: RichText?,
}

export type InputRichBlockCollage = {
    type: "collage",
    blocks: {InputRichBlock},
    caption: RichBlockCaption?,
}

export type InputRichBlockSlideshow = {
    type: "slideshow",
    blocks: {InputRichBlock},
    caption: RichBlockCaption?,
}

export type InputRichBlockTable = {
    type: "table",
    cells: {{RichBlockTableCell}},
    is_bordered: true?,
    is_striped: true?,
    is_compact: true?,
    caption: RichText?,
}

export type InputRichBlockDetails = {
    type: "details",
    summary: RichText,
    blocks: {InputRichBlock},
    is_open: true?,
}

export type InputRichBlockMap = {
    type: "map",
    location: Location,
    zoom: number?,
    width: number?,
    height: number?,
    caption: RichBlockCaption?,
}

export type InputRichBlockButtons = {
    type: "buttons",
    buttons: {RichMessageButton},
    align: string?,
}

export type InputRichBlockAnimation = {
    type: "animation",
    animation: InputMediaAnimation,
    caption: RichBlockCaption?,
}

export type InputRichBlockAudio = {
    type: "audio",
    audio: InputMediaAudio,
    caption: RichBlockCaption?,
}

export type InputRichBlockDocument = {
    type: "document",
    document: InputMediaDocument,
    caption: RichBlockCaption?,
}

export type InputRichBlockPhoto = {
    type: "photo",
    photo: InputMediaPhoto,
    caption: RichBlockCaption?,
}

export type InputRichBlockVideo = {
    type: "video",
    video: InputMediaVideo,
    caption: RichBlockCaption?,
}

export type InputRichBlockVoiceNote = {
    type: "voice_note",
    voice_note: InputMediaVoiceNote,
    caption: RichBlockCaption?,
}

export type InputRichBlockThinking = {
    type: "thinking",
    text: RichText,
}

export type InlineQueryResultsButton = {
    text: string,
    web_app: WebAppInfo?,
    start_parameter: string?,
}

export type InlineQueryResult =
    | InlineQueryResultCachedAudio
    | InlineQueryResultCachedDocument
    | InlineQueryResultCachedGif
    | InlineQueryResultCachedMpeg4Gif
    | InlineQueryResultCachedPhoto
    | InlineQueryResultCachedSticker
    | InlineQueryResultCachedVideo
    | InlineQueryResultCachedVoice
    | InlineQueryResultArticle
    | InlineQueryResultAudio
    | InlineQueryResultContact
    | InlineQueryResultGame
    | InlineQueryResultDocument
    | InlineQueryResultGif
    | InlineQueryResultLocation
    | InlineQueryResultMpeg4Gif
    | InlineQueryResultPhoto
    | InlineQueryResultVenue
    | InlineQueryResultVideo
    | InlineQueryResultVoice

export type InlineQueryResultArticle = {
    type: "article",
    id: string,
    title: string,
    input_message_content: InputMessageContent,
    reply_markup: InlineKeyboardMarkup?,
    url: string?,
    description: string?,
    thumbnail_url: string?,
    thumbnail_width: number?,
    thumbnail_height: number?,
}

export type InlineQueryResultPhoto = {
    type: "photo",
    id: string,
    photo_url: string,
    thumbnail_url: string,
    photo_width: number?,
    photo_height: number?,
    title: string?,
    description: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultGif = {
    type: "gif",
    id: string,
    gif_url: string,
    gif_width: number?,
    gif_height: number?,
    gif_duration: number?,
    thumbnail_url: string,
    thumbnail_mime_type: string?,
    title: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultMpeg4Gif = {
    type: "mpeg4_gif",
    id: string,
    mpeg4_url: string,
    mpeg4_width: number?,
    mpeg4_height: number?,
    mpeg4_duration: number?,
    thumbnail_url: string,
    thumbnail_mime_type: string?,
    title: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultVideo = {
    type: "video",
    id: string,
    video_url: string,
    mime_type: string,
    thumbnail_url: string,
    title: string,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    video_width: number?,
    video_height: number?,
    video_duration: number?,
    description: string?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultAudio = {
    type: "audio",
    id: string,
    audio_url: string,
    title: string,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    performer: string?,
    audio_duration: number?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultVoice = {
    type: "voice",
    id: string,
    voice_url: string,
    title: string,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    voice_duration: number?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultDocument = {
    type: "document",
    id: string,
    title: string,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    document_url: string,
    mime_type: string,
    description: string?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
    thumbnail_url: string?,
    thumbnail_width: number?,
    thumbnail_height: number?,
}

export type InlineQueryResultLocation = {
    type: "location",
    id: string,
    latitude: number,
    longitude: number,
    title: string,
    horizontal_accuracy: number?,
    live_period: number?,
    heading: number?,
    proximity_alert_radius: number?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
    thumbnail_url: string?,
    thumbnail_width: number?,
    thumbnail_height: number?,
}

export type InlineQueryResultVenue = {
    type: "venue",
    id: string,
    latitude: number,
    longitude: number,
    title: string,
    address: string,
    foursquare_id: string?,
    foursquare_type: string?,
    google_place_id: string?,
    google_place_type: string?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
    thumbnail_url: string?,
    thumbnail_width: number?,
    thumbnail_height: number?,
}

export type InlineQueryResultContact = {
    type: "contact",
    id: string,
    phone_number: string,
    first_name: string,
    last_name: string?,
    vcard: string?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
    thumbnail_url: string?,
    thumbnail_width: number?,
    thumbnail_height: number?,
}

export type InlineQueryResultGame = {
    type: "game",
    id: string,
    game_short_name: string,
    reply_markup: InlineKeyboardMarkup?,
}

export type InlineQueryResultCachedPhoto = {
    type: "photo",
    id: string,
    photo_file_id: string,
    title: string?,
    description: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultCachedGif = {
    type: "gif",
    id: string,
    gif_file_id: string,
    title: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultCachedMpeg4Gif = {
    type: "mpeg4_gif",
    id: string,
    mpeg4_file_id: string,
    title: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultCachedSticker = {
    type: "sticker",
    id: string,
    sticker_file_id: string,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultCachedDocument = {
    type: "document",
    id: string,
    title: string,
    document_file_id: string,
    description: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultCachedVideo = {
    type: "video",
    id: string,
    video_file_id: string,
    title: string,
    description: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultCachedVoice = {
    type: "voice",
    id: string,
    voice_file_id: string,
    title: string,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InlineQueryResultCachedAudio = {
    type: "audio",
    id: string,
    audio_file_id: string,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    reply_markup: InlineKeyboardMarkup?,
    input_message_content: InputMessageContent?,
}

export type InputMessageContent =
    | InputTextMessageContent
    | InputRichMessageContent
    | InputLocationMessageContent
    | InputVenueMessageContent
    | InputContactMessageContent
    | InputInvoiceMessageContent
    | InputWidgetMessageContent
    | InputSharedWidgetMessageContent

export type InputTextMessageContent = {
    message_text: string,
    parse_mode: string?,
    entities: {MessageEntity}?,
    link_preview_options: LinkPreviewOptions?,
}

export type InputRichMessageContent = {
    rich_message: InputRichMessage,
}

export type InputLocationMessageContent = {
    latitude: number,
    longitude: number,
    horizontal_accuracy: number?,
    live_period: number?,
    heading: number?,
    proximity_alert_radius: number?,
}

export type InputVenueMessageContent = {
    latitude: number,
    longitude: number,
    title: string,
    address: string,
    foursquare_id: string?,
    foursquare_type: string?,
    google_place_id: string?,
    google_place_type: string?,
}

export type InputContactMessageContent = {
    phone_number: string,
    first_name: string,
    last_name: string?,
    vcard: string?,
}

export type InputInvoiceMessageContent = {
    title: string,
    description: string,
    payload: string,
    provider_token: string?,
    currency: string,
    prices: {LabeledPrice},
    max_tip_amount: number?,
    suggested_tip_amounts: {number}?,
    provider_data: string?,
    photo_url: string?,
    photo_size: number?,
    photo_width: number?,
    photo_height: number?,
    need_name: boolean?,
    need_phone_number: boolean?,
    need_email: boolean?,
    need_shipping_address: boolean?,
    send_phone_number_to_provider: boolean?,
    send_email_to_provider: boolean?,
    is_flexible: boolean?,
}

export type InputWidgetMessageContent = {
    html: string,
    width: number?,
    height: number?,
    public_data: string?,
    chat_data: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
    allow_queries: boolean?,
    is_shared: boolean?,
}

export type InputSharedWidgetMessageContent = {
    widget_id: string,
    chat_data: string?,
    caption: string?,
    parse_mode: string?,
    caption_entities: {MessageEntity}?,
    show_caption_above_media: boolean?,
}

export type LabeledPrice = {
    label: string,
    amount: number,
}

export type ShippingOption = {
    id: string,
    title: string,
    prices: {LabeledPrice},
}

export type RevenueWithdrawalState =
    | RevenueWithdrawalStatePending
    | RevenueWithdrawalStateSucceeded
    | RevenueWithdrawalStateFailed

export type RevenueWithdrawalStatePending = {
    type: "pending",
}

export type RevenueWithdrawalStateSucceeded = {
    type: "succeeded",
    date: number,
    url: string,
}

export type RevenueWithdrawalStateFailed = {
    type: "failed",
}

export type AffiliateInfo = {
    affiliate_user: User?,
    affiliate_chat: Chat?,
    commission_per_mille: number,
    amount: number,
    nanostar_amount: number?,
}

export type TransactionPartner =
    | TransactionPartnerUser
    | TransactionPartnerChat
    | TransactionPartnerAffiliateProgram
    | TransactionPartnerFragment
    | TransactionPartnerTelegramAds
    | TransactionPartnerTelegramApi
    | TransactionPartnerOther

export type TransactionPartnerUser = {
    type: "user",
    transaction_type: string,
    user: User,
    affiliate: AffiliateInfo?,
    invoice_payload: string?,
    subscription_period: number?,
    paid_media: {PaidMedia}?,
    paid_media_payload: string?,
    gift: Gift?,
    premium_subscription_duration: number?,
}

export type TransactionPartnerChat = {
    type: "chat",
    chat: Chat,
    gift: Gift?,
}

export type TransactionPartnerAffiliateProgram = {
    type: "affiliate_program",
    sponsor_user: User?,
    commission_per_mille: number,
}

export type TransactionPartnerFragment = {
    type: "fragment",
    withdrawal_state: RevenueWithdrawalState?,
}

export type TransactionPartnerTelegramAds = {
    type: "telegram_ads",
}

export type TransactionPartnerTelegramApi = {
    type: "telegram_api",
    request_count: number,
}

export type TransactionPartnerOther = {
    type: "other",
}

export type StarTransaction = {
    id: string,
    amount: number,
    nanostar_amount: number?,
    date: number,
    source: TransactionPartner?,
    receiver: TransactionPartner?,
}

export type StarTransactions = {
    transactions: {StarTransaction},
}

export type PassportElementError =
    | PassportElementErrorDataField
    | PassportElementErrorFrontSide
    | PassportElementErrorReverseSide
    | PassportElementErrorSelfie
    | PassportElementErrorFile
    | PassportElementErrorFiles
    | PassportElementErrorTranslationFile
    | PassportElementErrorTranslationFiles
    | PassportElementErrorUnspecified

export type PassportElementErrorDataField = {
    source: "data",
    type: string,
    field_name: string,
    data_hash: string,
    message: string,
}

export type PassportElementErrorFrontSide = {
    source: "front_side",
    type: string,
    file_hash: string,
    message: string,
}

export type PassportElementErrorReverseSide = {
    source: "reverse_side",
    type: string,
    file_hash: string,
    message: string,
}

export type PassportElementErrorSelfie = {
    source: "selfie",
    type: string,
    file_hash: string,
    message: string,
}

export type PassportElementErrorFile = {
    source: "file",
    type: string,
    file_hash: string,
    message: string,
}

export type PassportElementErrorFiles = {
    source: "files",
    type: string,
    file_hashes: {string},
    message: string,
}

export type PassportElementErrorTranslationFile = {
    source: "translation_file",
    type: string,
    file_hash: string,
    message: string,
}

export type PassportElementErrorTranslationFiles = {
    source: "translation_files",
    type: string,
    file_hashes: {string},
    message: string,
}

export type PassportElementErrorUnspecified = {
    source: "unspecified",
    type: string,
    element_hash: string,
    message: string,
}

export type GameHighScore = {
    position: number,
    user: User,
    score: number,
}

return {}
