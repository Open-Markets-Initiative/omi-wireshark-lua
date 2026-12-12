-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Bitnomial BitnomialExchange Pricefeed Btp 4 Protocol
local omi_bitnomial_bitnomialexchange_pricefeed_btp_v4 = Proto("Omi.Bitnomial.BitnomialExchange.Pricefeed.Btp.v4", "Bitnomial BitnomialExchange Pricefeed Btp 4")

-- Protocol table
local bitnomial_bitnomialexchange_pricefeed_btp_v4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Bitnomial BitnomialExchange Pricefeed Btp 4 Fields
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.ack_id = ProtoField.new("Ack Id", "bitnomial.bitnomialexchange.pricefeed.btp.v4.ackid", ftypes.UINT64)
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.actual_sequence_id = ProtoField.new("Actual Sequence Id", "bitnomial.bitnomialexchange.pricefeed.btp.v4.actualsequenceid", ftypes.UINT32, nil, nil, nil, "Sequence ID actually received, `NULL` if not a sequence ID fault")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.ask_levels = ProtoField.new("Ask Levels", "bitnomial.bitnomialexchange.pricefeed.btp.v4.asklevels", ftypes.STRING, nil, nil, nil, "See Book Level: One price level of a book snapshot side")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.asks_length = ProtoField.new("Asks Length", "bitnomial.bitnomialexchange.pricefeed.btp.v4.askslength", ftypes.UINT32, nil, nil, nil, "Number of bytes for ask levels")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.auth_token = ProtoField.new("Auth Token", "bitnomial.bitnomialexchange.pricefeed.btp.v4.authtoken", ftypes.BYTES, nil, nil, nil, "Shared secret")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.bid_levels = ProtoField.new("Bid Levels", "bitnomial.bitnomialexchange.pricefeed.btp.v4.bidlevels", ftypes.STRING, nil, nil, nil, "See Book Level: One price level of a book snapshot side")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.bids_length = ProtoField.new("Bids Length", "bitnomial.bitnomialexchange.pricefeed.btp.v4.bidslength", ftypes.UINT32, nil, nil, nil, "Number of bytes for bid levels")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.body_encoding = ProtoField.new("Body Encoding", "bitnomial.bitnomialexchange.pricefeed.btp.v4.bodyencoding", ftypes.STRING, nil, nil, nil, "ASCII string for body encoding, describing how to parse the body of the message")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.body_length = ProtoField.new("Body Length", "bitnomial.bitnomialexchange.pricefeed.btp.v4.bodylength", ftypes.UINT16, nil, nil, nil, "Length, in bytes, of the following message body")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.connection_id = ProtoField.new("Connection Id", "bitnomial.bitnomialexchange.pricefeed.btp.v4.connectionid", ftypes.UINT64)
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.disconnect_reason = ProtoField.new("Disconnect Reason", "bitnomial.bitnomialexchange.pricefeed.btp.v4.disconnectreason", ftypes.UINT8, nil, nil, nil, "See Disconnect Reason")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.expected_sequence_id = ProtoField.new("Expected Sequence Id", "bitnomial.bitnomialexchange.pricefeed.btp.v4.expectedsequenceid", ftypes.UINT32, nil, nil, nil, "Sequence ID expected to see next, `NULL` if not a sequence ID fault")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.heartbeat_interval = ProtoField.new("Heartbeat Interval", "bitnomial.bitnomialexchange.pricefeed.btp.v4.heartbeatinterval", ftypes.UINT8, nil, nil, nil, "Heartbeat interval in seconds. If the heartbeat interval is less than or equal to 5 seconds, a default value of 30 seconds will be used instead")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.last_ack_id = ProtoField.new("Last Ack Id", "bitnomial.bitnomialexchange.pricefeed.btp.v4.lastackid", ftypes.UINT64, nil, nil, nil, "Last ackId")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.list_products_id = ProtoField.new("List Products Id", "bitnomial.bitnomialexchange.pricefeed.btp.v4.listproductsid", ftypes.UINT64, nil, nil, nil, "Listing ID from customer, echoed on every reply message")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.login_body = ProtoField.new("Login Body", "bitnomial.bitnomialexchange.pricefeed.btp.v4.loginbody", ftypes.STRING, nil, nil, nil, "Login (Login page): the login and logout requests and their replies")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.login_message_type = ProtoField.new("Login Message Type", "bitnomial.bitnomialexchange.pricefeed.btp.v4.loginmessagetype", ftypes.STRING, nil, nil, nil, "Login message type, the character every Login message opens with")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.market_state = ProtoField.new("Market State", "bitnomial.bitnomialexchange.pricefeed.btp.v4.marketstate", ftypes.STRING, nil, nil, nil, "See Market State Code")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.persist_orders = ProtoField.new("Persist Orders", "bitnomial.bitnomialexchange.pricefeed.btp.v4.persistorders", ftypes.STRING, nil, nil, nil, "Cancel-on-disconnect is default (unused, reserved)")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.price = ProtoField.new("Price", "bitnomial.bitnomialexchange.pricefeed.btp.v4.price", ftypes.INT64, nil, nil, nil, "Price in ticks")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.pricefeed_body = ProtoField.new("Pricefeed Body", "bitnomial.bitnomialexchange.pricefeed.btp.v4.pricefeedbody", ftypes.STRING, nil, nil, nil, "Pricefeed (Pricefeed page): incremental level and trade updates, book snapshots every 10 seconds, and from version 4 the subscription and product listing messages")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.pricefeed_message_type = ProtoField.new("Pricefeed Message Type", "bitnomial.bitnomialexchange.pricefeed.btp.v4.pricefeedmessagetype", ftypes.STRING, nil, nil, nil, "Pricefeed message type, the character every Pricefeed message opens with")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_count = ProtoField.new("Product Count", "bitnomial.bitnomialexchange.pricefeed.btp.v4.productcount", ftypes.UINT32, nil, nil, nil, "Number of product IDs that follow")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_id = ProtoField.new("Product Id", "bitnomial.bitnomialexchange.pricefeed.btp.v4.productid", ftypes.UINT64)
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_ids = ProtoField.new("Product Ids", "bitnomial.bitnomialexchange.pricefeed.btp.v4.productids", ftypes.UINT64, nil, nil, nil, "Product IDs to subscribe to")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.protocol_id = ProtoField.new("Protocol Id", "bitnomial.bitnomialexchange.pricefeed.btp.v4.protocolid", ftypes.STRING, nil, nil, nil, "ASCII string BT for Bitnomial Transfer Protocol")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.quantity = ProtoField.new("Quantity", "bitnomial.bitnomialexchange.pricefeed.btp.v4.quantity", ftypes.UINT32)
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.reject_reason = ProtoField.new("Reject Reason", "bitnomial.bitnomialexchange.pricefeed.btp.v4.rejectreason", ftypes.UINT8, nil, nil, nil, "See Login/out Reject Reason")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.sequence_id = ProtoField.new("Sequence Id", "bitnomial.bitnomialexchange.pricefeed.btp.v4.sequenceid", ftypes.UINT32, nil, nil, nil, "Monotonically incremented message number per sender, sequentially identifying each message in a single direction of a connection, starting at 1 for disambiguation with NULL; a heartbeat always carries 0")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.side = ProtoField.new("Side", "bitnomial.bitnomialexchange.pricefeed.btp.v4.side", ftypes.STRING, nil, nil, nil, "Side: `B` = bid, `A` = ask")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.taker_side = ProtoField.new("Taker Side", "bitnomial.bitnomialexchange.pricefeed.btp.v4.takerside", ftypes.STRING, nil, nil, nil, "Taker side: `B` = bid, `A` = ask")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.version = ProtoField.new("Version", "bitnomial.bitnomialexchange.pricefeed.btp.v4.version", ftypes.UINT16, nil, nil, nil, "Btp protocol version, set in the Login message and used by every later message of the connection")

