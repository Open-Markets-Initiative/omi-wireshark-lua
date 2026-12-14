-----------------------------------------------------------------------
-- Jpx NseEquities MarketByOrder Flex v1.1 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Japan Exchange Group
--   Version: 1.1
--   Date: Wednesday, November 20, 2024
--   Model: "Jpx.NseEquities.MarketByOrder.Flex.v1.1"
--   Specification: TSEarrowhead_FLEX_MarketbyOrderSpecifications_ver.1.1.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-- Protocol Compiler technologies used to produce this file are
-- the subject of patents owned by Scaled Sources LLC.  Those patent
-- rights are retained and are not transferred by this contribution:
--   https://patents.google.com/patent/US12101388B2/en
--   https://patents.google.com/patent/US20240419416A1/en
--   https://patents.google.com/patent/US20260368281A1/en
--
-----------------------------------------------------------------------

-- Jpx NseEquities MarketByOrder Flex 1.1 Protocol
local omi_jpx_nseequities_marketbyorder_flex_v1_1 = Proto("Omi.Jpx.NseEquities.MarketByOrder.Flex.v1.1", "Jpx NseEquities MarketByOrder Flex 1.1")

-- Protocol table
local jpx_nseequities_marketbyorder_flex_v1_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Jpx NseEquities MarketByOrder Flex 1.1 Fields
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.adopted_pricing_method = ProtoField.new("Adopted Pricing Method", "jpx.nseequities.marketbyorder.flex.v1.1.adoptedpricingmethod", ftypes.UINT8, nil, nil, nil, "Indicates the pricing method in place when the execution occurred")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.best_bid = ProtoField.new("Best Bid", "jpx.nseequities.marketbyorder.flex.v1.1.bestbid", ftypes.DOUBLE, nil, nil, nil, "Best bid at the time the execution processing finishes; set to 0 at market close")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.best_offer = ProtoField.new("Best Offer", "jpx.nseequities.marketbyorder.flex.v1.1.bestoffer", ftypes.DOUBLE, nil, nil, nil, "Best offer at the time the execution processing finishes; set to 0 at market close")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.book_center_price = ProtoField.new("Book Center Price", "jpx.nseequities.marketbyorder.flex.v1.1.bookcenterprice", ftypes.DOUBLE, nil, nil, nil, "Set to the book center price while the Itayose method is in place or while a quote is displayed")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.communication_start_end_flag = ProtoField.new("Communication Start End Flag", "jpx.nseequities.marketbyorder.flex.v1.1.communicationstartendflag", ftypes.UINT8, nil, nil, nil, "Indicates the start or end of communication")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.data = ProtoField.new("Data", "jpx.nseequities.marketbyorder.flex.v1.1.data", ftypes.BYTES, nil, nil, nil, "Variable length payload of FLEX tags including their packet headers")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.execution_price = ProtoField.new("Execution Price", "jpx.nseequities.marketbyorder.flex.v1.1.executionprice", ftypes.DOUBLE)
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.issue_code = ProtoField.new("Issue Code", "jpx.nseequities.marketbyorder.flex.v1.1.issuecode", ftypes.STRING, nil, nil, nil, "Securities Identification Code left aligned with trailing spaces")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.last_price = ProtoField.new("Last Price", "jpx.nseequities.marketbyorder.flex.v1.1.lastprice", ftypes.DOUBLE, nil, nil, nil, "Last price at the time the execution was processed")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.market_status = ProtoField.new("Market Status", "jpx.nseequities.marketbyorder.flex.v1.1.marketstatus", ftypes.UINT8, nil, nil, nil, "Indicates market status")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.match_id = ProtoField.new("Match Id", "jpx.nseequities.marketbyorder.flex.v1.1.matchid", ftypes.UINT32, nil, nil, nil, "Identifier assigned per issue on an execution basis, unique and sequential each business day")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message_count = ProtoField.new("Message Count", "jpx.nseequities.marketbyorder.flex.v1.1.messagecount", ftypes.UINT8, nil, nil, nil, "Number of tags in the packet")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message_type = ProtoField.new("Message Type", "jpx.nseequities.marketbyorder.flex.v1.1.messagetype", ftypes.STRING, nil, nil, nil, "First byte of the tag identifying the message type used as dispatch key")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.modification_flag = ProtoField.new("Modification Flag", "jpx.nseequities.marketbyorder.flex.v1.1.modificationflag", ftypes.UINT8, nil, nil, nil, "When the A tag is generated by a modification order, indicates whether there is a change of time priority")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.multicast_group_number = ProtoField.new("Multicast Group Number", "jpx.nseequities.marketbyorder.flex.v1.1.multicastgroupnumber", ftypes.UINT8, nil, nil, nil, "Multicast Group Number for the request target")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.next_sequence_number = ProtoField.new("Next Sequence Number", "jpx.nseequities.marketbyorder.flex.v1.1.nextsequencenumber", ftypes.UINT32, nil, nil, nil, "For retransmission set to 0; for snapshot indicates the next multicast transmission sequence number that should be received after capturing the snapshot")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.number_of_system_reboots = ProtoField.new("Number Of System Reboots", "jpx.nseequities.marketbyorder.flex.v1.1.numberofsystemreboots", ftypes.UINT8, nil, nil, nil, "For retransmission set to the number of times the system has been rebooted; for snapshot set to 0")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.order_condition = ProtoField.new("Order Condition", "jpx.nseequities.marketbyorder.flex.v1.1.ordercondition", ftypes.UINT8, nil, nil, nil, "Indicates the order condition")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.order_id = ProtoField.new("Order Id", "jpx.nseequities.marketbyorder.flex.v1.1.orderid", ftypes.UINT32, nil, nil, nil, "Identifier assigned per issue on an order basis, unique and sequential each business day")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.packet_length = ProtoField.new("Packet Length", "jpx.nseequities.marketbyorder.flex.v1.1.packetlength", ftypes.UINT16, nil, nil, nil, "Length of remaining bytes after this field")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.packet_number = ProtoField.new("Packet Number", "jpx.nseequities.marketbyorder.flex.v1.1.packetnumber", ftypes.UINT8, nil, nil, nil, "Packet number within a multi packet split set always 0 in arrowhead4 0")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.packet_type = ProtoField.new("Packet Type", "jpx.nseequities.marketbyorder.flex.v1.1.packettype", ftypes.STRING, nil, nil, nil, "First byte of the Tcp packet identifying the packet type used as dispatch key")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.price = ProtoField.new("Price", "jpx.nseequities.marketbyorder.flex.v1.1.price", ftypes.DOUBLE, nil, nil, nil, "Price registered on the order book; for market orders set to the maximum 64-bit value")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.pricing_method = ProtoField.new("Pricing Method", "jpx.nseequities.marketbyorder.flex.v1.1.pricingmethod", ftypes.UINT8, nil, nil, nil, "Indicates method of pricing or status of quote display after the tag is delivered")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.quantity = ProtoField.new("Quantity", "jpx.nseequities.marketbyorder.flex.v1.1.quantity", ftypes.UINT64, nil, nil, nil, "Order quantity registered on the order book in number of shares")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.requested_message_count = ProtoField.new("Requested Message Count", "jpx.nseequities.marketbyorder.flex.v1.1.requestedmessagecount", ftypes.BYTES, nil, nil, nil, "For retransmission set to the number of messages from the first sequence number; for snapshot set to 0")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.reset_start_end_flag = ProtoField.new("Reset Start End Flag", "jpx.nseequities.marketbyorder.flex.v1.1.resetstartendflag", ftypes.UINT8, nil, nil, nil, "When TSE needs to reset all distributed data, this indicates the start or end of the process")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.result_code = ProtoField.new("Result Code", "jpx.nseequities.marketbyorder.flex.v1.1.resultcode", ftypes.STRING, nil, nil, nil, "Set to the result code of the login request")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.sequence_number = ProtoField.new("Sequence Number", "jpx.nseequities.marketbyorder.flex.v1.1.sequencenumber", ftypes.UINT32, nil, nil, nil, "For retransmission set to the first sequence number for the request; for snapshot set to 0")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.short_selling_status = ProtoField.new("Short Selling Status", "jpx.nseequities.marketbyorder.flex.v1.1.shortsellingstatus", ftypes.UINT8, nil, nil, nil, "Indicates application of the Short Selling Regulation")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.side = ProtoField.new("Side", "jpx.nseequities.marketbyorder.flex.v1.1.side", ftypes.STRING, nil, nil, nil, "Indicates buy or sell")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.status_flag = ProtoField.new("Status Flag", "jpx.nseequities.marketbyorder.flex.v1.1.statusflag", ftypes.STRING, nil, nil, nil, "Indicates trading status")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.tag_length = ProtoField.new("Tag Length", "jpx.nseequities.marketbyorder.flex.v1.1.taglength", ftypes.UINT8, nil, nil, nil, "Length in bytes of the Tag Data including the Message Type byte")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.test_mode_flag = ProtoField.new("Test Mode Flag", "jpx.nseequities.marketbyorder.flex.v1.1.testmodeflag", ftypes.UINT8, nil, nil, nil, "Indicates production or test")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.time_microseconds = ProtoField.new("Time Microseconds", "jpx.nseequities.marketbyorder.flex.v1.1.timemicroseconds", ftypes.UINT32, nil, nil, nil, "Time to the nearest microsecond")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.time_seconds_utc = ProtoField.new("Time Seconds", "jpx.nseequities.marketbyorder.flex.v1.1.timeseconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Set to UNIX time (seconds since 1970-01-01 00:00:00 UTC)")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.time_seconds = ProtoField.new("Time Seconds", "jpx.nseequities.marketbyorder.flex.v1.1.timeseconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Set to UNIX time (seconds since 1970-01-01 00:00:00 UTC)")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.total_invalidation = ProtoField.new("Total Invalidation", "jpx.nseequities.marketbyorder.flex.v1.1.totalinvalidation", ftypes.UINT64, nil, nil, nil, "Total volume of invalidated orders in number of shares")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.total_number_of_packets = ProtoField.new("Total Number Of Packets", "jpx.nseequities.marketbyorder.flex.v1.1.totalnumberofpackets", ftypes.UINT8, nil, nil, nil, "Total packet count within a multi packet split set always 0 in arrowhead4 0")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.total_volume = ProtoField.new("Total Volume", "jpx.nseequities.marketbyorder.flex.v1.1.totalvolume", ftypes.UINT64, nil, nil, nil, "Total volume of executed orders in number of shares")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.triggered_side = ProtoField.new("Triggered Side", "jpx.nseequities.marketbyorder.flex.v1.1.triggeredside", ftypes.STRING, nil, nil, nil, "Indicates the side whose order triggered the execution")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.update_number = ProtoField.new("Update Number", "jpx.nseequities.marketbyorder.flex.v1.1.updatenumber", ftypes.UINT32, nil, nil, nil, "Per issue update number assigned from 1 each business day")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.user_id = ProtoField.new("User Id", "jpx.nseequities.marketbyorder.flex.v1.1.userid", ftypes.STRING, nil, nil, nil, "User ID for login authentication")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.utility_flag = ProtoField.new("Utility Flag", "jpx.nseequities.marketbyorder.flex.v1.1.utilityflag", ftypes.UINT8, nil, nil, nil, "Indicates whether another packet follows that was generated by the same transaction")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.volume = ProtoField.new("Volume", "jpx.nseequities.marketbyorder.flex.v1.1.volume", ftypes.UINT64, nil, nil, nil, "Executed volume in number of shares")

-- Jpx NseEquities MarketByOrder Flex 1.1 Framing
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message = ProtoField.new("Message", "jpx.nseequities.marketbyorder.flex.v1.1.message", ftypes.STRING, nil, nil, nil, "Jpx Flex tag wrapper")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message_header = ProtoField.new("Message Header", "jpx.nseequities.marketbyorder.flex.v1.1.messageheader", ftypes.STRING, nil, nil, nil, "Jpx Flex tag header carrying length prefix and message type discriminator")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.packet_header = ProtoField.new("Packet Header", "jpx.nseequities.marketbyorder.flex.v1.1.packetheader", ftypes.STRING, nil, nil, nil, "Jpx Flex 26 byte packet header")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.tcp_packet = ProtoField.new("Tcp Packet", "jpx.nseequities.marketbyorder.flex.v1.1.tcppacket", ftypes.STRING, nil, nil, nil, "Jpx Flex Tcp Packet")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.tcp_packet_header = ProtoField.new("Tcp Packet Header", "jpx.nseequities.marketbyorder.flex.v1.1.tcppacketheader", ftypes.STRING, nil, nil, nil, "Jpx Flex Tcp packet header carrying length prefix and packet type discriminator")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.udp_packet = ProtoField.new("Udp Packet", "jpx.nseequities.marketbyorder.flex.v1.1.udppacket", ftypes.STRING, nil, nil, nil, "Jpx Flex Udp Packet")