-- Bitnomial BitnomialExchange Pricefeed Btp 4 Framing
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.btp_header = ProtoField.new("Btp Header", "bitnomial.bitnomialexchange.pricefeed.btp.v4.btpheader", ftypes.STRING, nil, nil, nil, "Btp header, carried by every message: it describes how the body is encoded")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.btp_message = ProtoField.new("Btp Message", "bitnomial.bitnomialexchange.pricefeed.btp.v4.btpmessage", ftypes.STRING, nil, nil, nil, "Bitnomial Btp Tcp Message, a twelve byte header and a body of the encoding and length the header states")

-- Bitnomial BitnomialExchange Pricefeed 4 Application Messages
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.block_trade = ProtoField.new("Block Trade", "bitnomial.bitnomialexchange.pricefeed.btp.v4.blocktrade", ftypes.STRING, nil, nil, nil, "Block Trade: very similar to a Trade except that it does not have takerSide and does not interact with the book")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.book = ProtoField.new("Book", "bitnomial.bitnomialexchange.pricefeed.btp.v4.book", ftypes.STRING, nil, nil, nil, "Book snapshot: only the top 10 levels on each side are generated, and Level updates are not sent for a level out of that scope")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.disconnect_message = ProtoField.new("Disconnect Message", "bitnomial.bitnomialexchange.pricefeed.btp.v4.disconnectmessage", ftypes.STRING, nil, nil, nil, "Disconnect message: an order entry gateway or pricefeed may disconnect a connection at any time for the Disconnect Reasons")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "bitnomial.bitnomialexchange.pricefeed.btp.v4.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Heartbeat message: sequenceId 0, bodyLength 0, body always empty. Sent and expected every heartbeatInterval if no other messages have been sent within the interval")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.level = ProtoField.new("Level", "bitnomial.bitnomialexchange.pricefeed.btp.v4.level", ftypes.STRING, nil, nil, nil, "Level update: the current quantity at the respective price level, a cleared level a zero quantity")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.list_products_request = ProtoField.new("List Products Request", "bitnomial.bitnomialexchange.pricefeed.btp.v4.listproductsrequest", ftypes.STRING, nil, nil, nil, "List Products request (BTP version 4 onward): asks for the products currently available for subscription, answered with one Product Listing per product and a Product Listing End")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.login_logout_ack = ProtoField.new("Login Logout Ack", "bitnomial.bitnomialexchange.pricefeed.btp.v4.loginlogoutack", ftypes.BYTES, nil, nil, nil, "Login/out reply: the login or logout is acknowledged")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.login_logout_reject = ProtoField.new("Login Logout Reject", "bitnomial.bitnomialexchange.pricefeed.btp.v4.loginlogoutreject", ftypes.STRING, nil, nil, nil, "Login/out reply: the login or logout is rejected")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.login_request = ProtoField.new("Login Request", "bitnomial.bitnomialexchange.pricefeed.btp.v4.loginrequest", ftypes.STRING, nil, nil, nil, "Login request. The Bitnomial trading system requires a Connection to be provisioned in order to login; ConnectionIDs are provided as a hex-encoded byte string that must be converted into a single uint64, and AuthTokens as hex-encoded byte strings")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.logout_request = ProtoField.new("Logout Request", "bitnomial.bitnomialexchange.pricefeed.btp.v4.logoutrequest", ftypes.STRING)
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.market_state_message = ProtoField.new("Market State Message", "bitnomial.bitnomialexchange.pricefeed.btp.v4.marketstatemessage", ftypes.STRING, nil, nil, nil, "Market state update, sent over the order entry and pricefeed connections with the same structure. Only Close is useful when constructing the book: it destroys the book, where Open and Halt do not alter it")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_listing = ProtoField.new("Product Listing", "bitnomial.bitnomialexchange.pricefeed.btp.v4.productlisting", ftypes.STRING, nil, nil, nil, "Product Listing (BTP version 4 onward): one per available product in reply to a List Products request")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_listing_end = ProtoField.new("Product Listing End", "bitnomial.bitnomialexchange.pricefeed.btp.v4.productlistingend", ftypes.STRING, nil, nil, nil, "Product Listing End (BTP version 4 onward): terminates the reply to a List Products request")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.subscribe = ProtoField.new("Subscribe", "bitnomial.bitnomialexchange.pricefeed.btp.v4.subscribe", ftypes.STRING, nil, nil, nil, "Subscribe (BTP version 4 onward): adds the products to the session's subscription set; the first Subscribe narrows the session from the all-products default to exactly the requested set. Each product newly added is answered with its current market state and a fresh book snapshot")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.subscribe_all = ProtoField.new("Subscribe All", "bitnomial.bitnomialexchange.pricefeed.btp.v4.subscribeall", ftypes.BYTES, nil, nil, nil, "Subscribe All (BTP version 4 onward): returns the session to the all-products state")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.trade = ProtoField.new("Trade", "bitnomial.bitnomialexchange.pricefeed.btp.v4.trade", ftypes.STRING, nil, nil, nil, "Trade. Customers are not expected to mutate the book upon a trade: each is accompanied by the level updates that do, and trade updates from a match event are sent before them")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.unsubscribe = ProtoField.new("Unsubscribe", "bitnomial.bitnomialexchange.pricefeed.btp.v4.unsubscribe", ftypes.STRING, nil, nil, nil, "Unsubscribe (BTP version 4 onward): removes the products from the session's subscription set; never sends a snapshot")