-- Jpx NseEquities MarketByOrder 1.1 Application Messages
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.add_order_message = ProtoField.new("Add Order Message", "jpx.nseequities.marketbyorder.flex.v1.1.addordermessage", ftypes.STRING, nil, nil, nil, "Provides information about book registration. Delivered when a new order or modification order is registered.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.communication_control_message = ProtoField.new("Communication Control Message", "jpx.nseequities.marketbyorder.flex.v1.1.communicationcontrolmessage", ftypes.STRING, nil, nil, nil, "Provides information about communication control. Delivered when communication starts and ends, and in between at minute intervals.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.end_of_message_message = ProtoField.new("End Of Message Message", "jpx.nseequities.marketbyorder.flex.v1.1.endofmessagemessage", ftypes.STRING, nil, nil, nil, "Tcp end of message marker terminating a retransmission or snapshot session.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.execution_summary_message = ProtoField.new("Execution Summary Message", "jpx.nseequities.marketbyorder.flex.v1.1.executionsummarymessage", ftypes.STRING, nil, nil, nil, "Provides summary information about execution. Delivered when an execution occurs.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.login_request_retransmission_message = ProtoField.new("Login Request Retransmission Message", "jpx.nseequities.marketbyorder.flex.v1.1.loginrequestretransmissionmessage", ftypes.STRING, nil, nil, nil, "Tcp login request selecting retransmission, sent by the user. One of the two Packet Type codes the document gives the 18 byte Login Request.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.login_request_snapshot_message = ProtoField.new("Login Request Snapshot Message", "jpx.nseequities.marketbyorder.flex.v1.1.loginrequestsnapshotmessage", ftypes.STRING, nil, nil, nil, "Tcp login request selecting snapshot, sent by the user. Same layout as the retransmission request; Number of System Reboots, Sequence Number and Requested Message Count are all set to 0.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.login_result_accepted_message = ProtoField.new("Login Result Accepted Message", "jpx.nseequities.marketbyorder.flex.v1.1.loginresultacceptedmessage", ftypes.STRING, nil, nil, nil, "Tcp login response accepting the request. Result Code carries A.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.login_result_rejected_message = ProtoField.new("Login Result Rejected Message", "jpx.nseequities.marketbyorder.flex.v1.1.loginresultrejectedmessage", ftypes.STRING, nil, nil, nil, "Tcp login response rejecting the request. Same layout as the accepted response; Result Code carries the reason the request failed.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message_response_message = ProtoField.new("Message Response Message", "jpx.nseequities.marketbyorder.flex.v1.1.messageresponsemessage", ftypes.STRING, nil, nil, nil, "Tcp message response carrying tag data including their packet headers in response to a retransmission or snapshot request.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.order_delete_message = ProtoField.new("Order Delete Message", "jpx.nseequities.marketbyorder.flex.v1.1.orderdeletemessage", ftypes.STRING, nil, nil, nil, "Provides information about order deletion from the order book. Delivered when an order is deleted via a cancel order or a modification order or when a registered order expires.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.order_executed_message = ProtoField.new("Order Executed Message", "jpx.nseequities.marketbyorder.flex.v1.1.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Provides information about registered orders in case of Zaraba execution. Delivered when an execution occurs in Zaraba.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.order_executed_with_price_message = ProtoField.new("Order Executed With Price Message", "jpx.nseequities.marketbyorder.flex.v1.1.orderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "Provides information about registered orders in case of Itayose execution. Delivered when an execution occurs by the Itayose method or while an SQ or STQ is displayed.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.reset_message = ProtoField.new("Reset Message", "jpx.nseequities.marketbyorder.flex.v1.1.resetmessage", ftypes.STRING, nil, nil, nil, "A tag requesting the resetting (i.e. cancellation) of all distributed information. When the user receives this tag, the user must clear all valid A tags.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.seconds_timestamp_message = ProtoField.new("Seconds Timestamp Message", "jpx.nseequities.marketbyorder.flex.v1.1.secondstimestampmessage", ftypes.STRING, nil, nil, nil, "Provides information about the time of processing on the Trading Server to the nearest second. Always delivered at the time the information is generated, except for Reset and Communication Control. Only one tag is delivered per process and stored at the top of the first packet.")
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.trading_status_message = ProtoField.new("Trading Status Message", "jpx.nseequities.marketbyorder.flex.v1.1.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "Provides information about the status of trading on a per-issue basis. Delivered when there is a change in the tag.")

-- Jpx NseEquities MarketByOrder Flex 1.1 Generated Fields
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message_index = ProtoField.new("Message Index", "jpx.nseequities.marketbyorder.flex.v1.1.messageindex", ftypes.UINT16)
omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.timestamp = ProtoField.new("Timestamp", "jpx.nseequities.marketbyorder.flex.v1.1.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_jpx_nseequities_marketbyorder_flex_v1_1.experts.undecoded = ProtoExpert.new("jpx.nseequities.marketbyorder.flex.v1.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_jpx_nseequities_marketbyorder_flex_v1_1.experts.trailing_bytes = ProtoExpert.new("jpx.nseequities.marketbyorder.flex.v1.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_jpx_nseequities_marketbyorder_flex_v1_1.experts.packet_length_too_small = ProtoExpert.new("jpx.nseequities.marketbyorder.flex.v1.1.packetlengthtoosmall", "Packet Length too small to reach the end of its Tcp Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Jpx NseEquities MarketByOrder Flex 1.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
jpx_nseequities_marketbyorder_flex_v1_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Jpx NseEquities MarketByOrder Flex 1.1 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true

-- Register Jpx NseEquities MarketByOrder Flex 1.1 Show Options
omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_application_messages then
    show.application_messages = omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_application_messages
  end
  if show.headers ~= omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_headers then
    show.headers = omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_headers
  end
  if show.structs ~= omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_structs then
    show.structs = omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_structs
  end
  if show.indexes ~= omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_indexes then
    show.indexes = omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.show_indexes
  end
  if jpx_nseequities_marketbyorder_flex_v1_1.timestamp_format ~= omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.timestamp_format then
    jpx_nseequities_marketbyorder_flex_v1_1.timestamp_format = omi_jpx_nseequities_marketbyorder_flex_v1_1.prefs.timestamp_format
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
-- Protocol Conversation State
-----------------------------------------------------------------------

-- State, keyed by src/dst tuple
jpx_nseequities_marketbyorder_flex_v1_1.conversation = {}
jpx_nseequities_marketbyorder_flex_v1_1.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
jpx_nseequities_marketbyorder_flex_v1_1.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
jpx_nseequities_marketbyorder_flex_v1_1.conversation.data = function(packet)
  local key = jpx_nseequities_marketbyorder_flex_v1_1.conversation.key(packet)
  local data = jpx_nseequities_marketbyorder_flex_v1_1.conversation.flows[key]
  if data == nil then
    data = { time_seconds = { last = nil, frames = {} } }
    jpx_nseequities_marketbyorder_flex_v1_1.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
jpx_nseequities_marketbyorder_flex_v1_1.conversation.current = nil


-----------------------------------------------------------------------
-- Protocol Functions
-----------------------------------------------------------------------

-- trim trailing spaces
trim_right_spaces = function(str)
  local finish = str:len()

  while finish > 0 and str:byte(finish) == 0x20 do
    finish = finish - 1
  end

  return str:sub(1, finish)
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Jpx NseEquities MarketByOrder Flex 1.1 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Adopted Pricing Method: Indicates the pricing method in place when the execution occurred

jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method = {}

-- Size: Adopted Pricing Method
jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.size = 1

-- Parse: Adopted Pricing Method
jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.parse = TvbRange.uint

-- Display: Adopted Pricing Method
jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.labels = {
  [1] = "Adopted Pricing Method: Itayose Method (1)",
  [2] = "Adopted Pricing Method: Quote Displayed (2)",
}

jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.labels[value] or "Adopted Pricing Method: Unknown("..value..")"
end

-- Dissect: Adopted Pricing Method
jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.adopted_pricing_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Bid: Best bid at the time the execution processing finishes; set to 0 at market close

jpx_nseequities_marketbyorder_flex_v1_1.best_bid = {}

-- Size: Best Bid
jpx_nseequities_marketbyorder_flex_v1_1.best_bid.size = 8

-- Parse: Best Bid
jpx_nseequities_marketbyorder_flex_v1_1.best_bid.parse = TvbRange.uint64

-- Display: Best Bid
jpx_nseequities_marketbyorder_flex_v1_1.best_bid.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Best Bid: No Best Bid"
  end

  return "Best Bid: "..value
end

-- Translate: Best Bid
jpx_nseequities_marketbyorder_flex_v1_1.best_bid.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Best Bid
jpx_nseequities_marketbyorder_flex_v1_1.best_bid.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.best_bid.size
  local range = buffer(offset, length)
  local raw = jpx_nseequities_marketbyorder_flex_v1_1.best_bid.parse(range)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.best_bid.translate(raw)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.best_bid.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.best_bid, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Offer: Best offer at the time the execution processing finishes; set to 0 at market close

jpx_nseequities_marketbyorder_flex_v1_1.best_offer = {}

-- Size: Best Offer
jpx_nseequities_marketbyorder_flex_v1_1.best_offer.size = 8

-- Parse: Best Offer
jpx_nseequities_marketbyorder_flex_v1_1.best_offer.parse = TvbRange.uint64

-- Display: Best Offer
jpx_nseequities_marketbyorder_flex_v1_1.best_offer.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Best Offer: No Best Offer"
  end

  return "Best Offer: "..value
end

-- Translate: Best Offer
jpx_nseequities_marketbyorder_flex_v1_1.best_offer.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Best Offer
jpx_nseequities_marketbyorder_flex_v1_1.best_offer.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.best_offer.size
  local range = buffer(offset, length)
  local raw = jpx_nseequities_marketbyorder_flex_v1_1.best_offer.parse(range)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.best_offer.translate(raw)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.best_offer.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.best_offer, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Center Price: Set to the book center price while the Itayose method is in place or while a
-- quote is displayed

jpx_nseequities_marketbyorder_flex_v1_1.book_center_price = {}

-- Size: Book Center Price
jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.size = 8

-- Parse: Book Center Price
jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.parse = TvbRange.uint64

-- Display: Book Center Price
jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.display = function(value)
  return "Book Center Price: "..value
end

-- Translate: Book Center Price
jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Book Center Price
jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.size
  local range = buffer(offset, length)
  local raw = jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.parse(range)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.translate(raw)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.book_center_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Communication Start End Flag: Indicates the start or end of communication

jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag = {}

-- Size: Communication Start End Flag
jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.size = 1

-- Parse: Communication Start End Flag
jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.parse = TvbRange.uint

-- Display: Communication Start End Flag
jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.labels = {
  [0] = "Communication Start End Flag: Health Check Control (0)",
  [1] = "Communication Start End Flag: Communication Start (1)",
  [2] = "Communication Start End Flag: Communication End (2)",
}

jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.labels[value] or "Communication Start End Flag: Unknown("..value..")"
end

-- Dissect: Communication Start End Flag
jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.communication_start_end_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Data: Variable length payload of FLEX tags including their packet headers

jpx_nseequities_marketbyorder_flex_v1_1.data = {}

-- Display: Data
jpx_nseequities_marketbyorder_flex_v1_1.data.display = function(value)
  return "Data: "..value
end

-- Dissect runtime sized field: Data
jpx_nseequities_marketbyorder_flex_v1_1.data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = jpx_nseequities_marketbyorder_flex_v1_1.data.display(value, packet, parent, size)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.data, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Execution Price

jpx_nseequities_marketbyorder_flex_v1_1.execution_price = {}

-- Size: Execution Price
jpx_nseequities_marketbyorder_flex_v1_1.execution_price.size = 8

-- Parse: Execution Price
jpx_nseequities_marketbyorder_flex_v1_1.execution_price.parse = TvbRange.uint64

-- Display: Execution Price
jpx_nseequities_marketbyorder_flex_v1_1.execution_price.display = function(value)
  return "Execution Price: "..value
end

-- Translate: Execution Price
jpx_nseequities_marketbyorder_flex_v1_1.execution_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Execution Price
jpx_nseequities_marketbyorder_flex_v1_1.execution_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.execution_price.size
  local range = buffer(offset, length)
  local raw = jpx_nseequities_marketbyorder_flex_v1_1.execution_price.parse(range)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.execution_price.translate(raw)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.execution_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.execution_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Code: Securities Identification Code left aligned with trailing spaces

jpx_nseequities_marketbyorder_flex_v1_1.issue_code = {}

-- Size: Issue Code
jpx_nseequities_marketbyorder_flex_v1_1.issue_code.size = 12

-- Display: Issue Code
jpx_nseequities_marketbyorder_flex_v1_1.issue_code.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Issue Code: No Value"
  end

  return "Issue Code: "..value
end

-- Dissect: Issue Code
jpx_nseequities_marketbyorder_flex_v1_1.issue_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.issue_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_nseequities_marketbyorder_flex_v1_1.issue_code.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Issue Code: No Value"
  end

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.issue_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Price: Last price at the time the execution was processed

jpx_nseequities_marketbyorder_flex_v1_1.last_price = {}

-- Size: Last Price
jpx_nseequities_marketbyorder_flex_v1_1.last_price.size = 8

-- Parse: Last Price
jpx_nseequities_marketbyorder_flex_v1_1.last_price.parse = TvbRange.uint64

-- Display: Last Price
jpx_nseequities_marketbyorder_flex_v1_1.last_price.display = function(value)
  return "Last Price: "..value
end

-- Translate: Last Price
jpx_nseequities_marketbyorder_flex_v1_1.last_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Last Price
jpx_nseequities_marketbyorder_flex_v1_1.last_price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.last_price.size
  local range = buffer(offset, length)
  local raw = jpx_nseequities_marketbyorder_flex_v1_1.last_price.parse(range)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.last_price.translate(raw)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.last_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.last_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Status: Indicates market status

jpx_nseequities_marketbyorder_flex_v1_1.market_status = {}

-- Size: Market Status
jpx_nseequities_marketbyorder_flex_v1_1.market_status.size = 1

-- Parse: Market Status
jpx_nseequities_marketbyorder_flex_v1_1.market_status.parse = TvbRange.uint

-- Display: Market Status
jpx_nseequities_marketbyorder_flex_v1_1.market_status.labels = {
  [11] = "Market Status: Morning Session Order Acceptance Time (11)",
  [12] = "Market Status: Morning Session Trading Hours (12)",
  [19] = "Market Status: End Of Morning Session (19)",
  [21] = "Market Status: Afternoon Session Order Acceptance Time (21)",
  [22] = "Market Status: Afternoon Session Trading Hours (22)",
  [23] = "Market Status: Afternoon Session Pre Closing (23)",
  [29] = "Market Status: End Of Afternoon Session (29)",
}

jpx_nseequities_marketbyorder_flex_v1_1.market_status.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.market_status.labels[value] or "Market Status: Unknown("..value..")"
end

-- Dissect: Market Status
jpx_nseequities_marketbyorder_flex_v1_1.market_status.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.market_status.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.market_status.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.market_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Match Id: Identifier assigned per issue on an execution basis, unique and sequential each
-- business day

jpx_nseequities_marketbyorder_flex_v1_1.match_id = {}

-- Size: Match Id
jpx_nseequities_marketbyorder_flex_v1_1.match_id.size = 4

-- Parse: Match Id
jpx_nseequities_marketbyorder_flex_v1_1.match_id.parse = TvbRange.uint

-- Display: Match Id
jpx_nseequities_marketbyorder_flex_v1_1.match_id.display = function(value)
  return "Match Id: "..value
end

-- Dissect: Match Id
jpx_nseequities_marketbyorder_flex_v1_1.match_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.match_id.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.match_id.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.match_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Count: Number of tags in the packet

jpx_nseequities_marketbyorder_flex_v1_1.message_count = {}

-- Size: Message Count
jpx_nseequities_marketbyorder_flex_v1_1.message_count.size = 1

-- Parse: Message Count
jpx_nseequities_marketbyorder_flex_v1_1.message_count.parse = TvbRange.uint

-- Display: Message Count
jpx_nseequities_marketbyorder_flex_v1_1.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
jpx_nseequities_marketbyorder_flex_v1_1.message_count.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.message_count.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.message_count.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: First byte of the tag identifying the message type used as dispatch key

jpx_nseequities_marketbyorder_flex_v1_1.message_type = {}

-- Size: Message Type
jpx_nseequities_marketbyorder_flex_v1_1.message_type.size = 1

-- Parse: Message Type
jpx_nseequities_marketbyorder_flex_v1_1.message_type.parse = TvbRange.string

-- Display: Message Type
jpx_nseequities_marketbyorder_flex_v1_1.message_type.labels = {
  ["T"] = "Message Type: Seconds Timestamp Message (T)",
  ["O"] = "Message Type: Trading Status Message (O)",
  ["K"] = "Message Type: Execution Summary Message (K)",
  ["A"] = "Message Type: Add Order Message (A)",
  ["E"] = "Message Type: Order Executed Message (E)",
  ["C"] = "Message Type: Order Executed With Price Message (C)",
  ["D"] = "Message Type: Order Delete Message (D)",
  ["R"] = "Message Type: Reset Message (R)",
  ["L"] = "Message Type: Communication Control Message (L)",
}

jpx_nseequities_marketbyorder_flex_v1_1.message_type.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
jpx_nseequities_marketbyorder_flex_v1_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.message_type.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.message_type.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Modification Flag: When the A tag is generated by a modification order, indicates whether there
-- is a change of time priority

jpx_nseequities_marketbyorder_flex_v1_1.modification_flag = {}

-- Size: Modification Flag
jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.size = 1

-- Parse: Modification Flag
jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.parse = TvbRange.uint

-- Display: Modification Flag
jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.labels = {
  [0] = "Modification Flag: Cancel Order Or Modification Order That Changes Time Priority (0)",
  [1] = "Modification Flag: Modification Order That Does Not Change Time Priority (1)",
}

jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.labels[value] or "Modification Flag: Unknown("..value..")"
end

-- Dissect: Modification Flag
jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.modification_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Multicast Group Number: Multicast Group Number for the request target

jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number = {}

-- Size: Multicast Group Number
jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.size = 1

-- Parse: Multicast Group Number
jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.parse = TvbRange.uint

-- Display: Multicast Group Number
jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.display = function(value)
  return "Multicast Group Number: "..value
end

-- Dissect: Multicast Group Number
jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.multicast_group_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Next Sequence Number: For retransmission set to 0; for snapshot indicates the next multicast
-- transmission sequence number that should be received after capturing the snapshot

jpx_nseequities_marketbyorder_flex_v1_1.next_sequence_number = {}

-- Size: Next Sequence Number
jpx_nseequities_marketbyorder_flex_v1_1.next_sequence_number.size = 4

-- Parse: Next Sequence Number
jpx_nseequities_marketbyorder_flex_v1_1.next_sequence_number.parse = TvbRange.uint

-- Display: Next Sequence Number
jpx_nseequities_marketbyorder_flex_v1_1.next_sequence_number.display = function(value)
  return "Next Sequence Number: "..value
end

-- Dissect: Next Sequence Number
jpx_nseequities_marketbyorder_flex_v1_1.next_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.next_sequence_number.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.next_sequence_number.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.next_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.next_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of System Reboots: For retransmission set to the number of times the system has been
-- rebooted; for snapshot set to 0

jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots = {}

-- Size: Number Of System Reboots
jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.size = 1

-- Parse: Number Of System Reboots
jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.parse = TvbRange.uint

-- Display: Number Of System Reboots
jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.display = function(value)
  return "Number Of System Reboots: "..value
end

-- Dissect: Number Of System Reboots
jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.number_of_system_reboots, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Condition: Indicates the order condition

jpx_nseequities_marketbyorder_flex_v1_1.order_condition = {}

-- Size: Order Condition
jpx_nseequities_marketbyorder_flex_v1_1.order_condition.size = 1

-- Parse: Order Condition
jpx_nseequities_marketbyorder_flex_v1_1.order_condition.parse = TvbRange.uint

-- Display: Order Condition
jpx_nseequities_marketbyorder_flex_v1_1.order_condition.labels = {
  [0] = "Order Condition: Non Conditional (0)",
  [2] = "Order Condition: On Open (2)",
  [4] = "Order Condition: On Close (4)",
  [6] = "Order Condition: Funari (6)",
}

jpx_nseequities_marketbyorder_flex_v1_1.order_condition.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.order_condition.labels[value] or "Order Condition: Unknown("..value..")"
end

-- Dissect: Order Condition
jpx_nseequities_marketbyorder_flex_v1_1.order_condition.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.order_condition.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.order_condition.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.order_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.order_condition, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Identifier assigned per issue on an order basis, unique and sequential each business
-- day

jpx_nseequities_marketbyorder_flex_v1_1.order_id = {}

-- Size: Order Id
jpx_nseequities_marketbyorder_flex_v1_1.order_id.size = 4

-- Parse: Order Id
jpx_nseequities_marketbyorder_flex_v1_1.order_id.parse = TvbRange.uint

-- Display: Order Id
jpx_nseequities_marketbyorder_flex_v1_1.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
jpx_nseequities_marketbyorder_flex_v1_1.order_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.order_id.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.order_id.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of remaining bytes after this field

jpx_nseequities_marketbyorder_flex_v1_1.packet_length = {}

-- Size: Packet Length
jpx_nseequities_marketbyorder_flex_v1_1.packet_length.size = 2

-- Parse: Packet Length
jpx_nseequities_marketbyorder_flex_v1_1.packet_length.parse = TvbRange.uint

-- Display: Packet Length
jpx_nseequities_marketbyorder_flex_v1_1.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
jpx_nseequities_marketbyorder_flex_v1_1.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.packet_length.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.packet_length.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Number: Packet number within a multi packet split set always 0 in arrowhead4 0

jpx_nseequities_marketbyorder_flex_v1_1.packet_number = {}

-- Size: Packet Number
jpx_nseequities_marketbyorder_flex_v1_1.packet_number.size = 1

-- Parse: Packet Number
jpx_nseequities_marketbyorder_flex_v1_1.packet_number.parse = TvbRange.uint

-- Display: Packet Number
jpx_nseequities_marketbyorder_flex_v1_1.packet_number.display = function(value)
  return "Packet Number: "..value
end

-- Dissect: Packet Number
jpx_nseequities_marketbyorder_flex_v1_1.packet_number.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.packet_number.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.packet_number.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.packet_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.packet_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Type: First byte of the Tcp packet identifying the packet type used as dispatch key

jpx_nseequities_marketbyorder_flex_v1_1.packet_type = {}

-- Size: Packet Type
jpx_nseequities_marketbyorder_flex_v1_1.packet_type.size = 1

-- Parse: Packet Type
jpx_nseequities_marketbyorder_flex_v1_1.packet_type.parse = TvbRange.string

-- Display: Packet Type
jpx_nseequities_marketbyorder_flex_v1_1.packet_type.labels = {
  ["R"] = "Packet Type: Login Request Retransmission Message (R)",
  ["L"] = "Packet Type: Login Request Snapshot Message (L)",
  ["A"] = "Packet Type: Login Result Accepted Message (A)",
  ["J"] = "Packet Type: Login Result Rejected Message (J)",
  ["S"] = "Packet Type: Message Response Message (S)",
  ["G"] = "Packet Type: End Of Message Message (G)",
}

jpx_nseequities_marketbyorder_flex_v1_1.packet_type.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
jpx_nseequities_marketbyorder_flex_v1_1.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.packet_type.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.packet_type.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price registered on the order book; for market orders set to the maximum 64-bit value

jpx_nseequities_marketbyorder_flex_v1_1.price = {}

-- Size: Price
jpx_nseequities_marketbyorder_flex_v1_1.price.size = 8

-- Parse: Price
jpx_nseequities_marketbyorder_flex_v1_1.price.parse = TvbRange.uint64

-- Display: Price
jpx_nseequities_marketbyorder_flex_v1_1.price.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return "Price: Market Order"
  end

  return "Price: "..value
end

-- Translate: Price
jpx_nseequities_marketbyorder_flex_v1_1.price.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0xFFFFFFFF, 0xFFFFFFFF) then
    return 0/0
  end

  return raw:tonumber()/10000
end

-- Dissect: Price
jpx_nseequities_marketbyorder_flex_v1_1.price.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.price.size
  local range = buffer(offset, length)
  local raw = jpx_nseequities_marketbyorder_flex_v1_1.price.parse(range)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.price.translate(raw)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.price.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pricing Method: Indicates method of pricing or status of quote display after the tag is delivered

jpx_nseequities_marketbyorder_flex_v1_1.pricing_method = {}

-- Size: Pricing Method
jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.size = 1

-- Parse: Pricing Method
jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.parse = TvbRange.uint

-- Display: Pricing Method
jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.labels = {
  [1] = "Pricing Method: Itayose Method (1)",
  [2] = "Pricing Method: Zaraba Method (2)",
  [3] = "Pricing Method: Sell Special Quote Displayed (3)",
  [4] = "Pricing Method: Buy Special Quote Displayed (4)",
  [5] = "Pricing Method: Sell Sequential Trade Quote Displayed (5)",
  [6] = "Pricing Method: Buy Sequential Trade Quote Displayed (6)",
  [0] = "Pricing Method: Other Than The Above (0)",
}

jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.labels[value] or "Pricing Method: Unknown("..value..")"
end

-- Dissect: Pricing Method
jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.pricing_method, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Order quantity registered on the order book in number of shares

jpx_nseequities_marketbyorder_flex_v1_1.quantity = {}

-- Size: Quantity
jpx_nseequities_marketbyorder_flex_v1_1.quantity.size = 6

-- Parse: Quantity
jpx_nseequities_marketbyorder_flex_v1_1.quantity.parse = TvbRange.uint64

-- Display: Quantity
jpx_nseequities_marketbyorder_flex_v1_1.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
jpx_nseequities_marketbyorder_flex_v1_1.quantity.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.quantity.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.quantity.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Message Count: For retransmission set to the number of messages from the first sequence
-- number; for snapshot set to 0

jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count = {}

-- Size: Requested Message Count
jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.size = 3

-- Parse: Requested Message Count
jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.parse = TvbRange.bytes

-- Display: Requested Message Count
jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.display = function(value)
  return "Requested Message Count: "..value
end

-- Dissect: Requested Message Count
jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.parse(range):tohex(false, " ")
  local display = jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.requested_message_count, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reset Start End Flag: When TSE needs to reset all distributed data, this indicates the start or
-- end of the process

jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag = {}

-- Size: Reset Start End Flag
jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.size = 1

-- Parse: Reset Start End Flag
jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.parse = TvbRange.uint

-- Display: Reset Start End Flag
jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.labels = {
  [1] = "Reset Start End Flag: Start Of Reset Dissemination (1)",
  [2] = "Reset Start End Flag: End Of Reset Dissemination (2)",
}

jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.labels[value] or "Reset Start End Flag: Unknown("..value..")"
end

-- Dissect: Reset Start End Flag
jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.reset_start_end_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Result Code: Set to the result code of the login request

jpx_nseequities_marketbyorder_flex_v1_1.result_code = {}

-- Size: Result Code
jpx_nseequities_marketbyorder_flex_v1_1.result_code.size = 1

-- Parse: Result Code
jpx_nseequities_marketbyorder_flex_v1_1.result_code.parse = TvbRange.string

-- Display: Result Code
jpx_nseequities_marketbyorder_flex_v1_1.result_code.labels = {
  ["A"] = "Result Code: Accepted (A)",
  ["O"] = "Result Code: Out Of Service (O)",
  ["U"] = "Result Code: Incorrect User Id (U)",
  ["S"] = "Result Code: Incorrect Sequence Number (S)",
  ["T"] = "Result Code: Incorrect Packet Type (T)",
  ["M"] = "Result Code: Incorrect Mcg Number (M)",
  ["Z"] = "Result Code: Other Error (Z)",
}

jpx_nseequities_marketbyorder_flex_v1_1.result_code.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.result_code.labels[value] or "Result Code: Unknown("..value..")"
end

-- Dissect: Result Code
jpx_nseequities_marketbyorder_flex_v1_1.result_code.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.result_code.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.result_code.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.result_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.result_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: For retransmission set to the first sequence number for the request; for
-- snapshot set to 0

jpx_nseequities_marketbyorder_flex_v1_1.sequence_number = {}

-- Size: Sequence Number
jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.size = 4

-- Parse: Sequence Number
jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.parse = TvbRange.uint

-- Display: Sequence Number
jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Short Selling Status: Indicates application of the Short Selling Regulation

jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status = {}

-- Size: Short Selling Status
jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.size = 1

-- Parse: Short Selling Status
jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.parse = TvbRange.uint

-- Display: Short Selling Status
jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.labels = {
  [0] = "Short Selling Status: Short Selling Regulation Is Not Applied (0)",
  [1] = "Short Selling Status: Short Selling Regulation Is Applied (1)",
}

jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.labels[value] or "Short Selling Status: Unknown("..value..")"
end

-- Dissect: Short Selling Status
jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.short_selling_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Indicates buy or sell

jpx_nseequities_marketbyorder_flex_v1_1.side = {}

-- Size: Side
jpx_nseequities_marketbyorder_flex_v1_1.side.size = 1

-- Parse: Side
jpx_nseequities_marketbyorder_flex_v1_1.side.parse = TvbRange.string

-- Display: Side
jpx_nseequities_marketbyorder_flex_v1_1.side.labels = {
  ["S"] = "Side: Sell Order (S)",
  ["B"] = "Side: Buy Order (B)",
}

jpx_nseequities_marketbyorder_flex_v1_1.side.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
jpx_nseequities_marketbyorder_flex_v1_1.side.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.side.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.side.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status Flag: Indicates trading status

jpx_nseequities_marketbyorder_flex_v1_1.status_flag = {}

-- Size: Status Flag
jpx_nseequities_marketbyorder_flex_v1_1.status_flag.size = 2

-- Display: Status Flag
jpx_nseequities_marketbyorder_flex_v1_1.status_flag.display = function(value)
  if value == "A0" then
    return "Status Flag: Trading Halted Accepting Orders (A0)"
  end
  if value == "A1" then
    return "Status Flag: Trading Halt Lifted (A1)"
  end
  if value == "B0" then
    return "Status Flag: Itayose (B0)"
  end
  if value == "B1" then
    return "Status Flag: Itayose Ended (B1)"
  end
  if value == "C0" then
    return "Status Flag: Trading Suspended (C0)"
  end
  if value == "C1" then
    return "Status Flag: Trading Suspension Lifted (C1)"
  end
  if value == "D0" then
    return "Status Flag: Trading Halted Not Accepting Orders (D0)"
  end
  if value == "" then
    return "Status Flag: Other Than The Above (<whitespace>)"
  end

  return "Status Flag: Unknown("..value..")"
end

-- Dissect: Status Flag
jpx_nseequities_marketbyorder_flex_v1_1.status_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.status_flag.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_nseequities_marketbyorder_flex_v1_1.status_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.status_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tag Length: Length in bytes of the Tag Data including the Message Type byte

jpx_nseequities_marketbyorder_flex_v1_1.tag_length = {}

-- Size: Tag Length
jpx_nseequities_marketbyorder_flex_v1_1.tag_length.size = 1

-- Parse: Tag Length
jpx_nseequities_marketbyorder_flex_v1_1.tag_length.parse = TvbRange.uint

-- Display: Tag Length
jpx_nseequities_marketbyorder_flex_v1_1.tag_length.display = function(value)
  return "Tag Length: "..value
end

-- Dissect: Tag Length
jpx_nseequities_marketbyorder_flex_v1_1.tag_length.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.tag_length.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.tag_length.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.tag_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.tag_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Test Mode Flag: Indicates production or test

jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag = {}

-- Size: Test Mode Flag
jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.size = 1

-- Parse: Test Mode Flag
jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.parse = TvbRange.uint

-- Display: Test Mode Flag
jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.labels = {
  [1] = "Test Mode Flag: Production (1)",
  [2] = "Test Mode Flag: Test (2)",
}

jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.display = function(value)
  return jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.labels[value] or "Test Mode Flag: Unknown("..value..")"
end

-- Dissect: Test Mode Flag
jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.test_mode_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Microseconds: Time to the nearest microsecond

jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds = {}

-- Size: Time Microseconds
jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.size = 4

-- Parse: Time Microseconds
jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.parse = TvbRange.uint

-- Display: Time Microseconds
jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.display = function(value)
  return "Time Microseconds: "..value
end

-- Dissect: Time Microseconds
jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.time_microseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Seconds: Set to UNIX time (seconds since 1970-01-01 00:00:00 UTC)

jpx_nseequities_marketbyorder_flex_v1_1.time_seconds = {}

-- Size: Time Seconds
jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.size = 4

-- Parse: Time Seconds
jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.parse = TvbRange.uint

-- Store: Time Seconds
jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.current = nil

-- Generated: Time Seconds
jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.time_seconds
  if jpx_nseequities_marketbyorder_flex_v1_1.timestamp_format == 3 then field = omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.time_seconds_utc end
  local time_seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(time_seconds)
end

-- Dissect: Time Seconds
jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.time_seconds
  if jpx_nseequities_marketbyorder_flex_v1_1.timestamp_format == 3 then field = omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.time_seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Invalidation: Total volume of invalidated orders in number of shares

jpx_nseequities_marketbyorder_flex_v1_1.total_invalidation = {}

-- Size: Total Invalidation
jpx_nseequities_marketbyorder_flex_v1_1.total_invalidation.size = 6

-- Parse: Total Invalidation
jpx_nseequities_marketbyorder_flex_v1_1.total_invalidation.parse = TvbRange.uint64

-- Display: Total Invalidation
jpx_nseequities_marketbyorder_flex_v1_1.total_invalidation.display = function(value)
  return "Total Invalidation: "..value
end

-- Dissect: Total Invalidation
jpx_nseequities_marketbyorder_flex_v1_1.total_invalidation.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.total_invalidation.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.total_invalidation.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.total_invalidation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.total_invalidation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Number Of Packets: Total packet count within a multi packet split set always 0 in
-- arrowhead4 0

jpx_nseequities_marketbyorder_flex_v1_1.total_number_of_packets = {}

-- Size: Total Number Of Packets
jpx_nseequities_marketbyorder_flex_v1_1.total_number_of_packets.size = 1

-- Parse: Total Number Of Packets
jpx_nseequities_marketbyorder_flex_v1_1.total_number_of_packets.parse = TvbRange.uint

-- Display: Total Number Of Packets
jpx_nseequities_marketbyorder_flex_v1_1.total_number_of_packets.display = function(value)
  return "Total Number Of Packets: "..value
end

-- Dissect: Total Number Of Packets
jpx_nseequities_marketbyorder_flex_v1_1.total_number_of_packets.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.total_number_of_packets.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.total_number_of_packets.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.total_number_of_packets.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.total_number_of_packets, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Volume: Total volume of executed orders in number of shares

jpx_nseequities_marketbyorder_flex_v1_1.total_volume = {}

-- Size: Total Volume
jpx_nseequities_marketbyorder_flex_v1_1.total_volume.size = 6

-- Parse: Total Volume
jpx_nseequities_marketbyorder_flex_v1_1.total_volume.parse = TvbRange.uint64

-- Display: Total Volume
jpx_nseequities_marketbyorder_flex_v1_1.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
jpx_nseequities_marketbyorder_flex_v1_1.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.total_volume.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.total_volume.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.total_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Triggered Side: Indicates the side whose order triggered the execution

jpx_nseequities_marketbyorder_flex_v1_1.triggered_side = {}

-- Size: Triggered Side
jpx_nseequities_marketbyorder_flex_v1_1.triggered_side.size = 1

-- Parse: Triggered Side
jpx_nseequities_marketbyorder_flex_v1_1.triggered_side.parse = TvbRange.string

-- Display: Triggered Side
jpx_nseequities_marketbyorder_flex_v1_1.triggered_side.display = function(value)
  if value == "S" then
    return "Triggered Side: Sell Order (S)"
  end
  if value == "B" then
    return "Triggered Side: Buy Order (B)"
  end
  if value == " " then
    return "Triggered Side: Itayose Execution (<whitespace>)"
  end

  return "Triggered Side: Unknown("..value..")"
end

-- Dissect: Triggered Side
jpx_nseequities_marketbyorder_flex_v1_1.triggered_side.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.triggered_side.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.triggered_side.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.triggered_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.triggered_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Number: Per issue update number assigned from 1 each business day

jpx_nseequities_marketbyorder_flex_v1_1.update_number = {}

-- Size: Update Number
jpx_nseequities_marketbyorder_flex_v1_1.update_number.size = 4

-- Parse: Update Number
jpx_nseequities_marketbyorder_flex_v1_1.update_number.parse = TvbRange.uint

-- Display: Update Number
jpx_nseequities_marketbyorder_flex_v1_1.update_number.display = function(value)
  return "Update Number: "..value
end

-- Dissect: Update Number
jpx_nseequities_marketbyorder_flex_v1_1.update_number.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.update_number.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.update_number.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.update_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.update_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Id: User ID for login authentication

jpx_nseequities_marketbyorder_flex_v1_1.user_id = {}

-- Size: User Id
jpx_nseequities_marketbyorder_flex_v1_1.user_id.size = 6

-- Display: User Id
jpx_nseequities_marketbyorder_flex_v1_1.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
jpx_nseequities_marketbyorder_flex_v1_1.user_id.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.user_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = jpx_nseequities_marketbyorder_flex_v1_1.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.user_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Utility Flag: Indicates whether another packet follows that was generated by the same transaction

jpx_nseequities_marketbyorder_flex_v1_1.utility_flag = {}

-- Size: Utility Flag
jpx_nseequities_marketbyorder_flex_v1_1.utility_flag.size = 1

-- Parse: Utility Flag
jpx_nseequities_marketbyorder_flex_v1_1.utility_flag.parse = TvbRange.uint

-- Display: Utility Flag
jpx_nseequities_marketbyorder_flex_v1_1.utility_flag.display = function(value)
  return "Utility Flag: "..value
end

-- Dissect: Utility Flag
jpx_nseequities_marketbyorder_flex_v1_1.utility_flag.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.utility_flag.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.utility_flag.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.utility_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.utility_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume: Executed volume in number of shares

jpx_nseequities_marketbyorder_flex_v1_1.volume = {}

-- Size: Volume
jpx_nseequities_marketbyorder_flex_v1_1.volume.size = 6

-- Parse: Volume
jpx_nseequities_marketbyorder_flex_v1_1.volume.parse = TvbRange.uint64

-- Display: Volume
jpx_nseequities_marketbyorder_flex_v1_1.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
jpx_nseequities_marketbyorder_flex_v1_1.volume.dissect = function(buffer, offset, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.volume.size
  local range = buffer(offset, length)
  local value = jpx_nseequities_marketbyorder_flex_v1_1.volume.parse(range)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp

jpx_nseequities_marketbyorder_flex_v1_1.timestamp = {}

-- Translate: Timestamp
jpx_nseequities_marketbyorder_flex_v1_1.timestamp.translate = function(time_microseconds, stored_time_seconds)
  return UInt64.new(stored_time_seconds) * 1000000 + time_microseconds
end

-- Display: Timestamp
jpx_nseequities_marketbyorder_flex_v1_1.timestamp.display = function(time_microseconds, stored_time_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time_seconds + math.floor(time_microseconds / 1000000000)
  local fraction = time_microseconds % 1000000000

  local format = jpx_nseequities_marketbyorder_flex_v1_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
jpx_nseequities_marketbyorder_flex_v1_1.timestamp.composite = function(buffer, offset, stored_time_seconds, packet, parent)
  local length = jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.size
  local range = buffer(offset, length)
  local time_microseconds = range:uint()
  local value = jpx_nseequities_marketbyorder_flex_v1_1.timestamp.translate(time_microseconds, stored_time_seconds)
  local display = jpx_nseequities_marketbyorder_flex_v1_1.timestamp.display(time_microseconds, stored_time_seconds, packet)
  parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.timestamp, range, value, display)

  jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.generated(stored_time_seconds, range, packet, parent)

  display = jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.display(time_microseconds)
  tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.time_microseconds, range, time_microseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
jpx_nseequities_marketbyorder_flex_v1_1.timestamp.dissect = function(buffer, offset, packet, parent)
  if jpx_nseequities_marketbyorder_flex_v1_1.timestamp_format ~= 0 then
    local stored_time_seconds = jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.current

    if stored_time_seconds ~= nil then
      return jpx_nseequities_marketbyorder_flex_v1_1.timestamp.composite(buffer, offset, stored_time_seconds, packet, parent)
    end
  end

  return jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Jpx NseEquities MarketByOrder Flex 1.1
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- End Of Message Message: Tcp end of message marker terminating a retransmission or snapshot
-- session.

jpx_nseequities_marketbyorder_flex_v1_1.end_of_message_message = {}

-- Size: End Of Message Message
jpx_nseequities_marketbyorder_flex_v1_1.end_of_message_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.next_sequence_number.size

-- Display: End Of Message Message
jpx_nseequities_marketbyorder_flex_v1_1.end_of_message_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Message Message
jpx_nseequities_marketbyorder_flex_v1_1.end_of_message_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Multicast Group Number: Bn
  index, multicast_group_number = jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.dissect(buffer, index, packet, parent)

  -- Number Of System Reboots: Bn
  index, number_of_system_reboots = jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.dissect(buffer, index, packet, parent)

  -- Next Sequence Number: Bn
  index, next_sequence_number = jpx_nseequities_marketbyorder_flex_v1_1.next_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Message Message
jpx_nseequities_marketbyorder_flex_v1_1.end_of_message_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.end_of_message_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.end_of_message_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.end_of_message_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.end_of_message_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Response Message: Tcp message response carrying tag data including their packet headers
-- in response to a retransmission or snapshot request.

jpx_nseequities_marketbyorder_flex_v1_1.message_response_message = {}

-- Calculate size of: Message Response Message
jpx_nseequities_marketbyorder_flex_v1_1.message_response_message.size = function(buffer, offset)
  local index = 0

  -- Remaining size of: Data
  index = index + (buffer:len() - (offset + index))

  return index
end

-- Display: Message Response Message
jpx_nseequities_marketbyorder_flex_v1_1.message_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Response Message
jpx_nseequities_marketbyorder_flex_v1_1.message_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Runtime Size Of: Data
  local size_of_data = buffer:len() - index

  -- Data: Char
  index, data = jpx_nseequities_marketbyorder_flex_v1_1.data.dissect(buffer, index, packet, parent, size_of_data)

  return index
end

-- Dissect: Message Response Message
jpx_nseequities_marketbyorder_flex_v1_1.message_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message_response_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.message_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.message_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.message_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Result Rejected Message: Tcp login response rejecting the request. Same layout as the
-- accepted response; Result Code carries the reason the request failed.

jpx_nseequities_marketbyorder_flex_v1_1.login_result_rejected_message = {}

-- Size: Login Result Rejected Message
jpx_nseequities_marketbyorder_flex_v1_1.login_result_rejected_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.result_code.size

-- Display: Login Result Rejected Message
jpx_nseequities_marketbyorder_flex_v1_1.login_result_rejected_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Result Rejected Message
jpx_nseequities_marketbyorder_flex_v1_1.login_result_rejected_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Multicast Group Number: Bn
  index, multicast_group_number = jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.dissect(buffer, index, packet, parent)

  -- Result Code: Char
  index, result_code = jpx_nseequities_marketbyorder_flex_v1_1.result_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Result Rejected Message
jpx_nseequities_marketbyorder_flex_v1_1.login_result_rejected_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.login_result_rejected_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.login_result_rejected_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.login_result_rejected_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.login_result_rejected_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Result Accepted Message: Tcp login response accepting the request. Result Code carries A.

jpx_nseequities_marketbyorder_flex_v1_1.login_result_accepted_message = {}

-- Size: Login Result Accepted Message
jpx_nseequities_marketbyorder_flex_v1_1.login_result_accepted_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.result_code.size

-- Display: Login Result Accepted Message
jpx_nseequities_marketbyorder_flex_v1_1.login_result_accepted_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Result Accepted Message
jpx_nseequities_marketbyorder_flex_v1_1.login_result_accepted_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Multicast Group Number: Bn
  index, multicast_group_number = jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.dissect(buffer, index, packet, parent)

  -- Result Code: Char
  index, result_code = jpx_nseequities_marketbyorder_flex_v1_1.result_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Result Accepted Message
jpx_nseequities_marketbyorder_flex_v1_1.login_result_accepted_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.login_result_accepted_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.login_result_accepted_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.login_result_accepted_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.login_result_accepted_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request Snapshot Message: Tcp login request selecting snapshot, sent by the user. Same
-- layout as the retransmission request; Number of System Reboots, Sequence Number and Requested
-- Message Count are all set to 0.

jpx_nseequities_marketbyorder_flex_v1_1.login_request_snapshot_message = {}

-- Size: Login Request Snapshot Message
jpx_nseequities_marketbyorder_flex_v1_1.login_request_snapshot_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.user_id.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.size

-- Display: Login Request Snapshot Message
jpx_nseequities_marketbyorder_flex_v1_1.login_request_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Snapshot Message
jpx_nseequities_marketbyorder_flex_v1_1.login_request_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: Char
  index, user_id = jpx_nseequities_marketbyorder_flex_v1_1.user_id.dissect(buffer, index, packet, parent)

  -- Multicast Group Number: Bn
  index, multicast_group_number = jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.dissect(buffer, index, packet, parent)

  -- Number Of System Reboots: Bn
  index, number_of_system_reboots = jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.dissect(buffer, index, packet, parent)

  -- Sequence Number: Bn
  index, sequence_number = jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Requested Message Count: Bn
  index, requested_message_count = jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Snapshot Message
jpx_nseequities_marketbyorder_flex_v1_1.login_request_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.login_request_snapshot_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.login_request_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.login_request_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.login_request_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request Retransmission Message: Tcp login request selecting retransmission, sent by the
-- user. One of the two Packet Type codes the document gives the 18 byte Login Request.

jpx_nseequities_marketbyorder_flex_v1_1.login_request_retransmission_message = {}

-- Size: Login Request Retransmission Message
jpx_nseequities_marketbyorder_flex_v1_1.login_request_retransmission_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.user_id.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.size

-- Display: Login Request Retransmission Message
jpx_nseequities_marketbyorder_flex_v1_1.login_request_retransmission_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Retransmission Message
jpx_nseequities_marketbyorder_flex_v1_1.login_request_retransmission_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: Char
  index, user_id = jpx_nseequities_marketbyorder_flex_v1_1.user_id.dissect(buffer, index, packet, parent)

  -- Multicast Group Number: Bn
  index, multicast_group_number = jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.dissect(buffer, index, packet, parent)

  -- Number Of System Reboots: Bn
  index, number_of_system_reboots = jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.dissect(buffer, index, packet, parent)

  -- Sequence Number: Bn
  index, sequence_number = jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Requested Message Count: Bn
  index, requested_message_count = jpx_nseequities_marketbyorder_flex_v1_1.requested_message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Retransmission Message
jpx_nseequities_marketbyorder_flex_v1_1.login_request_retransmission_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.login_request_retransmission_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.login_request_retransmission_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.login_request_retransmission_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.login_request_retransmission_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Tcp Payload: Branch

jpx_nseequities_marketbyorder_flex_v1_1.tcp_payload = {}

-- Dispatch: Tcp Payload
jpx_nseequities_marketbyorder_flex_v1_1.tcp_payload.dispatch = {
  ["R"] = jpx_nseequities_marketbyorder_flex_v1_1.login_request_retransmission_message.dissect,
  ["L"] = jpx_nseequities_marketbyorder_flex_v1_1.login_request_snapshot_message.dissect,
  ["A"] = jpx_nseequities_marketbyorder_flex_v1_1.login_result_accepted_message.dissect,
  ["J"] = jpx_nseequities_marketbyorder_flex_v1_1.login_result_rejected_message.dissect,
  ["S"] = jpx_nseequities_marketbyorder_flex_v1_1.message_response_message.dissect,
  ["G"] = jpx_nseequities_marketbyorder_flex_v1_1.end_of_message_message.dissect,
}

-- Dissect: Tcp Payload
jpx_nseequities_marketbyorder_flex_v1_1.tcp_payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = jpx_nseequities_marketbyorder_flex_v1_1.tcp_payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Tcp Packet Header: Jpx Flex Tcp packet header carrying length prefix and packet type
-- discriminator

jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header = {}

-- Size: Tcp Packet Header
jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header.size =
  jpx_nseequities_marketbyorder_flex_v1_1.packet_length.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.packet_type.size

-- Display: Tcp Packet Header
jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tcp Packet Header
jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = jpx_nseequities_marketbyorder_flex_v1_1.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Type: 1 Byte Ascii String Enum with 6 values
  index, packet_type = jpx_nseequities_marketbyorder_flex_v1_1.packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tcp Packet Header
jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.tcp_packet_header, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Tcp Packet: Jpx Flex Tcp Packet

jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet = {}

-- Verify required size of Tcp packet
jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet.requiredsize = function(buffer)
  return buffer:len() >= jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header.size
end

-- Dissect Tcp Packet
jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Tcp Packet Header: Struct of 2 fields
  index, tcp_packet_header = jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 1, 1):string()

  -- Tcp Payload: Runtime Type with 6 branches
  index = jpx_nseequities_marketbyorder_flex_v1_1.tcp_payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-----------------------------------------------------------------------
-- Communication Control Message: Provides information about communication control. Delivered when
-- communication starts and ends, and in between at minute intervals.

jpx_nseequities_marketbyorder_flex_v1_1.communication_control_message = {}

-- Size: Communication Control Message
jpx_nseequities_marketbyorder_flex_v1_1.communication_control_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.size

-- Display: Communication Control Message
jpx_nseequities_marketbyorder_flex_v1_1.communication_control_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Communication Control Message
jpx_nseequities_marketbyorder_flex_v1_1.communication_control_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Test Mode Flag: Bn
  index, test_mode_flag = jpx_nseequities_marketbyorder_flex_v1_1.test_mode_flag.dissect(buffer, index, packet, parent)

  -- Communication Start End Flag: Bn
  index, communication_start_end_flag = jpx_nseequities_marketbyorder_flex_v1_1.communication_start_end_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Communication Control Message
jpx_nseequities_marketbyorder_flex_v1_1.communication_control_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.communication_control_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.communication_control_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.communication_control_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.communication_control_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reset Message: A tag requesting the resetting (i.e. cancellation) of all distributed information.
-- When the user receives this tag, the user must clear all valid A tags.

jpx_nseequities_marketbyorder_flex_v1_1.reset_message = {}

-- Size: Reset Message
jpx_nseequities_marketbyorder_flex_v1_1.reset_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.size

-- Display: Reset Message
jpx_nseequities_marketbyorder_flex_v1_1.reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset Message
jpx_nseequities_marketbyorder_flex_v1_1.reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reset Start End Flag: Bn
  index, reset_start_end_flag = jpx_nseequities_marketbyorder_flex_v1_1.reset_start_end_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reset Message
jpx_nseequities_marketbyorder_flex_v1_1.reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.reset_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.reset_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Delete Message: Provides information about order deletion from the order book. Delivered
-- when an order is deleted via a cancel order or a modification order or when a registered order
-- expires.

jpx_nseequities_marketbyorder_flex_v1_1.order_delete_message = {}

-- Size: Order Delete Message
jpx_nseequities_marketbyorder_flex_v1_1.order_delete_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.order_id.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.side.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.size

-- Display: Order Delete Message
jpx_nseequities_marketbyorder_flex_v1_1.order_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Delete Message
jpx_nseequities_marketbyorder_flex_v1_1.order_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Microseconds: Bn
  index, time_microseconds = jpx_nseequities_marketbyorder_flex_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Bn
  index, order_id = jpx_nseequities_marketbyorder_flex_v1_1.order_id.dissect(buffer, index, packet, parent)

  -- Side: Char
  index, side = jpx_nseequities_marketbyorder_flex_v1_1.side.dissect(buffer, index, packet, parent)

  -- Modification Flag: Bn
  index, modification_flag = jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Delete Message
jpx_nseequities_marketbyorder_flex_v1_1.order_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.order_delete_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.order_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.order_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.order_delete_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Executed With Price Message: Provides information about registered orders in case of
-- Itayose execution. Delivered when an execution occurs by the Itayose method or while an SQ or STQ
-- is displayed.

jpx_nseequities_marketbyorder_flex_v1_1.order_executed_with_price_message = {}

-- Size: Order Executed With Price Message
jpx_nseequities_marketbyorder_flex_v1_1.order_executed_with_price_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.order_id.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.side.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.volume.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.match_id.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.execution_price.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.size

-- Display: Order Executed With Price Message
jpx_nseequities_marketbyorder_flex_v1_1.order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed With Price Message
jpx_nseequities_marketbyorder_flex_v1_1.order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Microseconds: Bn
  index, time_microseconds = jpx_nseequities_marketbyorder_flex_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Bn
  index, order_id = jpx_nseequities_marketbyorder_flex_v1_1.order_id.dissect(buffer, index, packet, parent)

  -- Side: Char
  index, side = jpx_nseequities_marketbyorder_flex_v1_1.side.dissect(buffer, index, packet, parent)

  -- Volume: Bn
  index, volume = jpx_nseequities_marketbyorder_flex_v1_1.volume.dissect(buffer, index, packet, parent)

  -- Match Id: Bn
  index, match_id = jpx_nseequities_marketbyorder_flex_v1_1.match_id.dissect(buffer, index, packet, parent)

  -- Execution Price: Bn (Price)
  index, execution_price = jpx_nseequities_marketbyorder_flex_v1_1.execution_price.dissect(buffer, index, packet, parent)

  -- Adopted Pricing Method: Bn
  index, adopted_pricing_method = jpx_nseequities_marketbyorder_flex_v1_1.adopted_pricing_method.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed With Price Message
jpx_nseequities_marketbyorder_flex_v1_1.order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.order_executed_with_price_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Executed Message: Provides information about registered orders in case of Zaraba execution.
-- Delivered when an execution occurs in Zaraba.

jpx_nseequities_marketbyorder_flex_v1_1.order_executed_message = {}

-- Size: Order Executed Message
jpx_nseequities_marketbyorder_flex_v1_1.order_executed_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.order_id.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.side.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.volume.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.match_id.size

-- Display: Order Executed Message
jpx_nseequities_marketbyorder_flex_v1_1.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
jpx_nseequities_marketbyorder_flex_v1_1.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Microseconds: Bn
  index, time_microseconds = jpx_nseequities_marketbyorder_flex_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Bn
  index, order_id = jpx_nseequities_marketbyorder_flex_v1_1.order_id.dissect(buffer, index, packet, parent)

  -- Side: Char
  index, side = jpx_nseequities_marketbyorder_flex_v1_1.side.dissect(buffer, index, packet, parent)

  -- Volume: Bn
  index, volume = jpx_nseequities_marketbyorder_flex_v1_1.volume.dissect(buffer, index, packet, parent)

  -- Match Id: Bn
  index, match_id = jpx_nseequities_marketbyorder_flex_v1_1.match_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
jpx_nseequities_marketbyorder_flex_v1_1.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.order_executed_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Add Order Message: Provides information about book registration. Delivered when a new order or
-- modification order is registered.

jpx_nseequities_marketbyorder_flex_v1_1.add_order_message = {}

-- Size: Add Order Message
jpx_nseequities_marketbyorder_flex_v1_1.add_order_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.order_id.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.side.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.quantity.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.price.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.order_condition.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.size

-- Display: Add Order Message
jpx_nseequities_marketbyorder_flex_v1_1.add_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message
jpx_nseequities_marketbyorder_flex_v1_1.add_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Microseconds: Bn
  index, time_microseconds = jpx_nseequities_marketbyorder_flex_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Bn
  index, order_id = jpx_nseequities_marketbyorder_flex_v1_1.order_id.dissect(buffer, index, packet, parent)

  -- Side: Char
  index, side = jpx_nseequities_marketbyorder_flex_v1_1.side.dissect(buffer, index, packet, parent)

  -- Quantity: Bn
  index, quantity = jpx_nseequities_marketbyorder_flex_v1_1.quantity.dissect(buffer, index, packet, parent)

  -- Price: Bn (Price)
  index, price = jpx_nseequities_marketbyorder_flex_v1_1.price.dissect(buffer, index, packet, parent)

  -- Order Condition: Bn
  index, order_condition = jpx_nseequities_marketbyorder_flex_v1_1.order_condition.dissect(buffer, index, packet, parent)

  -- Modification Flag: Bn
  index, modification_flag = jpx_nseequities_marketbyorder_flex_v1_1.modification_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message
jpx_nseequities_marketbyorder_flex_v1_1.add_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.add_order_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.add_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.add_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.add_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Execution Summary Message: Provides summary information about execution. Delivered when an
-- execution occurs.

jpx_nseequities_marketbyorder_flex_v1_1.execution_summary_message = {}

-- Size: Execution Summary Message
jpx_nseequities_marketbyorder_flex_v1_1.execution_summary_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.triggered_side.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.total_volume.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.total_invalidation.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.last_price.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.match_id.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.best_offer.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.best_bid.size

-- Display: Execution Summary Message
jpx_nseequities_marketbyorder_flex_v1_1.execution_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Summary Message
jpx_nseequities_marketbyorder_flex_v1_1.execution_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Microseconds: Bn
  index, time_microseconds = jpx_nseequities_marketbyorder_flex_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Triggered Side: Char
  index, triggered_side = jpx_nseequities_marketbyorder_flex_v1_1.triggered_side.dissect(buffer, index, packet, parent)

  -- Total Volume: Bn
  index, total_volume = jpx_nseequities_marketbyorder_flex_v1_1.total_volume.dissect(buffer, index, packet, parent)

  -- Total Invalidation: Bn
  index, total_invalidation = jpx_nseequities_marketbyorder_flex_v1_1.total_invalidation.dissect(buffer, index, packet, parent)

  -- Last Price: Bn (Price)
  index, last_price = jpx_nseequities_marketbyorder_flex_v1_1.last_price.dissect(buffer, index, packet, parent)

  -- Match Id: Bn
  index, match_id = jpx_nseequities_marketbyorder_flex_v1_1.match_id.dissect(buffer, index, packet, parent)

  -- Best Offer: Bn (Price)
  index, best_offer = jpx_nseequities_marketbyorder_flex_v1_1.best_offer.dissect(buffer, index, packet, parent)

  -- Best Bid: Bn (Price)
  index, best_bid = jpx_nseequities_marketbyorder_flex_v1_1.best_bid.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Summary Message
jpx_nseequities_marketbyorder_flex_v1_1.execution_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.execution_summary_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.execution_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.execution_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.execution_summary_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Trading Status Message: Provides information about the status of trading on a per-issue basis.
-- Delivered when there is a change in the tag.

jpx_nseequities_marketbyorder_flex_v1_1.trading_status_message = {}

-- Size: Trading Status Message
jpx_nseequities_marketbyorder_flex_v1_1.trading_status_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.time_microseconds.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.market_status.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.status_flag.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.size

-- Display: Trading Status Message
jpx_nseequities_marketbyorder_flex_v1_1.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
jpx_nseequities_marketbyorder_flex_v1_1.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Microseconds: Bn
  index, time_microseconds = jpx_nseequities_marketbyorder_flex_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Market Status: Bn
  index, market_status = jpx_nseequities_marketbyorder_flex_v1_1.market_status.dissect(buffer, index, packet, parent)

  -- Status Flag: Char
  index, status_flag = jpx_nseequities_marketbyorder_flex_v1_1.status_flag.dissect(buffer, index, packet, parent)

  -- Short Selling Status: Bn
  index, short_selling_status = jpx_nseequities_marketbyorder_flex_v1_1.short_selling_status.dissect(buffer, index, packet, parent)

  -- Pricing Method: Bn
  index, pricing_method = jpx_nseequities_marketbyorder_flex_v1_1.pricing_method.dissect(buffer, index, packet, parent)

  -- Book Center Price: Bn (Price)
  index, book_center_price = jpx_nseequities_marketbyorder_flex_v1_1.book_center_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
jpx_nseequities_marketbyorder_flex_v1_1.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.trading_status_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Seconds Timestamp Message: Provides information about the time of processing on the Trading
-- Server to the nearest second. Always delivered at the time the information is generated, except
-- for Reset and Communication Control. Only one tag is delivered per process and stored at the top
-- of the first packet.

jpx_nseequities_marketbyorder_flex_v1_1.seconds_timestamp_message = {}

-- Size: Seconds Timestamp Message
jpx_nseequities_marketbyorder_flex_v1_1.seconds_timestamp_message.size =
  jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.size

-- Display: Seconds Timestamp Message
jpx_nseequities_marketbyorder_flex_v1_1.seconds_timestamp_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Timestamp Message
jpx_nseequities_marketbyorder_flex_v1_1.seconds_timestamp_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Seconds: Bn
  index, time_seconds = jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.dissect(buffer, index, packet, parent)

  -- Store Time Seconds Value
  jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.current = time_seconds

  if not packet.visited then
    jpx_nseequities_marketbyorder_flex_v1_1.conversation.current.time_seconds.last = time_seconds
  end

  return index
end

-- Dissect: Seconds Timestamp Message
jpx_nseequities_marketbyorder_flex_v1_1.seconds_timestamp_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.seconds_timestamp_message, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.seconds_timestamp_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.seconds_timestamp_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.seconds_timestamp_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

jpx_nseequities_marketbyorder_flex_v1_1.payload = {}

-- Dispatch: Payload
jpx_nseequities_marketbyorder_flex_v1_1.payload.dispatch = {
  ["T"] = jpx_nseequities_marketbyorder_flex_v1_1.seconds_timestamp_message.dissect,
  ["O"] = jpx_nseequities_marketbyorder_flex_v1_1.trading_status_message.dissect,
  ["K"] = jpx_nseequities_marketbyorder_flex_v1_1.execution_summary_message.dissect,
  ["A"] = jpx_nseequities_marketbyorder_flex_v1_1.add_order_message.dissect,
  ["E"] = jpx_nseequities_marketbyorder_flex_v1_1.order_executed_message.dissect,
  ["C"] = jpx_nseequities_marketbyorder_flex_v1_1.order_executed_with_price_message.dissect,
  ["D"] = jpx_nseequities_marketbyorder_flex_v1_1.order_delete_message.dissect,
  ["R"] = jpx_nseequities_marketbyorder_flex_v1_1.reset_message.dissect,
  ["L"] = jpx_nseequities_marketbyorder_flex_v1_1.communication_control_message.dissect,
}

-- Dissect: Payload
jpx_nseequities_marketbyorder_flex_v1_1.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = jpx_nseequities_marketbyorder_flex_v1_1.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Jpx Flex tag header carrying length prefix and message type discriminator

jpx_nseequities_marketbyorder_flex_v1_1.message_header = {}

-- Size: Message Header
jpx_nseequities_marketbyorder_flex_v1_1.message_header.size =
  jpx_nseequities_marketbyorder_flex_v1_1.tag_length.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.message_type.size

-- Display: Message Header
jpx_nseequities_marketbyorder_flex_v1_1.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
jpx_nseequities_marketbyorder_flex_v1_1.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tag Length: 1 Byte Unsigned Fixed Width Integer
  index, tag_length = jpx_nseequities_marketbyorder_flex_v1_1.tag_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 9 values
  index, message_type = jpx_nseequities_marketbyorder_flex_v1_1.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
jpx_nseequities_marketbyorder_flex_v1_1.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message_header, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message: Jpx Flex tag wrapper

jpx_nseequities_marketbyorder_flex_v1_1.message = {}

-- Display: Message
jpx_nseequities_marketbyorder_flex_v1_1.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
jpx_nseequities_marketbyorder_flex_v1_1.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = jpx_nseequities_marketbyorder_flex_v1_1.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 9 branches
  index = jpx_nseequities_marketbyorder_flex_v1_1.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
jpx_nseequities_marketbyorder_flex_v1_1.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(jpx_nseequities_marketbyorder_flex_v1_1.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jpx_nseequities_marketbyorder_flex_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(jpx_nseequities_marketbyorder_flex_v1_1.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_jpx_nseequities_marketbyorder_flex_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Packet Header: Jpx Flex 26 byte packet header

jpx_nseequities_marketbyorder_flex_v1_1.packet_header = {}

-- Size: Packet Header
jpx_nseequities_marketbyorder_flex_v1_1.packet_header.size =
  jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.issue_code.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.update_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.packet_number.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.total_number_of_packets.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.utility_flag.size + 
  jpx_nseequities_marketbyorder_flex_v1_1.message_count.size

-- Display: Packet Header
jpx_nseequities_marketbyorder_flex_v1_1.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
jpx_nseequities_marketbyorder_flex_v1_1.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Multicast Group Number: Bn
  index, multicast_group_number = jpx_nseequities_marketbyorder_flex_v1_1.multicast_group_number.dissect(buffer, index, packet, parent)

  -- Number Of System Reboots: Bn
  index, number_of_system_reboots = jpx_nseequities_marketbyorder_flex_v1_1.number_of_system_reboots.dissect(buffer, index, packet, parent)

  -- Sequence Number: Bn
  index, sequence_number = jpx_nseequities_marketbyorder_flex_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Issue Code: 12 Byte Ascii String Nullable
  index, issue_code = jpx_nseequities_marketbyorder_flex_v1_1.issue_code.dissect(buffer, index, packet, parent)

  -- Update Number: 4 Byte Unsigned Fixed Width Integer
  index, update_number = jpx_nseequities_marketbyorder_flex_v1_1.update_number.dissect(buffer, index, packet, parent)

  -- Packet Number: 1 Byte Unsigned Fixed Width Integer
  index, packet_number = jpx_nseequities_marketbyorder_flex_v1_1.packet_number.dissect(buffer, index, packet, parent)

  -- Total Number Of Packets: 1 Byte Unsigned Fixed Width Integer
  index, total_number_of_packets = jpx_nseequities_marketbyorder_flex_v1_1.total_number_of_packets.dissect(buffer, index, packet, parent)

  -- Utility Flag: 1 Byte Unsigned Fixed Width Integer
  index, utility_flag = jpx_nseequities_marketbyorder_flex_v1_1.utility_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = jpx_nseequities_marketbyorder_flex_v1_1.message_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
jpx_nseequities_marketbyorder_flex_v1_1.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1.fields.packet_header, buffer(offset, 0))
    local index = jpx_nseequities_marketbyorder_flex_v1_1.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = jpx_nseequities_marketbyorder_flex_v1_1.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return jpx_nseequities_marketbyorder_flex_v1_1.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Udp Packet: Jpx Flex Udp Packet

jpx_nseequities_marketbyorder_flex_v1_1.udp_packet = {}

-- Verify required size of Udp packet
jpx_nseequities_marketbyorder_flex_v1_1.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= jpx_nseequities_marketbyorder_flex_v1_1.packet_header.size
end

-- Dissect Udp Packet
jpx_nseequities_marketbyorder_flex_v1_1.udp_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = jpx_nseequities_marketbyorder_flex_v1_1.conversation.data(packet)
  if not packet.visited then
    data.time_seconds.frames[packet.number] = data.time_seconds.last
  end
  jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.current = data.time_seconds.frames[packet.number]
  jpx_nseequities_marketbyorder_flex_v1_1.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 9 fields
  index, packet_header = jpx_nseequities_marketbyorder_flex_v1_1.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 1, 1):uint()

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Tag Length
    local tag_length = buffer(index, 1):uint()

    -- Runtime Size Of: Message
    local size_of_message = tag_length + 1

    -- Message: Struct of 2 fields
    index, message = jpx_nseequities_marketbyorder_flex_v1_1.message.dissect(buffer, index, packet, parent, size_of_message, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_jpx_nseequities_marketbyorder_flex_v1_1.init()
  jpx_nseequities_marketbyorder_flex_v1_1.time_seconds.current = nil
  jpx_nseequities_marketbyorder_flex_v1_1.conversation.current = nil
  jpx_nseequities_marketbyorder_flex_v1_1.conversation.flows = {}
end

-- Dissector for Jpx NseEquities MarketByOrder Flex 1.1
function omi_jpx_nseequities_marketbyorder_flex_v1_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_jpx_nseequities_marketbyorder_flex_v1_1.name

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1, buffer(), omi_jpx_nseequities_marketbyorder_flex_v1_1.description, "("..buffer:len().." Bytes)")
    return jpx_nseequities_marketbyorder_flex_v1_1.udp_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 2 then
    local length = buffer:len()
    local index = 0

    -- Dissect each message the segment carries
    while index < length do
      local remaining = length - index

      -- The message length lives in the header: wait for the header before reading it
      if remaining < jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet_header.size then
        packet.desegment_offset = index
        packet.desegment_len = DESEGMENT_ONE_MORE_SEGMENT
        return length
      end

      local size = buffer(index, 2):uint() + 2
      -- Stop where the size cannot hold what it is read from: no message after it can be found
      if size < 3 then
        parent:add_proto_expert_info(omi_jpx_nseequities_marketbyorder_flex_v1_1.experts.packet_length_too_small, "Tcp Packet of "..size.." bytes ends inside its Tcp Packet Header")
        return length
      end

      -- A message split across segments: ask TCP for exactly the bytes still missing
      if remaining < size then
        packet.desegment_offset = index
        packet.desegment_len = size - remaining
        return length
      end

      local protocol = tree.add(parent, omi_jpx_nseequities_marketbyorder_flex_v1_1, buffer(index, size), omi_jpx_nseequities_marketbyorder_flex_v1_1.description, "("..size.." Bytes)")
      jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet.dissect(buffer(index, size):tvb(), packet, protocol)
      tree.set_len(protocol, size)
      index = index + size
    end

    return index
  end
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Jpx NseEquities MarketByOrder Flex 1.1 (Udp)
local function omi_jpx_nseequities_marketbyorder_flex_v1_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jpx_nseequities_marketbyorder_flex_v1_1.udp_packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jpx_nseequities_marketbyorder_flex_v1_1
  omi_jpx_nseequities_marketbyorder_flex_v1_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Jpx NseEquities MarketByOrder Flex 1.1 (Tcp)
local function omi_jpx_nseequities_marketbyorder_flex_v1_1_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not jpx_nseequities_marketbyorder_flex_v1_1.tcp_packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_jpx_nseequities_marketbyorder_flex_v1_1
  omi_jpx_nseequities_marketbyorder_flex_v1_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristics for Jpx NseEquities MarketByOrder Flex 1.1
omi_jpx_nseequities_marketbyorder_flex_v1_1:register_heuristic("udp", omi_jpx_nseequities_marketbyorder_flex_v1_1_udp_heuristic)
omi_jpx_nseequities_marketbyorder_flex_v1_1:register_heuristic("tcp", omi_jpx_nseequities_marketbyorder_flex_v1_1_tcp_heuristic)

-- Register Jpx NseEquities MarketByOrder Flex 1.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_jpx_nseequities_marketbyorder_flex_v1_1)

-- Register Jpx NseEquities MarketByOrder Flex 1.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_jpx_nseequities_marketbyorder_flex_v1_1)