-- Bitnomial BitnomialExchange Pricefeed Btp 4 Generated Fields
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_ids_index = ProtoField.new("Product Ids Index", "bitnomial.bitnomialexchange.pricefeed.btp.v4.productidsindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Bitnomial BitnomialExchange Pricefeed Btp 4 Element Dissection Options
show.repeating_groups = true
show.application_messages = true
show.headers = true
show.structs = true
show.indexes = true

-- Register Bitnomial BitnomialExchange Pricefeed Btp 4 Show Options
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

-- Handle changed preferences
function omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_application_messages then
    show.application_messages = omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_application_messages
  end
  if show.headers ~= omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_headers then
    show.headers = omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_headers
  end
  if show.repeating_groups ~= omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_repeating_groups then
    show.repeating_groups = omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_repeating_groups
  end
  if show.structs ~= omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_structs then
    show.structs = omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_structs
  end
  if show.indexes ~= omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_indexes then
    show.indexes = omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.prefs.show_indexes
  end
end


-----------------------------------------------------------------------
-- Declare Tree Item Methods
-----------------------------------------------------------------------

-- Fetched once, so a call skips looking its method up on the item
local tree = {
  add = TreeItem.add,
  add_le = TreeItem.add_le,
  set_len = TreeItem.set_len,
  append_text = TreeItem.append_text,
  set_generated = TreeItem.set_generated,
}


-----------------------------------------------------------------------
-- Bitnomial BitnomialExchange Pricefeed Btp 4 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Ack Id

bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id = {}

-- Size: Ack Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.size = 8

-- Parse: Ack Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.parse = TvbRange.le_uint64

-- Display: Ack Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.display = function(value)
  return "Ack Id: "..value
end

-- Dissect: Ack Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.ack_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Actual Sequence Id: Sequence ID actually received, `NULL` if not a sequence ID fault

bitnomial_bitnomialexchange_pricefeed_btp_v4.actual_sequence_id = {}

-- Size: Actual Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.actual_sequence_id.size = 4

-- Parse: Actual Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.actual_sequence_id.parse = TvbRange.le_uint

-- Display: Actual Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.actual_sequence_id.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Actual Sequence Id: No Value"
  end

  return "Actual Sequence Id: "..value
end

-- Dissect: Actual Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.actual_sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.actual_sequence_id.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.actual_sequence_id.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.actual_sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.actual_sequence_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Asks Length: Number of bytes for ask levels

bitnomial_bitnomialexchange_pricefeed_btp_v4.asks_length = {}

-- Size: Asks Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.asks_length.size = 4

-- Parse: Asks Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.asks_length.parse = TvbRange.le_uint

-- Display: Asks Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.asks_length.display = function(value)
  return "Asks Length: "..value
end

-- Dissect: Asks Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.asks_length.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.asks_length.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.asks_length.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.asks_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.asks_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auth Token: Shared secret

bitnomial_bitnomialexchange_pricefeed_btp_v4.auth_token = {}

-- Size: Auth Token
bitnomial_bitnomialexchange_pricefeed_btp_v4.auth_token.size = 32

-- Parse: Auth Token
bitnomial_bitnomialexchange_pricefeed_btp_v4.auth_token.parse = TvbRange.bytes

-- Display: Auth Token
bitnomial_bitnomialexchange_pricefeed_btp_v4.auth_token.display = function(value)
  return "Auth Token: "..value
end

-- Dissect: Auth Token
bitnomial_bitnomialexchange_pricefeed_btp_v4.auth_token.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.auth_token.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.auth_token.parse(range):tohex(false, " ")
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.auth_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.auth_token, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bids Length: Number of bytes for bid levels

bitnomial_bitnomialexchange_pricefeed_btp_v4.bids_length = {}

-- Size: Bids Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.bids_length.size = 4

-- Parse: Bids Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.bids_length.parse = TvbRange.le_uint

-- Display: Bids Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.bids_length.display = function(value)
  return "Bids Length: "..value
end

-- Dissect: Bids Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.bids_length.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.bids_length.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.bids_length.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.bids_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.bids_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Body Encoding: ASCII string for body encoding, describing how to parse the body of the message

bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding = {}

-- Size: Body Encoding
bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.size = 2

-- Parse: Body Encoding
bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.parse = TvbRange.string

-- Display: Body Encoding
bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.labels = {
  ["OE"] = "Body Encoding: Order Entry (OE)",
  ["PF"] = "Body Encoding: Pricefeed (PF)",
  ["LG"] = "Body Encoding: Login (LG)",
  ["MS"] = "Body Encoding: Market State (MS)",
  ["HB"] = "Body Encoding: Heartbeat Message (HB)",
  ["DN"] = "Body Encoding: Disconnect Message (DN)",
}

bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.display = function(value)
  return bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.labels[value] or "Body Encoding: Unknown("..value..")"
end

-- Dissect: Body Encoding
bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.body_encoding, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Body Length: Length, in bytes, of the following message body

bitnomial_bitnomialexchange_pricefeed_btp_v4.body_length = {}

-- Size: Body Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.body_length.size = 2

-- Parse: Body Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.body_length.parse = TvbRange.le_uint

-- Display: Body Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.body_length.display = function(value)
  return "Body Length: "..value
end

-- Dissect: Body Length
bitnomial_bitnomialexchange_pricefeed_btp_v4.body_length.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.body_length.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.body_length.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.body_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.body_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Connection Id

bitnomial_bitnomialexchange_pricefeed_btp_v4.connection_id = {}

-- Size: Connection Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.connection_id.size = 8

-- Parse: Connection Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.connection_id.parse = TvbRange.le_uint64

-- Display: Connection Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.connection_id.display = function(value)
  return "Connection Id: "..value
end

-- Dissect: Connection Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.connection_id.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.connection_id.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.connection_id.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.connection_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.connection_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disconnect Reason: See Disconnect Reason

bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason = {}

-- Size: Disconnect Reason
bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.size = 1

-- Parse: Disconnect Reason
bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.parse = TvbRange.uint

-- Display: Disconnect Reason
bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.labels = {
  [1] = "Disconnect Reason: Sequence Id Fault (1)",
  [2] = "Disconnect Reason: Heartbeat Fault (2)",
  [3] = "Disconnect Reason: Unused Reserved (3)",
  [4] = "Disconnect Reason: Messaging Rate Exceeded Reserved (4)",
  [5] = "Disconnect Reason: Failed To Parse Message (5)",
}

bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.display = function(value)
  return bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.labels[value] or "Disconnect Reason: Unknown("..value..")"
end

-- Dissect: Disconnect Reason
bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.disconnect_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expected Sequence Id: Sequence ID expected to see next, `NULL` if not a sequence ID fault

bitnomial_bitnomialexchange_pricefeed_btp_v4.expected_sequence_id = {}

-- Size: Expected Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.expected_sequence_id.size = 4

-- Parse: Expected Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.expected_sequence_id.parse = TvbRange.le_uint

-- Display: Expected Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.expected_sequence_id.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Expected Sequence Id: No Value"
  end

  return "Expected Sequence Id: "..value
end

-- Dissect: Expected Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.expected_sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.expected_sequence_id.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.expected_sequence_id.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.expected_sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.expected_sequence_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Heartbeat Interval: Heartbeat interval in seconds. If the heartbeat interval is less than or
-- equal to 5 seconds, a default value of 30 seconds will be used instead

bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_interval = {}

-- Size: Heartbeat Interval
bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_interval.size = 1

-- Parse: Heartbeat Interval
bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_interval.parse = TvbRange.uint

-- Display: Heartbeat Interval
bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_interval.display = function(value)
  return "Heartbeat Interval: "..value
end

-- Dissect: Heartbeat Interval
bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_interval.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_interval.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_interval.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_interval.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.heartbeat_interval, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Ack Id

bitnomial_bitnomialexchange_pricefeed_btp_v4.last_ack_id = {}

-- Size: Last Ack Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.last_ack_id.size = 8

-- Parse: Last Ack Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.last_ack_id.parse = TvbRange.le_uint64

-- Display: Last Ack Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.last_ack_id.display = function(value)
  return "Last Ack Id: "..value
end

-- Dissect: Last Ack Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.last_ack_id.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.last_ack_id.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.last_ack_id.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.last_ack_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.last_ack_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- List Products Id: Listing ID from customer, echoed on every reply message

bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id = {}

-- Size: List Products Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.size = 8

-- Parse: List Products Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.parse = TvbRange.le_uint64

-- Display: List Products Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.display = function(value)
  return "List Products Id: "..value
end

-- Dissect: List Products Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.list_products_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Message Type: Login message type, the character every Login message opens with

bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type = {}

-- Size: Login Message Type
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.size = 1

-- Parse: Login Message Type
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.parse = TvbRange.string

-- Display: Login Message Type
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.labels = {
  ["L"] = "Login Message Type: Login Request (L)",
  ["K"] = "Login Message Type: Logout Request (K)",
  ["A"] = "Login Message Type: Login Logout Ack (A)",
  ["R"] = "Login Message Type: Login Logout Reject (R)",
}

bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.display = function(value)
  return bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.labels[value] or "Login Message Type: Unknown("..value..")"
end

-- Dissect: Login Message Type
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.login_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market State: See Market State Code

bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state = {}

-- Size: Market State
bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.size = 1

-- Parse: Market State
bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.parse = TvbRange.string

-- Display: Market State
bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.labels = {
  ["O"] = "Market State: Open (O)",
  ["H"] = "Market State: Halt (H)",
  ["C"] = "Market State: Close (C)",
}

bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.display = function(value)
  return bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.labels[value] or "Market State: Unknown("..value..")"
end

-- Dissect: Market State
bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.market_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Persist Orders: Cancel-on-disconnect is default (unused, reserved)

bitnomial_bitnomialexchange_pricefeed_btp_v4.persist_orders = {}

-- Size: Persist Orders
bitnomial_bitnomialexchange_pricefeed_btp_v4.persist_orders.size = 1

-- Parse: Persist Orders
bitnomial_bitnomialexchange_pricefeed_btp_v4.persist_orders.parse = TvbRange.string

-- Display: Persist Orders
bitnomial_bitnomialexchange_pricefeed_btp_v4.persist_orders.display = function(value)
  return "Persist Orders: "..value
end

-- Dissect: Persist Orders
bitnomial_bitnomialexchange_pricefeed_btp_v4.persist_orders.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.persist_orders.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.persist_orders.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.persist_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.persist_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price in ticks

bitnomial_bitnomialexchange_pricefeed_btp_v4.price = {}

-- Size: Price
bitnomial_bitnomialexchange_pricefeed_btp_v4.price.size = 8

-- Parse: Price
bitnomial_bitnomialexchange_pricefeed_btp_v4.price.parse = TvbRange.le_int64

-- Display: Price
bitnomial_bitnomialexchange_pricefeed_btp_v4.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
bitnomial_bitnomialexchange_pricefeed_btp_v4.price.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.price.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.price.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pricefeed Message Type: Pricefeed message type, the character every Pricefeed message opens with

bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type = {}

-- Size: Pricefeed Message Type
bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.size = 1

-- Parse: Pricefeed Message Type
bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.parse = TvbRange.string

-- Display: Pricefeed Message Type
bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.labels = {
  ["S"] = "Pricefeed Message Type: Subscribe (S)",
  ["U"] = "Pricefeed Message Type: Unsubscribe (U)",
  ["A"] = "Pricefeed Message Type: Subscribe All (A)",
  ["Q"] = "Pricefeed Message Type: List Products Request (Q)",
  ["P"] = "Pricefeed Message Type: Product Listing (P)",
  ["E"] = "Pricefeed Message Type: Product Listing End (E)",
  ["T"] = "Pricefeed Message Type: Trade (T)",
  ["L"] = "Pricefeed Message Type: Level (L)",
  ["B"] = "Pricefeed Message Type: Book (B)",
  ["X"] = "Pricefeed Message Type: Block Trade (X)",
}

bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.display = function(value)
  return bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.labels[value] or "Pricefeed Message Type: Unknown("..value..")"
end

-- Dissect: Pricefeed Message Type
bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.pricefeed_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Count: Number of product IDs that follow

bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count = {}

-- Size: Product Count
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.size = 4

-- Parse: Product Count
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.parse = TvbRange.le_uint

-- Display: Product Count
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.display = function(value)
  return "Product Count: "..value
end

-- Dissect: Product Count
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Id

bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id = {}

-- Size: Product Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.size = 8

-- Parse: Product Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.parse = TvbRange.le_uint64

-- Display: Product Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.display = function(value)
  return "Product Id: "..value
end

-- Dissect: Product Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Product Ids: Product IDs to subscribe to

bitnomial_bitnomialexchange_pricefeed_btp_v4.product_ids = {}

-- Size: Product Ids
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_ids.size = 8

-- Parse: Product Ids
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_ids.parse = TvbRange.le_uint64

-- Display: Product Ids
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_ids.display = function(value)
  return "Product Ids: "..value
end

-- Dissect: Product Ids
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_ids.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_ids.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_ids.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_ids.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_ids, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Protocol Id: ASCII string BT for Bitnomial Transfer Protocol

bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id = {}

-- Size: Protocol Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.size = 2

-- Parse: Protocol Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.parse = TvbRange.string

-- Display: Protocol Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.display = function(value)
  return "Protocol Id: "..value
end

-- Dissect: Protocol Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.protocol_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity

bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity = {}

-- Size: Quantity
bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.size = 4

-- Parse: Quantity
bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.parse = TvbRange.le_uint

-- Display: Quantity
bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Reason: See Login/out Reject Reason

bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason = {}

-- Size: Reject Reason
bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.size = 1

-- Parse: Reject Reason
bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.parse = TvbRange.uint

-- Display: Reject Reason
bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.labels = {
  [1] = "Reject Reason: No Request Received (1)",
  [2] = "Reject Reason: Unauthorized (2)",
  [3] = "Reject Reason: Already Logged In (3)",
  [4] = "Reject Reason: Bad Protocol Version (4)",
}

bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.display = function(value)
  return bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.labels[value] or "Reject Reason: Unknown("..value..")"
end

-- Dissect: Reject Reason
bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Id: Monotonically incremented message number per sender, sequentially identifying each
-- message in a single direction of a connection, starting at 1 for disambiguation with NULL; a
-- heartbeat always carries 0

bitnomial_bitnomialexchange_pricefeed_btp_v4.sequence_id = {}

-- Size: Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.sequence_id.size = 4

-- Parse: Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.sequence_id.parse = TvbRange.le_uint

-- Display: Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.sequence_id.display = function(value)
  return "Sequence Id: "..value
end

-- Dissect: Sequence Id
bitnomial_bitnomialexchange_pricefeed_btp_v4.sequence_id.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.sequence_id.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.sequence_id.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.sequence_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.sequence_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side: `B` = bid, `A` = ask

bitnomial_bitnomialexchange_pricefeed_btp_v4.side = {}

-- Size: Side
bitnomial_bitnomialexchange_pricefeed_btp_v4.side.size = 1

-- Parse: Side
bitnomial_bitnomialexchange_pricefeed_btp_v4.side.parse = TvbRange.string

-- Display: Side
bitnomial_bitnomialexchange_pricefeed_btp_v4.side.labels = {
  ["B"] = "Side: Bid (B)",
  ["A"] = "Side: Ask (A)",
}

bitnomial_bitnomialexchange_pricefeed_btp_v4.side.display = function(value)
  return bitnomial_bitnomialexchange_pricefeed_btp_v4.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
bitnomial_bitnomialexchange_pricefeed_btp_v4.side.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.side.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.side.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Taker Side: Taker side: `B` = bid, `A` = ask

bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side = {}

-- Size: Taker Side
bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.size = 1

-- Parse: Taker Side
bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.parse = TvbRange.string

-- Display: Taker Side
bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.labels = {
  ["B"] = "Taker Side: Bid (B)",
  ["A"] = "Taker Side: Ask (A)",
}

bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.display = function(value)
  return bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.labels[value] or "Taker Side: Unknown("..value..")"
end

-- Dissect: Taker Side
bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.taker_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Version: Btp protocol version, set in the Login message and used by every later message of the
-- connection

bitnomial_bitnomialexchange_pricefeed_btp_v4.version = {}

-- Size: Version
bitnomial_bitnomialexchange_pricefeed_btp_v4.version.size = 2

-- Parse: Version
bitnomial_bitnomialexchange_pricefeed_btp_v4.version.parse = TvbRange.le_uint

-- Display: Version
bitnomial_bitnomialexchange_pricefeed_btp_v4.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
bitnomial_bitnomialexchange_pricefeed_btp_v4.version.dissect = function(buffer, offset, packet, parent)
  local length = bitnomial_bitnomialexchange_pricefeed_btp_v4.version.size
  local range = buffer(offset, length)
  local value = bitnomial_bitnomialexchange_pricefeed_btp_v4.version.parse(range)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Bitnomial BitnomialExchange Pricefeed Btp 4
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Disconnect Message: Disconnect message: an order entry gateway or pricefeed may disconnect a
-- connection at any time for the Disconnect Reasons

bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_message = {}

-- Size: Disconnect Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_message.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.expected_sequence_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.actual_sequence_id.size

-- Display: Disconnect Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Disconnect Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Disconnect Reason: uint8
  index, disconnect_reason = bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_reason.dissect(buffer, index, packet, parent)

  -- Expected Sequence Id: uint32
  index, expected_sequence_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.expected_sequence_id.dissect(buffer, index, packet, parent)

  -- Actual Sequence Id: uint32
  index, actual_sequence_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.actual_sequence_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Disconnect Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.disconnect_message, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Message: Heartbeat message: sequenceId 0, bodyLength 0, body always empty. Sent and
-- expected every heartbeatInterval if no other messages have been sent within the interval

bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_message = {}

-- Display: Heartbeat Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Market State Message: Market state update, sent over the order entry and pricefeed connections
-- with the same structure. Only Close is useful when constructing the book: it destroys the book,
-- where Open and Halt do not alter it

bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state_message = {}

-- Size: Market State Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state_message.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.size

-- Display: Market State Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market State Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market State: char
  index, market_state = bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state.dissect(buffer, index, packet, parent)

  -- Ack Id: uint64
  index, ack_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.dissect(buffer, index, packet, parent)

  -- Product Id: uint64
  index, product_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market State Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.market_state_message, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Logout Reject: Login/out reply: the login or logout is rejected

bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_reject = {}

-- Size: Login Logout Reject
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_reject.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.size

-- Display: Login Logout Reject
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_reject.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Logout Reject
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_reject.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason: uint8
  index, reject_reason = bitnomial_bitnomialexchange_pricefeed_btp_v4.reject_reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Logout Reject
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_reject.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.login_logout_reject, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_reject.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_reject.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_reject.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Logout Ack: Login/out reply: the login or logout is acknowledged

bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_ack = {}

-- Display: Login Logout Ack
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_ack.display = function(packet, parent, length)
  return "Login Logout Ack"
end


-- Dissect: Login Logout Ack
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_ack.dissect = function(buffer, offset, packet, parent)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_ack.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Logout Request

bitnomial_bitnomialexchange_pricefeed_btp_v4.logout_request = {}

-- Size: Logout Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.logout_request.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.persist_orders.size

-- Display: Logout Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.logout_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Persist Orders: char
  index, persist_orders = bitnomial_bitnomialexchange_pricefeed_btp_v4.persist_orders.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.logout_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.logout_request, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.logout_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.logout_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.logout_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request: Login request. The Bitnomial trading system requires a Connection to be
-- provisioned in order to login; ConnectionIDs are provided as a hex-encoded byte string that must
-- be converted into a single uint64, and AuthTokens as hex-encoded byte strings

bitnomial_bitnomialexchange_pricefeed_btp_v4.login_request = {}

-- Size: Login Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_request.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.connection_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.auth_token.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_interval.size

-- Display: Login Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Connection Id: uint64
  index, connection_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.connection_id.dissect(buffer, index, packet, parent)

  -- Auth Token: byte[]
  index, auth_token = bitnomial_bitnomialexchange_pricefeed_btp_v4.auth_token.dissect(buffer, index, packet, parent)

  -- Heartbeat Interval: uint8
  index, heartbeat_interval = bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_interval.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.login_request, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.login_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Message: Branch

bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message = {}

-- Dispatch: Login Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message.dispatch = {
  ["L"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_request.dissect,
  ["K"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.logout_request.dissect,
  ["A"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_ack.dissect,
  ["R"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_logout_reject.dissect,
}

-- Dissect: Login Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message.dissect = function(buffer, offset, packet, parent, login_message_type)
  local dissect = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message.dispatch[login_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Login Body: Login (Login page): the login and logout requests and their replies

bitnomial_bitnomialexchange_pricefeed_btp_v4.login_body = {}

-- Calculate size of: Login Body
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_body.size = function(buffer, offset)
  local index = 0

  index = index + bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.size

  -- Calculate runtime size of Login Message field
  local login_message_offset = offset + index
  local login_message_type = buffer(login_message_offset - 1, 1):string()
  index = index + bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message.size(buffer, login_message_offset, login_message_type)

  return index
end

-- Display: Login Body
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Body
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Message Type: char
  index, login_message_type = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message_type.dissect(buffer, index, packet, parent)

  -- Login Message: Runtime Type with 4 branches
  index = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_message.dissect(buffer, index, packet, parent, login_message_type)

  return index
end

-- Dissect: Login Body
bitnomial_bitnomialexchange_pricefeed_btp_v4.login_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.login_body, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.login_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Block Trade: Block Trade: very similar to a Trade except that it does not have takerSide and does
-- not interact with the book

bitnomial_bitnomialexchange_pricefeed_btp_v4.block_trade = {}

-- Size: Block Trade
bitnomial_bitnomialexchange_pricefeed_btp_v4.block_trade.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.price.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.size

-- Display: Block Trade
bitnomial_bitnomialexchange_pricefeed_btp_v4.block_trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Trade
bitnomial_bitnomialexchange_pricefeed_btp_v4.block_trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ack Id: uint64
  index, ack_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.dissect(buffer, index, packet, parent)

  -- Product Id: uint64
  index, product_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.dissect(buffer, index, packet, parent)

  -- Price: int64
  index, price = bitnomial_bitnomialexchange_pricefeed_btp_v4.price.dissect(buffer, index, packet, parent)

  -- Quantity: uint32
  index, quantity = bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Trade
bitnomial_bitnomialexchange_pricefeed_btp_v4.block_trade.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.block_trade, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.block_trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.block_trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.block_trade.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Ask Levels: See Book Level: One price level of a book snapshot side

bitnomial_bitnomialexchange_pricefeed_btp_v4.ask_levels = {}

-- Size: Ask Levels
bitnomial_bitnomialexchange_pricefeed_btp_v4.ask_levels.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.price.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.size

-- Display: Ask Levels
bitnomial_bitnomialexchange_pricefeed_btp_v4.ask_levels.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ask Levels
bitnomial_bitnomialexchange_pricefeed_btp_v4.ask_levels.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price: int64
  index, price = bitnomial_bitnomialexchange_pricefeed_btp_v4.price.dissect(buffer, index, packet, parent)

  -- Quantity: uint32
  index, quantity = bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ask Levels
bitnomial_bitnomialexchange_pricefeed_btp_v4.ask_levels.dissect = function(buffer, offset, packet, parent)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.ask_levels, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.ask_levels.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.ask_levels.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.ask_levels.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Bid Levels: See Book Level: One price level of a book snapshot side

bitnomial_bitnomialexchange_pricefeed_btp_v4.bid_levels = {}

-- Size: Bid Levels
bitnomial_bitnomialexchange_pricefeed_btp_v4.bid_levels.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.price.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.size

-- Display: Bid Levels
bitnomial_bitnomialexchange_pricefeed_btp_v4.bid_levels.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bid Levels
bitnomial_bitnomialexchange_pricefeed_btp_v4.bid_levels.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Price: int64
  index, price = bitnomial_bitnomialexchange_pricefeed_btp_v4.price.dissect(buffer, index, packet, parent)

  -- Quantity: uint32
  index, quantity = bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bid Levels
bitnomial_bitnomialexchange_pricefeed_btp_v4.bid_levels.dissect = function(buffer, offset, packet, parent)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.bid_levels, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.bid_levels.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.bid_levels.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.bid_levels.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Book: Book snapshot: only the top 10 levels on each side are generated, and Level updates are not
-- sent for a level out of that scope

bitnomial_bitnomialexchange_pricefeed_btp_v4.book = {}

-- Size: Book
bitnomial_bitnomialexchange_pricefeed_btp_v4.book.size = function(buffer, offset)
  local index = 0

  return buffer:len() - (offset + index) 
end

-- Display: Book
bitnomial_bitnomialexchange_pricefeed_btp_v4.book.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Book
bitnomial_bitnomialexchange_pricefeed_btp_v4.book.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Ack Id: uint64
  index, last_ack_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.last_ack_id.dissect(buffer, index, packet, parent)

  -- Product Id: uint64
  index, product_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.dissect(buffer, index, packet, parent)

  -- Bids Length: uint32
  index, bids_length = bitnomial_bitnomialexchange_pricefeed_btp_v4.bids_length.dissect(buffer, index, packet, parent)

  -- Dependency for Bid Levels
  local end_of_payload = index + bids_length

  -- Bid Levels: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, bid_levels = bitnomial_bitnomialexchange_pricefeed_btp_v4.bid_levels.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  -- Asks Length: uint32
  index, asks_length = bitnomial_bitnomialexchange_pricefeed_btp_v4.asks_length.dissect(buffer, index, packet, parent)

  -- Dependency for Ask Levels
  local end_of_payload = index + asks_length

  -- Ask Levels: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, ask_levels = bitnomial_bitnomialexchange_pricefeed_btp_v4.ask_levels.dissect(buffer, index, packet, parent)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Book
bitnomial_bitnomialexchange_pricefeed_btp_v4.book.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.book, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.book.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.book.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.book.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Level: Level update: the current quantity at the respective price level, a cleared level a zero
-- quantity

bitnomial_bitnomialexchange_pricefeed_btp_v4.level = {}

-- Size: Level
bitnomial_bitnomialexchange_pricefeed_btp_v4.level.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.side.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.price.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.size

-- Display: Level
bitnomial_bitnomialexchange_pricefeed_btp_v4.level.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Level
bitnomial_bitnomialexchange_pricefeed_btp_v4.level.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ack Id: uint64
  index, ack_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.dissect(buffer, index, packet, parent)

  -- Product Id: uint64
  index, product_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.dissect(buffer, index, packet, parent)

  -- Side: char
  index, side = bitnomial_bitnomialexchange_pricefeed_btp_v4.side.dissect(buffer, index, packet, parent)

  -- Price: int64
  index, price = bitnomial_bitnomialexchange_pricefeed_btp_v4.price.dissect(buffer, index, packet, parent)

  -- Quantity: uint32
  index, quantity = bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Level
bitnomial_bitnomialexchange_pricefeed_btp_v4.level.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.level, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.level.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.level.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.level.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trade: Trade. Customers are not expected to mutate the book upon a trade: each is accompanied by
-- the level updates that do, and trade updates from a match event are sent before them

bitnomial_bitnomialexchange_pricefeed_btp_v4.trade = {}

-- Size: Trade
bitnomial_bitnomialexchange_pricefeed_btp_v4.trade.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.price.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.size

-- Display: Trade
bitnomial_bitnomialexchange_pricefeed_btp_v4.trade.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade
bitnomial_bitnomialexchange_pricefeed_btp_v4.trade.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ack Id: uint64
  index, ack_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.ack_id.dissect(buffer, index, packet, parent)

  -- Product Id: uint64
  index, product_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.dissect(buffer, index, packet, parent)

  -- Taker Side: char
  index, taker_side = bitnomial_bitnomialexchange_pricefeed_btp_v4.taker_side.dissect(buffer, index, packet, parent)

  -- Price: int64
  index, price = bitnomial_bitnomialexchange_pricefeed_btp_v4.price.dissect(buffer, index, packet, parent)

  -- Quantity: uint32
  index, quantity = bitnomial_bitnomialexchange_pricefeed_btp_v4.quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade
bitnomial_bitnomialexchange_pricefeed_btp_v4.trade.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.trade, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.trade.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.trade.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.trade.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Product Listing End: Product Listing End (BTP version 4 onward): terminates the reply to a List
-- Products request

bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing_end = {}

-- Size: Product Listing End
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing_end.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.size

-- Display: Product Listing End
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing_end.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Product Listing End
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing_end.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- List Products Id: uint64
  index, list_products_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.dissect(buffer, index, packet, parent)

  -- Product Count: uint32
  index, product_count = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Product Listing End
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing_end.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_listing_end, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing_end.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing_end.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing_end.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Product Listing: Product Listing (BTP version 4 onward): one per available product in reply to a
-- List Products request

bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing = {}

-- Size: Product Listing
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.size

-- Display: Product Listing
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Product Listing
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- List Products Id: uint64
  index, list_products_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.dissect(buffer, index, packet, parent)

  -- Product Id: uint64
  index, product_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Product Listing
bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.product_listing, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- List Products Request: List Products request (BTP version 4 onward): asks for the products
-- currently available for subscription, answered with one Product Listing per product and a Product
-- Listing End

bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_request = {}

-- Size: List Products Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_request.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.size

-- Display: List Products Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: List Products Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- List Products Id: uint64
  index, list_products_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: List Products Request
bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_request.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.list_products_request, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Subscribe All: Subscribe All (BTP version 4 onward): returns the session to the all-products
-- state

bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe_all = {}

-- Display: Subscribe All
bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe_all.display = function(packet, parent, length)
  return "Subscribe All"
end


-- Dissect: Subscribe All
bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe_all.dissect = function(buffer, offset, packet, parent)
  local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe_all.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Unsubscribe: Unsubscribe (BTP version 4 onward): removes the products from the session's
-- subscription set; never sends a snapshot

bitnomial_bitnomialexchange_pricefeed_btp_v4.unsubscribe = {}

-- Calculate size of: Unsubscribe
bitnomial_bitnomialexchange_pricefeed_btp_v4.unsubscribe.size = function(buffer, offset)
  local index = 0

  index = index + bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.size

  -- Calculate field size from count
  local product_ids_count = buffer(offset + index - 4, 4):le_uint()
  index = index + product_ids_count * 8

  return index
end

-- Display: Unsubscribe
bitnomial_bitnomialexchange_pricefeed_btp_v4.unsubscribe.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsubscribe
bitnomial_bitnomialexchange_pricefeed_btp_v4.unsubscribe.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Count: uint32
  index, product_count = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.dissect(buffer, index, packet, parent)

  -- Repeating: Product Ids
  for product_ids_index = 1, product_count do
    index, product_ids = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_ids.dissect(buffer, index, packet, parent, product_ids_index)
  end

  return index
end

-- Dissect: Unsubscribe
bitnomial_bitnomialexchange_pricefeed_btp_v4.unsubscribe.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.unsubscribe, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.unsubscribe.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.unsubscribe.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.unsubscribe.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Subscribe: Subscribe (BTP version 4 onward): adds the products to the session's subscription set;
-- the first Subscribe narrows the session from the all-products default to exactly the requested
-- set. Each product newly added is answered with its current market state and a fresh book snapshot

bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe = {}

-- Calculate size of: Subscribe
bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe.size = function(buffer, offset)
  local index = 0

  index = index + bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.size

  -- Calculate field size from count
  local product_ids_count = buffer(offset + index - 4, 4):le_uint()
  index = index + product_ids_count * 8

  return index
end

-- Display: Subscribe
bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Subscribe
bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Product Count: uint32
  index, product_count = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_count.dissect(buffer, index, packet, parent)

  -- Repeating: Product Ids
  for product_ids_index = 1, product_count do
    index, product_ids = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_ids.dissect(buffer, index, packet, parent, product_ids_index)
  end

  return index
end

-- Dissect: Subscribe
bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.subscribe, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Pricefeed Message: Branch

bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message = {}

-- Dispatch: Pricefeed Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message.dispatch = {
  ["S"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe.dissect,
  ["U"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.unsubscribe.dissect,
  ["A"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.subscribe_all.dissect,
  ["Q"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.list_products_request.dissect,
  ["P"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing.dissect,
  ["E"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.product_listing_end.dissect,
  ["T"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.trade.dissect,
  ["L"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.level.dissect,
  ["B"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.book.dissect,
  ["X"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.block_trade.dissect,
}

-- Dissect: Pricefeed Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message.dissect = function(buffer, offset, packet, parent, pricefeed_message_type)
  local dissect = bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message.dispatch[pricefeed_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Pricefeed Body: Pricefeed (Pricefeed page): incremental level and trade updates, book snapshots
-- every 10 seconds, and from version 4 the subscription and product listing messages

bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_body = {}

-- Calculate size of: Pricefeed Body
bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_body.size = function(buffer, offset)
  local index = 0

  index = index + bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.size

  -- Calculate runtime size of Pricefeed Message field
  local pricefeed_message_offset = offset + index
  local pricefeed_message_type = buffer(pricefeed_message_offset - 1, 1):string()
  index = index + bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message.size(buffer, pricefeed_message_offset, pricefeed_message_type)

  return index
end

-- Display: Pricefeed Body
bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Pricefeed Body
bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pricefeed Message Type: char
  index, pricefeed_message_type = bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message_type.dissect(buffer, index, packet, parent)

  -- Pricefeed Message: Runtime Type with 10 branches
  index = bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_message.dissect(buffer, index, packet, parent, pricefeed_message_type)

  return index
end

-- Dissect: Pricefeed Body
bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.pricefeed_body, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

bitnomial_bitnomialexchange_pricefeed_btp_v4.payload = {}

-- Dispatch: Payload
bitnomial_bitnomialexchange_pricefeed_btp_v4.payload.dispatch = {
  ["PF"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.pricefeed_body.dissect,
  ["LG"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.login_body.dissect,
  ["MS"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.market_state_message.dissect,
  ["HB"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.heartbeat_message.dissect,
  ["DN"] = bitnomial_bitnomialexchange_pricefeed_btp_v4.disconnect_message.dissect,
}

-- Dissect: Payload
bitnomial_bitnomialexchange_pricefeed_btp_v4.payload.dissect = function(buffer, offset, packet, parent, body_encoding)
  local dissect = bitnomial_bitnomialexchange_pricefeed_btp_v4.payload.dispatch[body_encoding]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Btp Header: Btp header, carried by every message: it describes how the body is encoded

bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header = {}

-- Size: Btp Header
bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header.size =
  bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.version.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.sequence_id.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.size + 
  bitnomial_bitnomialexchange_pricefeed_btp_v4.body_length.size

-- Display: Btp Header
bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Btp Header
bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Protocol Id: byte[]
  index, protocol_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = bitnomial_bitnomialexchange_pricefeed_btp_v4.version.dissect(buffer, index, packet, parent)

  -- Sequence Id: uint32
  index, sequence_id = bitnomial_bitnomialexchange_pricefeed_btp_v4.sequence_id.dissect(buffer, index, packet, parent)

  -- Body Encoding: byte[]
  index, body_encoding = bitnomial_bitnomialexchange_pricefeed_btp_v4.body_encoding.dissect(buffer, index, packet, parent)

  -- Body Length: uint16
  index, body_length = bitnomial_bitnomialexchange_pricefeed_btp_v4.body_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Btp Header
bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.fields.btp_header, buffer(offset, 0))
    local index = bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Btp Message: Bitnomial Btp Tcp Message, a twelve byte header and a body of the encoding and
-- length the header states

bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_message = {}

-- Verify required size of Tcp packet
bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_message.requiredsize = function(buffer)
  return buffer:len() >= bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header.size
end

-- Dissect Btp Message
bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_message.dissect = function(buffer, packet, parent)
  local index = 0

  -- Btp Header: Struct of 5 fields
  index, btp_header = bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Body Encoding
  local body_encoding = buffer(index - 4, 2):string()

  -- Payload: Runtime Type with 5 branches
  index = bitnomial_bitnomialexchange_pricefeed_btp_v4.payload.dissect(buffer, index, packet, parent, body_encoding)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.init()
end

-- Dissector for Bitnomial BitnomialExchange Pricefeed Btp 4
function omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.name

  local length = buffer:len()
  local index = 0

  -- Dissect each message the segment carries
  while index < length do
    local remaining = length - index

    -- The message length lives in the header: wait for the header before reading it
    if remaining < bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_header.size then
      packet.desegment_offset = index
      packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
      return length
    end

    local size = buffer(index + 10, 2):le_uint() + 12

    -- A message split across segments: ask TCP for exactly the bytes still missing
    if remaining < size then
      packet.desegment_offset = index
      packet.desegment_len = size - remaining
      return length
    end

    local protocol = tree.add(parent, omi_bitnomial_bitnomialexchange_pricefeed_btp_v4, buffer(index, size), omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.description, "("..size.." Bytes)")
    bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_message.dissect(buffer(index, size):tvb(), packet, protocol)
    tree.set_len(protocol, size)
    index = index + size
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Protocol Id Field
bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 2):string()

  if value == "BT" then
    return true
  end

  return false
end

-- Dissector Heuristic for Bitnomial BitnomialExchange Pricefeed Btp 4 (Tcp)
local function omi_bitnomial_bitnomialexchange_pricefeed_btp_v4_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not bitnomial_bitnomialexchange_pricefeed_btp_v4.btp_message.requiredsize(buffer) then return false end

  -- Verify Protocol Id
  if not bitnomial_bitnomialexchange_pricefeed_btp_v4.protocol_id.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_bitnomial_bitnomialexchange_pricefeed_btp_v4
  omi_bitnomial_bitnomialexchange_pricefeed_btp_v4.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Bitnomial BitnomialExchange Pricefeed Btp 4
omi_bitnomial_bitnomialexchange_pricefeed_btp_v4:register_heuristic("tcp", omi_bitnomial_bitnomialexchange_pricefeed_btp_v4_tcp_heuristic)

-- Register Bitnomial BitnomialExchange Pricefeed Btp 4 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_bitnomial_bitnomialexchange_pricefeed_btp_v4)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Bitnomial
--   Version: 4
--   Date: Friday, December 11, 2026
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Protocol Compiler technologies used to produce this file are
-- the subject of patents owned by Scaled Sources LLC.  Those patent
-- rights are retained and are not transferred by this contribution:
--   https://patents.google.com/patent/US12101388B2/en
--   https://patents.google.com/patent/US20240419416A1/en
--   https://patents.google.com/patent/US20260368281A1/en
--
-----------------------------------------------------------------------
