-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Iex IexOptions MarketData Sbe 1.04 Protocol
local omi_iex_iexoptions_marketdata_sbe_v1_04 = Proto("Omi.Iex.IexOptions.MarketData.Sbe.v1.04", "Iex IexOptions MarketData Sbe 1.04")

-- Protocol table
local iex_iexoptions_marketdata_sbe_v1_04 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Iex IexOptions MarketData Sbe 1.04 Fields
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.as_of_sequence_number = ProtoField.new("As Of Sequence Number", "iex.iexoptions.marketdata.sbe.v1.04.asofsequencenumber", ftypes.UINT64, nil, nil, nil, "asOfSequenceNumber")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.ask_customer_size = ProtoField.new("Ask Customer Size", "iex.iexoptions.marketdata.sbe.v1.04.askcustomersize", ftypes.UINT32, nil, nil, nil, "askCustomerSize")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.ask_price = ProtoField.new("Ask Price", "iex.iexoptions.marketdata.sbe.v1.04.askprice", ftypes.DOUBLE, nil, nil, nil, "askPrice")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.ask_size = ProtoField.new("Ask Size", "iex.iexoptions.marketdata.sbe.v1.04.asksize", ftypes.UINT32, nil, nil, nil, "askSize")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.auction_summary_type = ProtoField.new("Auction Summary Type", "iex.iexoptions.marketdata.sbe.v1.04.auctionsummarytype", ftypes.INT8, nil, nil, nil, "auctionSummaryType")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.begin_sequence = ProtoField.new("Begin Sequence", "iex.iexoptions.marketdata.sbe.v1.04.beginsequence", ftypes.UINT64, nil, nil, nil, "beginSequence")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.bid_customer_size = ProtoField.new("Bid Customer Size", "iex.iexoptions.marketdata.sbe.v1.04.bidcustomersize", ftypes.UINT32, nil, nil, nil, "bidCustomerSize")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.bid_price = ProtoField.new("Bid Price", "iex.iexoptions.marketdata.sbe.v1.04.bidprice", ftypes.DOUBLE, nil, nil, nil, "bidPrice")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.bid_size = ProtoField.new("Bid Size", "iex.iexoptions.marketdata.sbe.v1.04.bidsize", ftypes.UINT32, nil, nil, nil, "bidSize")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.block_length = ProtoField.new("Block Length", "iex.iexoptions.marketdata.sbe.v1.04.blocklength", ftypes.UINT16, nil, nil, nil, "Length of the message root before repeating groups or variable-length fields")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.block_length_short = ProtoField.new("Block Length Short", "iex.iexoptions.marketdata.sbe.v1.04.blocklengthshort", ftypes.UINT8, nil, nil, nil, "blockLength")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.capacity = ProtoField.new("Capacity", "iex.iexoptions.marketdata.sbe.v1.04.capacity", ftypes.INT8)
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.channel_id = ProtoField.new("Channel Id", "iex.iexoptions.marketdata.sbe.v1.04.channelid", ftypes.UINT32, nil, nil, nil, "channelId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.close_indicator = ProtoField.new("Close Indicator", "iex.iexoptions.marketdata.sbe.v1.04.closeindicator", ftypes.INT8, nil, nil, nil, "closeIndicator")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.closing_only_series = ProtoField.new("Closing Only Series", "iex.iexoptions.marketdata.sbe.v1.04.closingonlyseries", ftypes.UINT8, nil, nil, nil, "closingOnlySeries")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.contracts = ProtoField.new("Contracts", "iex.iexoptions.marketdata.sbe.v1.04.contracts", ftypes.UINT32)
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.current_packet_number = ProtoField.new("Current Packet Number", "iex.iexoptions.marketdata.sbe.v1.04.currentpacketnumber", ftypes.UINT32, nil, nil, nil, "currentPacketNumber")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.customer_indicator = ProtoField.new("Customer Indicator", "iex.iexoptions.marketdata.sbe.v1.04.customerindicator", ftypes.INT8, nil, nil, nil, "customerIndicator")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.end_sequence = ProtoField.new("End Sequence", "iex.iexoptions.marketdata.sbe.v1.04.endsequence", ftypes.UINT64, nil, nil, nil, "endSequence")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.event_end_offset = ProtoField.new("Event End Offset", "iex.iexoptions.marketdata.sbe.v1.04.eventendoffset", ftypes.UINT32, nil, nil, nil, "eventEndOffset")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.event_id = ProtoField.new("Event Id", "iex.iexoptions.marketdata.sbe.v1.04.eventid", ftypes.UINT32, nil, nil, nil, "eventId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.exchange_code = ProtoField.new("Exchange Code", "iex.iexoptions.marketdata.sbe.v1.04.exchangecode", ftypes.STRING, nil, nil, nil, "exchangeCode")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.executed_contracts = ProtoField.new("Executed Contracts", "iex.iexoptions.marketdata.sbe.v1.04.executedcontracts", ftypes.UINT32, nil, nil, nil, "executedContracts")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.feed = ProtoField.new("Feed", "iex.iexoptions.marketdata.sbe.v1.04.feed", ftypes.INT8)
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.instrument_id = ProtoField.new("Instrument Id", "iex.iexoptions.marketdata.sbe.v1.04.instrumentid", ftypes.UINT32, nil, nil, nil, "instrumentId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.liquidity_event_type = ProtoField.new("Liquidity Event Type", "iex.iexoptions.marketdata.sbe.v1.04.liquidityeventtype", ftypes.INT8, nil, nil, nil, "liquidityEventType")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.logon_id = ProtoField.new("Logon Id", "iex.iexoptions.marketdata.sbe.v1.04.logonid", ftypes.STRING, nil, nil, nil, "logonId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.maturity_date = ProtoField.new("Maturity Date", "iex.iexoptions.marketdata.sbe.v1.04.maturitydate", ftypes.STRING, nil, nil, nil, "maturityDate")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.message = ProtoField.new("Message", "iex.iexoptions.marketdata.sbe.v1.04.message", ftypes.STRING, nil, nil, nil, "message data struct")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.message_data = ProtoField.new("Message Data", "iex.iexoptions.marketdata.sbe.v1.04.messagedata", ftypes.BYTES)
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.message_length = ProtoField.new("Message Length", "iex.iexoptions.marketdata.sbe.v1.04.messagelength", ftypes.UINT16)
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.message_list_group_encoding = ProtoField.new("Message List Group Encoding", "iex.iexoptions.marketdata.sbe.v1.04.messagelistgroupencoding", ftypes.STRING, nil, nil, nil, "messageListGroupEncoding")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.mod_flag = ProtoField.new("Mod Flag", "iex.iexoptions.marketdata.sbe.v1.04.modflag", ftypes.INT8, nil, nil, nil, "modFlag")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.mpv_group = ProtoField.new("Mpv Group", "iex.iexoptions.marketdata.sbe.v1.04.mpvgroup", ftypes.INT8, nil, nil, nil, "mpvGroup")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.num_in_group = ProtoField.new("Num In Group", "iex.iexoptions.marketdata.sbe.v1.04.numingroup", ftypes.UINT8, nil, nil, nil, "numInGroup")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.option_type = ProtoField.new("Option Type", "iex.iexoptions.marketdata.sbe.v1.04.optiontype", ftypes.INT8, nil, nil, nil, "optionType")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.order_id = ProtoField.new("Order Id", "iex.iexoptions.marketdata.sbe.v1.04.orderid", ftypes.UINT64, nil, nil, nil, "orderId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.original_trade_id = ProtoField.new("Original Trade Id", "iex.iexoptions.marketdata.sbe.v1.04.originaltradeid", ftypes.UINT64, nil, nil, nil, "originalTradeId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.orp_enablement = ProtoField.new("Orp Enablement", "iex.iexoptions.marketdata.sbe.v1.04.orpenablement", ftypes.INT8, nil, nil, nil, "orpEnablement")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.osi_symbol = ProtoField.new("Osi Symbol", "iex.iexoptions.marketdata.sbe.v1.04.osisymbol", ftypes.STRING, nil, nil, nil, "osiSymbol")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.packet_length = ProtoField.new("Packet Length", "iex.iexoptions.marketdata.sbe.v1.04.packetlength", ftypes.UINT16, nil, nil, nil, "Total packet length in bytes including this field")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.participant_id = ProtoField.new("Participant Id", "iex.iexoptions.marketdata.sbe.v1.04.participantid", ftypes.STRING, nil, nil, nil, "participantId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.price = ProtoField.new("Price", "iex.iexoptions.marketdata.sbe.v1.04.price", ftypes.DOUBLE)
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.quote_relief_multiplier = ProtoField.new("Quote Relief Multiplier", "iex.iexoptions.marketdata.sbe.v1.04.quotereliefmultiplier", ftypes.UINT8, nil, nil, nil, "quoteReliefMultiplier")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.remaining_contracts = ProtoField.new("Remaining Contracts", "iex.iexoptions.marketdata.sbe.v1.04.remainingcontracts", ftypes.UINT32, nil, nil, nil, "remainingContracts")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.request_id = ProtoField.new("Request Id", "iex.iexoptions.marketdata.sbe.v1.04.requestid", ftypes.UINT32, nil, nil, nil, "requestId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sbe_message = ProtoField.new("Sbe Message", "iex.iexoptions.marketdata.sbe.v1.04.sbemessage", ftypes.STRING, nil, nil, nil, "Iex Options length-framed Sbe Message")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.schema_id = ProtoField.new("Schema Id", "iex.iexoptions.marketdata.sbe.v1.04.schemaid", ftypes.UINT16, nil, nil, nil, "Identifier of the schema publishing the message (10000 market data, 20000 session, 20001 order entry business)")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequence_number = ProtoField.new("Sequence Number", "iex.iexoptions.marketdata.sbe.v1.04.sequencenumber", ftypes.UINT64, nil, nil, nil, "sequenceNumber")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequence_time_utc = ProtoField.new("Sequence Time", "iex.iexoptions.marketdata.sbe.v1.04.sequencetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "sequenceTime")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequence_time = ProtoField.new("Sequence Time", "iex.iexoptions.marketdata.sbe.v1.04.sequencetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "sequenceTime")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequenced_packet_message_messages_group = ProtoField.new("Sequenced Packet Message Messages Group", "iex.iexoptions.marketdata.sbe.v1.04.sequencedpacketmessagemessagesgroup", ftypes.STRING, nil, nil, nil, "messages")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequenced_packet_message_messages_groups = ProtoField.new("Sequenced Packet Message Messages Groups", "iex.iexoptions.marketdata.sbe.v1.04.sequencedpacketmessagemessagesgroups", ftypes.STRING, nil, nil, nil, "messages Block")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.side = ProtoField.new("Side", "iex.iexoptions.marketdata.sbe.v1.04.side", ftypes.INT8)
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.snapshot_id = ProtoField.new("Snapshot Id", "iex.iexoptions.marketdata.sbe.v1.04.snapshotid", ftypes.UINT32, nil, nil, nil, "snapshotId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.status_retransmission_status_type = ProtoField.new("Status Retransmission Status Type", "iex.iexoptions.marketdata.sbe.v1.04.statusretransmissionstatustype", ftypes.UINT8, nil, nil, nil, "status")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.status_status_type = ProtoField.new("Status Status Type", "iex.iexoptions.marketdata.sbe.v1.04.statusstatustype", ftypes.INT8, nil, nil, nil, "status")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.strike_price = ProtoField.new("Strike Price", "iex.iexoptions.marketdata.sbe.v1.04.strikeprice", ftypes.DOUBLE, nil, nil, nil, "strikePrice")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.template_id = ProtoField.new("Template Id", "iex.iexoptions.marketdata.sbe.v1.04.templateid", ftypes.UINT16, nil, nil, nil, "Template ID used to encode the message")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.time_utc = ProtoField.new("Time", "iex.iexoptions.marketdata.sbe.v1.04.time.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.time = ProtoField.new("Time", "iex.iexoptions.marketdata.sbe.v1.04.time", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.total_packet_count = ProtoField.new("Total Packet Count", "iex.iexoptions.marketdata.sbe.v1.04.totalpacketcount", ftypes.UINT32, nil, nil, nil, "totalPacketCount")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trade_condition = ProtoField.new("Trade Condition", "iex.iexoptions.marketdata.sbe.v1.04.tradecondition", ftypes.STRING, nil, nil, nil, "tradeCondition")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trade_id = ProtoField.new("Trade Id", "iex.iexoptions.marketdata.sbe.v1.04.tradeid", ftypes.UINT64, nil, nil, nil, "tradeId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trading_ring = ProtoField.new("Trading Ring", "iex.iexoptions.marketdata.sbe.v1.04.tradingring", ftypes.INT8, nil, nil, nil, "tradingRing")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trading_status = ProtoField.new("Trading Status", "iex.iexoptions.marketdata.sbe.v1.04.tradingstatus", ftypes.INT8, nil, nil, nil, "tradingStatus")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.underlying_id = ProtoField.new("Underlying Id", "iex.iexoptions.marketdata.sbe.v1.04.underlyingid", ftypes.UINT32, nil, nil, nil, "underlyingId")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "iex.iexoptions.marketdata.sbe.v1.04.underlyingsymbol", ftypes.STRING, nil, nil, nil, "underlyingSymbol")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.version = ProtoField.new("Version", "iex.iexoptions.marketdata.sbe.v1.04.version", ftypes.UINT16, nil, nil, nil, "Schema version")

-- Iex IexOptions MarketData Sbe 1.04 Framing
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.message_header = ProtoField.new("Message Header", "iex.iexoptions.marketdata.sbe.v1.04.messageheader", ftypes.STRING, nil, nil, nil, "Iex Options Sbe message header — message identifiers and length of message root")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.packet = ProtoField.new("Packet", "iex.iexoptions.marketdata.sbe.v1.04.packet", ftypes.STRING, nil, nil, nil, "Iex Options Market Data Udp Packet")

-- Iex IexOptions MarketData 1.04 Application Messages
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.add_order_customer_message = ProtoField.new("Add Order Customer Message", "iex.iexoptions.marketdata.sbe.v1.04.addordercustomermessage", ftypes.STRING, nil, nil, nil, "AddOrderCustomerMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.add_order_non_customer_message = ProtoField.new("Add Order Non Customer Message", "iex.iexoptions.marketdata.sbe.v1.04.addordernoncustomermessage", ftypes.STRING, nil, nil, nil, "AddOrderNonCustomerMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.deep_trade_break_message = ProtoField.new("Deep Trade Break Message", "iex.iexoptions.marketdata.sbe.v1.04.deeptradebreakmessage", ftypes.STRING, nil, nil, nil, "DEEPTradeBreakMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.delete_order_message = ProtoField.new("Delete Order Message", "iex.iexoptions.marketdata.sbe.v1.04.deleteordermessage", ftypes.STRING, nil, nil, nil, "DeleteOrderMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "iex.iexoptions.marketdata.sbe.v1.04.heartbeatmessage", ftypes.STRING, nil, nil, nil, "HeartbeatMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.instrument_clear_message = ProtoField.new("Instrument Clear Message", "iex.iexoptions.marketdata.sbe.v1.04.instrumentclearmessage", ftypes.STRING, nil, nil, nil, "InstrumentClearMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.liquidity_event_cancel_message = ProtoField.new("Liquidity Event Cancel Message", "iex.iexoptions.marketdata.sbe.v1.04.liquidityeventcancelmessage", ftypes.STRING, nil, nil, nil, "LiquidityEventCancelMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.liquidity_event_execution_message = ProtoField.new("Liquidity Event Execution Message", "iex.iexoptions.marketdata.sbe.v1.04.liquidityeventexecutionmessage", ftypes.STRING, nil, nil, nil, "LiquidityEventExecutionMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.liquidity_event_notification_message = ProtoField.new("Liquidity Event Notification Message", "iex.iexoptions.marketdata.sbe.v1.04.liquidityeventnotificationmessage", ftypes.STRING, nil, nil, nil, "LiquidityEventNotificationMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.modify_order_message = ProtoField.new("Modify Order Message", "iex.iexoptions.marketdata.sbe.v1.04.modifyordermessage", ftypes.STRING, nil, nil, nil, "ModifyOrderMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.options_auction_summary_message = ProtoField.new("Options Auction Summary Message", "iex.iexoptions.marketdata.sbe.v1.04.optionsauctionsummarymessage", ftypes.STRING, nil, nil, nil, "OptionsAuctionSummaryMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.options_auction_width_update_message = ProtoField.new("Options Auction Width Update Message", "iex.iexoptions.marketdata.sbe.v1.04.optionsauctionwidthupdatemessage", ftypes.STRING, nil, nil, nil, "OptionsAuctionWidthUpdateMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.order_execution_message = ProtoField.new("Order Execution Message", "iex.iexoptions.marketdata.sbe.v1.04.orderexecutionmessage", ftypes.STRING, nil, nil, nil, "OrderExecutionMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.quote_update_customer_interest_message = ProtoField.new("Quote Update Customer Interest Message", "iex.iexoptions.marketdata.sbe.v1.04.quoteupdatecustomerinterestmessage", ftypes.STRING, nil, nil, nil, "QuoteUpdateCustomerInterestMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.quote_update_no_customer_interest_message = ProtoField.new("Quote Update No Customer Interest Message", "iex.iexoptions.marketdata.sbe.v1.04.quoteupdatenocustomerinterestmessage", ftypes.STRING, nil, nil, nil, "QuoteUpdateNoCustomerInterestMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.retransmission_request_message = ProtoField.new("Retransmission Request Message", "iex.iexoptions.marketdata.sbe.v1.04.retransmissionrequestmessage", ftypes.STRING, nil, nil, nil, "RetransmissionRequestMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.retransmission_response_message = ProtoField.new("Retransmission Response Message", "iex.iexoptions.marketdata.sbe.v1.04.retransmissionresponsemessage", ftypes.STRING, nil, nil, nil, "RetransmissionResponseMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequence_number_reset_message = ProtoField.new("Sequence Number Reset Message", "iex.iexoptions.marketdata.sbe.v1.04.sequencenumberresetmessage", ftypes.STRING, nil, nil, nil, "SequenceNumberResetMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequenced_packet_message = ProtoField.new("Sequenced Packet Message", "iex.iexoptions.marketdata.sbe.v1.04.sequencedpacketmessage", ftypes.STRING, nil, nil, nil, "SequencedPacketMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.session_shutdown_message = ProtoField.new("Session Shutdown Message", "iex.iexoptions.marketdata.sbe.v1.04.sessionshutdownmessage", ftypes.STRING, nil, nil, nil, "SessionShutdownMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.snapshot_header_message = ProtoField.new("Snapshot Header Message", "iex.iexoptions.marketdata.sbe.v1.04.snapshotheadermessage", ftypes.STRING, nil, nil, nil, "SnapshotHeaderMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.symbol_mapping_message = ProtoField.new("Symbol Mapping Message", "iex.iexoptions.marketdata.sbe.v1.04.symbolmappingmessage", ftypes.STRING, nil, nil, nil, "SymbolMappingMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.tops_trade_break_message = ProtoField.new("Tops Trade Break Message", "iex.iexoptions.marketdata.sbe.v1.04.topstradebreakmessage", ftypes.STRING, nil, nil, nil, "TOPSTradeBreakMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trade_correction_message = ProtoField.new("Trade Correction Message", "iex.iexoptions.marketdata.sbe.v1.04.tradecorrectionmessage", ftypes.STRING, nil, nil, nil, "TradeCorrectionMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trade_message = ProtoField.new("Trade Message", "iex.iexoptions.marketdata.sbe.v1.04.trademessage", ftypes.STRING, nil, nil, nil, "TradeMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trading_status_message = ProtoField.new("Trading Status Message", "iex.iexoptions.marketdata.sbe.v1.04.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "TradingStatusMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.underlying_ref_data_message = ProtoField.new("Underlying Ref Data Message", "iex.iexoptions.marketdata.sbe.v1.04.underlyingrefdatamessage", ftypes.STRING, nil, nil, nil, "UnderlyingRefDataMessage")

-- Iex IexOptions MarketData 1.04 Session Messages
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.client_heartbeat_message = ProtoField.new("Client Heartbeat Message", "iex.iexoptions.marketdata.sbe.v1.04.clientheartbeatmessage", ftypes.BYTES, nil, nil, nil, "ClientHeartbeatMessage")
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.server_heartbeat_message = ProtoField.new("Server Heartbeat Message", "iex.iexoptions.marketdata.sbe.v1.04.serverheartbeatmessage", ftypes.BYTES, nil, nil, nil, "ServerHeartbeatMessage")

-- Iex IexOptions MarketData Sbe 1.04 Generated Fields
omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequenced_packet_message_messages_group_index = ProtoField.new("Sequenced Packet Message Messages Group Index", "iex.iexoptions.marketdata.sbe.v1.04.sequencedpacketmessagemessagesgroupindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_iex_iexoptions_marketdata_sbe_v1_04.experts.undecoded = ProtoExpert.new("iex.iexoptions.marketdata.sbe.v1.04.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_iex_iexoptions_marketdata_sbe_v1_04.experts.trailing_bytes = ProtoExpert.new("iex.iexoptions.marketdata.sbe.v1.04.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_iex_iexoptions_marketdata_sbe_v1_04.experts.packet_length_too_small = ProtoExpert.new("iex.iexoptions.marketdata.sbe.v1.04.packetlengthtoosmall", "Packet Length too small to cover itself", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Iex IexOptions MarketData Sbe 1.04 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
iex_iexoptions_marketdata_sbe_v1_04.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Iex IexOptions MarketData Sbe 1.04 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.repeating_groups = true
show.indexes = true

-- Register Iex IexOptions MarketData Sbe 1.04 Show Options
omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_iex_iexoptions_marketdata_sbe_v1_04.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_application_messages then
    show.application_messages = omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_application_messages
  end
  if show.headers ~= omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_headers then
    show.headers = omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_headers
  end
  if show.repeating_groups ~= omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_repeating_groups then
    show.repeating_groups = omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_repeating_groups
  end
  if show.structs ~= omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_structs then
    show.structs = omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_structs
  end
  if show.indexes ~= omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_indexes then
    show.indexes = omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.show_indexes
  end
  if iex_iexoptions_marketdata_sbe_v1_04.timestamp_format ~= omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.timestamp_format then
    iex_iexoptions_marketdata_sbe_v1_04.timestamp_format = omi_iex_iexoptions_marketdata_sbe_v1_04.prefs.timestamp_format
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
-- Protocol Functions
-----------------------------------------------------------------------


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Iex IexOptions MarketData Sbe 1.04 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- As Of Sequence Number

iex_iexoptions_marketdata_sbe_v1_04.as_of_sequence_number = {}

-- Size: As Of Sequence Number
iex_iexoptions_marketdata_sbe_v1_04.as_of_sequence_number.size = 8

-- Parse: As Of Sequence Number
iex_iexoptions_marketdata_sbe_v1_04.as_of_sequence_number.parse = TvbRange.le_uint64

-- Display: As Of Sequence Number
iex_iexoptions_marketdata_sbe_v1_04.as_of_sequence_number.display = function(value)
  return "As Of Sequence Number: "..value
end

-- Dissect: As Of Sequence Number
iex_iexoptions_marketdata_sbe_v1_04.as_of_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.as_of_sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.as_of_sequence_number.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.as_of_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.as_of_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Customer Size

iex_iexoptions_marketdata_sbe_v1_04.ask_customer_size = {}

-- Size: Ask Customer Size
iex_iexoptions_marketdata_sbe_v1_04.ask_customer_size.size = 4

-- Parse: Ask Customer Size
iex_iexoptions_marketdata_sbe_v1_04.ask_customer_size.parse = TvbRange.le_uint

-- Display: Ask Customer Size
iex_iexoptions_marketdata_sbe_v1_04.ask_customer_size.display = function(value)
  return "Ask Customer Size: "..value
end

-- Dissect: Ask Customer Size
iex_iexoptions_marketdata_sbe_v1_04.ask_customer_size.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.ask_customer_size.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.ask_customer_size.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.ask_customer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.ask_customer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price

iex_iexoptions_marketdata_sbe_v1_04.ask_price = {}

-- Size: Ask Price
iex_iexoptions_marketdata_sbe_v1_04.ask_price.size = 8

-- Parse: Ask Price
iex_iexoptions_marketdata_sbe_v1_04.ask_price.parse = TvbRange.le_int64

-- Display: Ask Price
iex_iexoptions_marketdata_sbe_v1_04.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
iex_iexoptions_marketdata_sbe_v1_04.ask_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Ask Price
iex_iexoptions_marketdata_sbe_v1_04.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.ask_price.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_marketdata_sbe_v1_04.ask_price.parse(range)
  local value = iex_iexoptions_marketdata_sbe_v1_04.ask_price.translate(raw)
  local display = iex_iexoptions_marketdata_sbe_v1_04.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size

iex_iexoptions_marketdata_sbe_v1_04.ask_size = {}

-- Size: Ask Size
iex_iexoptions_marketdata_sbe_v1_04.ask_size.size = 4

-- Parse: Ask Size
iex_iexoptions_marketdata_sbe_v1_04.ask_size.parse = TvbRange.le_uint

-- Display: Ask Size
iex_iexoptions_marketdata_sbe_v1_04.ask_size.display = function(value)
  return "Ask Size: "..value
end

-- Dissect: Ask Size
iex_iexoptions_marketdata_sbe_v1_04.ask_size.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.ask_size.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.ask_size.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.ask_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Summary Type

iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type = {}

-- Size: Auction Summary Type
iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.size = 1

-- Parse: Auction Summary Type
iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.parse = TvbRange.int

-- Display: Auction Summary Type
iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.labels = {
  [0] = "Auction Summary Type: Opening (0)",
  [1] = "Auction Summary Type: Halt Re Opening (1)",
}

iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.labels[value] or "Auction Summary Type: Unknown("..value..")"
end

-- Dissect: Auction Summary Type
iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.auction_summary_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Begin Sequence

iex_iexoptions_marketdata_sbe_v1_04.begin_sequence = {}

-- Size: Begin Sequence
iex_iexoptions_marketdata_sbe_v1_04.begin_sequence.size = 8

-- Parse: Begin Sequence
iex_iexoptions_marketdata_sbe_v1_04.begin_sequence.parse = TvbRange.le_uint64

-- Display: Begin Sequence
iex_iexoptions_marketdata_sbe_v1_04.begin_sequence.display = function(value)
  return "Begin Sequence: "..value
end

-- Dissect: Begin Sequence
iex_iexoptions_marketdata_sbe_v1_04.begin_sequence.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.begin_sequence.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.begin_sequence.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.begin_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.begin_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Customer Size

iex_iexoptions_marketdata_sbe_v1_04.bid_customer_size = {}

-- Size: Bid Customer Size
iex_iexoptions_marketdata_sbe_v1_04.bid_customer_size.size = 4

-- Parse: Bid Customer Size
iex_iexoptions_marketdata_sbe_v1_04.bid_customer_size.parse = TvbRange.le_uint

-- Display: Bid Customer Size
iex_iexoptions_marketdata_sbe_v1_04.bid_customer_size.display = function(value)
  return "Bid Customer Size: "..value
end

-- Dissect: Bid Customer Size
iex_iexoptions_marketdata_sbe_v1_04.bid_customer_size.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.bid_customer_size.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.bid_customer_size.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.bid_customer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.bid_customer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price

iex_iexoptions_marketdata_sbe_v1_04.bid_price = {}

-- Size: Bid Price
iex_iexoptions_marketdata_sbe_v1_04.bid_price.size = 8

-- Parse: Bid Price
iex_iexoptions_marketdata_sbe_v1_04.bid_price.parse = TvbRange.le_int64

-- Display: Bid Price
iex_iexoptions_marketdata_sbe_v1_04.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
iex_iexoptions_marketdata_sbe_v1_04.bid_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Price
iex_iexoptions_marketdata_sbe_v1_04.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.bid_price.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_marketdata_sbe_v1_04.bid_price.parse(range)
  local value = iex_iexoptions_marketdata_sbe_v1_04.bid_price.translate(raw)
  local display = iex_iexoptions_marketdata_sbe_v1_04.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size

iex_iexoptions_marketdata_sbe_v1_04.bid_size = {}

-- Size: Bid Size
iex_iexoptions_marketdata_sbe_v1_04.bid_size.size = 4

-- Parse: Bid Size
iex_iexoptions_marketdata_sbe_v1_04.bid_size.parse = TvbRange.le_uint

-- Display: Bid Size
iex_iexoptions_marketdata_sbe_v1_04.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
iex_iexoptions_marketdata_sbe_v1_04.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.bid_size.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.bid_size.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length: Length of the message root before repeating groups or variable-length fields

iex_iexoptions_marketdata_sbe_v1_04.block_length = {}

-- Size: Block Length
iex_iexoptions_marketdata_sbe_v1_04.block_length.size = 2

-- Parse: Block Length
iex_iexoptions_marketdata_sbe_v1_04.block_length.parse = TvbRange.le_uint

-- Display: Block Length
iex_iexoptions_marketdata_sbe_v1_04.block_length.display = function(value)
  return "Block Length: "..value
end

-- Dissect: Block Length
iex_iexoptions_marketdata_sbe_v1_04.block_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.block_length.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.block_length.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.block_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.block_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Length Short: blockLength

iex_iexoptions_marketdata_sbe_v1_04.block_length_short = {}

-- Size: Block Length Short
iex_iexoptions_marketdata_sbe_v1_04.block_length_short.size = 1

-- Parse: Block Length Short
iex_iexoptions_marketdata_sbe_v1_04.block_length_short.parse = TvbRange.uint

-- Display: Block Length Short
iex_iexoptions_marketdata_sbe_v1_04.block_length_short.display = function(value)
  return "Block Length Short: "..value
end

-- Dissect: Block Length Short
iex_iexoptions_marketdata_sbe_v1_04.block_length_short.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.block_length_short.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.block_length_short.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.block_length_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.block_length_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Capacity

iex_iexoptions_marketdata_sbe_v1_04.capacity = {}

-- Size: Capacity
iex_iexoptions_marketdata_sbe_v1_04.capacity.size = 1

-- Parse: Capacity
iex_iexoptions_marketdata_sbe_v1_04.capacity.parse = TvbRange.int

-- Display: Capacity
iex_iexoptions_marketdata_sbe_v1_04.capacity.labels = {
  [0] = "Capacity: Customer (0)",
  [1] = "Capacity: Firm (1)",
  [2] = "Capacity: Broker Dealer (2)",
  [3] = "Capacity: Market Maker (3)",
  [4] = "Capacity: Away Market Maker (4)",
  [5] = "Capacity: Prof Customer (5)",
  [6] = "Capacity: Not Disclosed (6)",
}

iex_iexoptions_marketdata_sbe_v1_04.capacity.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.capacity.labels[value] or "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
iex_iexoptions_marketdata_sbe_v1_04.capacity.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.capacity.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.capacity.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.capacity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Channel Id

iex_iexoptions_marketdata_sbe_v1_04.channel_id = {}

-- Size: Channel Id
iex_iexoptions_marketdata_sbe_v1_04.channel_id.size = 4

-- Parse: Channel Id
iex_iexoptions_marketdata_sbe_v1_04.channel_id.parse = TvbRange.le_uint

-- Display: Channel Id
iex_iexoptions_marketdata_sbe_v1_04.channel_id.display = function(value)
  return "Channel Id: "..value
end

-- Dissect: Channel Id
iex_iexoptions_marketdata_sbe_v1_04.channel_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.channel_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.channel_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.channel_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.channel_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Close Indicator

iex_iexoptions_marketdata_sbe_v1_04.close_indicator = {}

-- Size: Close Indicator
iex_iexoptions_marketdata_sbe_v1_04.close_indicator.size = 1

-- Parse: Close Indicator
iex_iexoptions_marketdata_sbe_v1_04.close_indicator.parse = TvbRange.int

-- Display: Close Indicator
iex_iexoptions_marketdata_sbe_v1_04.close_indicator.labels = {
  [0] = "Close Indicator: Default (0)",
  [1] = "Close Indicator: Underlying Closed (1)",
}

iex_iexoptions_marketdata_sbe_v1_04.close_indicator.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.close_indicator.labels[value] or "Close Indicator: Unknown("..value..")"
end

-- Dissect: Close Indicator
iex_iexoptions_marketdata_sbe_v1_04.close_indicator.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.close_indicator.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.close_indicator.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.close_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.close_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Only Series

iex_iexoptions_marketdata_sbe_v1_04.closing_only_series = {}

-- Size: Closing Only Series
iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.size = 1

-- Parse: Closing Only Series
iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.parse = TvbRange.uint

-- Display: Closing Only Series
iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.labels = {
  [0] = "Closing Only Series: False (0)",
  [1] = "Closing Only Series: True (1)",
}

iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.labels[value] or "Closing Only Series: Unknown("..value..")"
end

-- Dissect: Closing Only Series
iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.closing_only_series, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts

iex_iexoptions_marketdata_sbe_v1_04.contracts = {}

-- Size: Contracts
iex_iexoptions_marketdata_sbe_v1_04.contracts.size = 4

-- Parse: Contracts
iex_iexoptions_marketdata_sbe_v1_04.contracts.parse = TvbRange.le_uint

-- Display: Contracts
iex_iexoptions_marketdata_sbe_v1_04.contracts.display = function(value)
  return "Contracts: "..value
end

-- Dissect: Contracts
iex_iexoptions_marketdata_sbe_v1_04.contracts.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.contracts.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.contracts.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Packet Number

iex_iexoptions_marketdata_sbe_v1_04.current_packet_number = {}

-- Size: Current Packet Number
iex_iexoptions_marketdata_sbe_v1_04.current_packet_number.size = 4

-- Parse: Current Packet Number
iex_iexoptions_marketdata_sbe_v1_04.current_packet_number.parse = TvbRange.le_uint

-- Display: Current Packet Number
iex_iexoptions_marketdata_sbe_v1_04.current_packet_number.display = function(value)
  return "Current Packet Number: "..value
end

-- Dissect: Current Packet Number
iex_iexoptions_marketdata_sbe_v1_04.current_packet_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.current_packet_number.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.current_packet_number.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.current_packet_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.current_packet_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Indicator

iex_iexoptions_marketdata_sbe_v1_04.customer_indicator = {}

-- Size: Customer Indicator
iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.size = 1

-- Parse: Customer Indicator
iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.parse = TvbRange.int

-- Display: Customer Indicator
iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.labels = {
  [0] = "Customer Indicator: Customer (0)",
  [1] = "Customer Indicator: Non Customer (1)",
}

iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.labels[value] or "Customer Indicator: Unknown("..value..")"
end

-- Dissect: Customer Indicator
iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.customer_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Sequence

iex_iexoptions_marketdata_sbe_v1_04.end_sequence = {}

-- Size: End Sequence
iex_iexoptions_marketdata_sbe_v1_04.end_sequence.size = 8

-- Parse: End Sequence
iex_iexoptions_marketdata_sbe_v1_04.end_sequence.parse = TvbRange.le_uint64

-- Display: End Sequence
iex_iexoptions_marketdata_sbe_v1_04.end_sequence.display = function(value)
  return "End Sequence: "..value
end

-- Dissect: End Sequence
iex_iexoptions_marketdata_sbe_v1_04.end_sequence.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.end_sequence.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.end_sequence.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.end_sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.end_sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event End Offset

iex_iexoptions_marketdata_sbe_v1_04.event_end_offset = {}

-- Size: Event End Offset
iex_iexoptions_marketdata_sbe_v1_04.event_end_offset.size = 4

-- Parse: Event End Offset
iex_iexoptions_marketdata_sbe_v1_04.event_end_offset.parse = TvbRange.le_uint

-- Display: Event End Offset
iex_iexoptions_marketdata_sbe_v1_04.event_end_offset.display = function(value)
  return "Event End Offset: "..value
end

-- Dissect: Event End Offset
iex_iexoptions_marketdata_sbe_v1_04.event_end_offset.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.event_end_offset.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.event_end_offset.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.event_end_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.event_end_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Id

iex_iexoptions_marketdata_sbe_v1_04.event_id = {}

-- Size: Event Id
iex_iexoptions_marketdata_sbe_v1_04.event_id.size = 4

-- Parse: Event Id
iex_iexoptions_marketdata_sbe_v1_04.event_id.parse = TvbRange.le_uint

-- Display: Event Id
iex_iexoptions_marketdata_sbe_v1_04.event_id.display = function(value)
  return "Event Id: "..value
end

-- Dissect: Event Id
iex_iexoptions_marketdata_sbe_v1_04.event_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.event_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.event_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.event_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.event_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exchange Code

iex_iexoptions_marketdata_sbe_v1_04.exchange_code = {}

-- Size: Exchange Code
iex_iexoptions_marketdata_sbe_v1_04.exchange_code.size = 1

-- Display: Exchange Code
iex_iexoptions_marketdata_sbe_v1_04.exchange_code.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Exchange Code: No Value"
  end

  return "Exchange Code: "..value
end

-- Dissect: Exchange Code
iex_iexoptions_marketdata_sbe_v1_04.exchange_code.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.exchange_code.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = iex_iexoptions_marketdata_sbe_v1_04.exchange_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.exchange_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Contracts

iex_iexoptions_marketdata_sbe_v1_04.executed_contracts = {}

-- Size: Executed Contracts
iex_iexoptions_marketdata_sbe_v1_04.executed_contracts.size = 4

-- Parse: Executed Contracts
iex_iexoptions_marketdata_sbe_v1_04.executed_contracts.parse = TvbRange.le_uint

-- Display: Executed Contracts
iex_iexoptions_marketdata_sbe_v1_04.executed_contracts.display = function(value)
  return "Executed Contracts: "..value
end

-- Dissect: Executed Contracts
iex_iexoptions_marketdata_sbe_v1_04.executed_contracts.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.executed_contracts.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.executed_contracts.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.executed_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.executed_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Feed

iex_iexoptions_marketdata_sbe_v1_04.feed = {}

-- Size: Feed
iex_iexoptions_marketdata_sbe_v1_04.feed.size = 1

-- Parse: Feed
iex_iexoptions_marketdata_sbe_v1_04.feed.parse = TvbRange.int

-- Display: Feed
iex_iexoptions_marketdata_sbe_v1_04.feed.labels = {
  [0] = "Feed: Deep (0)",
  [1] = "Feed: Tops (1)",
}

iex_iexoptions_marketdata_sbe_v1_04.feed.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.feed.labels[value] or "Feed: Unknown("..value..")"
end

-- Dissect: Feed
iex_iexoptions_marketdata_sbe_v1_04.feed.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.feed.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.feed.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.feed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.feed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id

iex_iexoptions_marketdata_sbe_v1_04.instrument_id = {}

-- Size: Instrument Id
iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size = 4

-- Parse: Instrument Id
iex_iexoptions_marketdata_sbe_v1_04.instrument_id.parse = TvbRange.le_uint

-- Display: Instrument Id
iex_iexoptions_marketdata_sbe_v1_04.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Liquidity Event Type

iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type = {}

-- Size: Liquidity Event Type
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.size = 1

-- Parse: Liquidity Event Type
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.parse = TvbRange.int

-- Display: Liquidity Event Type
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.labels = {
  [0] = "Liquidity Event Type: Sum (0)",
}

iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.labels[value] or "Liquidity Event Type: Unknown("..value..")"
end

-- Dissect: Liquidity Event Type
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.liquidity_event_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Logon Id

iex_iexoptions_marketdata_sbe_v1_04.logon_id = {}

-- Size: Logon Id
iex_iexoptions_marketdata_sbe_v1_04.logon_id.size = 16

-- Display: Logon Id
iex_iexoptions_marketdata_sbe_v1_04.logon_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Logon Id: No Value"
  end

  return "Logon Id: "..value
end

-- Dissect: Logon Id
iex_iexoptions_marketdata_sbe_v1_04.logon_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.logon_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = iex_iexoptions_marketdata_sbe_v1_04.logon_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.logon_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date

iex_iexoptions_marketdata_sbe_v1_04.maturity_date = {}

-- Size: Maturity Date
iex_iexoptions_marketdata_sbe_v1_04.maturity_date.size = 8

-- Display: Maturity Date
iex_iexoptions_marketdata_sbe_v1_04.maturity_date.display = function(value)
  if #value < 8 then
    return "Maturity Date: "..value
  end

  return "Maturity Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Maturity Date
iex_iexoptions_marketdata_sbe_v1_04.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.maturity_date.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = iex_iexoptions_marketdata_sbe_v1_04.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Data

iex_iexoptions_marketdata_sbe_v1_04.message_data = {}

-- Display: Message Data
iex_iexoptions_marketdata_sbe_v1_04.message_data.display = function(value)
  return "Message Data: "..value
end

-- Dissect runtime sized field: Message Data
iex_iexoptions_marketdata_sbe_v1_04.message_data.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = iex_iexoptions_marketdata_sbe_v1_04.message_data.display(value, packet, parent, size)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.message_data, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Message Length

iex_iexoptions_marketdata_sbe_v1_04.message_length = {}

-- Size: Message Length
iex_iexoptions_marketdata_sbe_v1_04.message_length.size = 2

-- Parse: Message Length
iex_iexoptions_marketdata_sbe_v1_04.message_length.parse = TvbRange.le_uint

-- Display: Message Length
iex_iexoptions_marketdata_sbe_v1_04.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
iex_iexoptions_marketdata_sbe_v1_04.message_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.message_length.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.message_length.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mod Flag

iex_iexoptions_marketdata_sbe_v1_04.mod_flag = {}

-- Size: Mod Flag
iex_iexoptions_marketdata_sbe_v1_04.mod_flag.size = 1

-- Parse: Mod Flag
iex_iexoptions_marketdata_sbe_v1_04.mod_flag.parse = TvbRange.int

-- Display: Mod Flag
iex_iexoptions_marketdata_sbe_v1_04.mod_flag.labels = {
  [0] = "Mod Flag: Reset Priority (0)",
  [1] = "Mod Flag: Maintain Priority (1)",
}

iex_iexoptions_marketdata_sbe_v1_04.mod_flag.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.mod_flag.labels[value] or "Mod Flag: Unknown("..value..")"
end

-- Dissect: Mod Flag
iex_iexoptions_marketdata_sbe_v1_04.mod_flag.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.mod_flag.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.mod_flag.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.mod_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.mod_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv Group

iex_iexoptions_marketdata_sbe_v1_04.mpv_group = {}

-- Size: Mpv Group
iex_iexoptions_marketdata_sbe_v1_04.mpv_group.size = 1

-- Parse: Mpv Group
iex_iexoptions_marketdata_sbe_v1_04.mpv_group.parse = TvbRange.int

-- Display: Mpv Group
iex_iexoptions_marketdata_sbe_v1_04.mpv_group.labels = {
  [0] = "Mpv Group: All Penny (0)",
  [1] = "Mpv Group: Penny Nickel (1)",
  [2] = "Mpv Group: Nickel Dime (2)",
}

iex_iexoptions_marketdata_sbe_v1_04.mpv_group.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.mpv_group.labels[value] or "Mpv Group: Unknown("..value..")"
end

-- Dissect: Mpv Group
iex_iexoptions_marketdata_sbe_v1_04.mpv_group.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.mpv_group.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.mpv_group.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.mpv_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.mpv_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num In Group

iex_iexoptions_marketdata_sbe_v1_04.num_in_group = {}

-- Size: Num In Group
iex_iexoptions_marketdata_sbe_v1_04.num_in_group.size = 1

-- Parse: Num In Group
iex_iexoptions_marketdata_sbe_v1_04.num_in_group.parse = TvbRange.uint

-- Display: Num In Group
iex_iexoptions_marketdata_sbe_v1_04.num_in_group.display = function(value)
  return "Num In Group: "..value
end

-- Dissect: Num In Group
iex_iexoptions_marketdata_sbe_v1_04.num_in_group.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.num_in_group.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.num_in_group.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.num_in_group.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.num_in_group, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type

iex_iexoptions_marketdata_sbe_v1_04.option_type = {}

-- Size: Option Type
iex_iexoptions_marketdata_sbe_v1_04.option_type.size = 1

-- Parse: Option Type
iex_iexoptions_marketdata_sbe_v1_04.option_type.parse = TvbRange.int

-- Display: Option Type
iex_iexoptions_marketdata_sbe_v1_04.option_type.labels = {
  [0] = "Option Type: Put (0)",
  [1] = "Option Type: Call (1)",
}

iex_iexoptions_marketdata_sbe_v1_04.option_type.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
iex_iexoptions_marketdata_sbe_v1_04.option_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.option_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.option_type.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id

iex_iexoptions_marketdata_sbe_v1_04.order_id = {}

-- Size: Order Id
iex_iexoptions_marketdata_sbe_v1_04.order_id.size = 8

-- Parse: Order Id
iex_iexoptions_marketdata_sbe_v1_04.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
iex_iexoptions_marketdata_sbe_v1_04.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
iex_iexoptions_marketdata_sbe_v1_04.order_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.order_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.order_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Trade Id

iex_iexoptions_marketdata_sbe_v1_04.original_trade_id = {}

-- Size: Original Trade Id
iex_iexoptions_marketdata_sbe_v1_04.original_trade_id.size = 8

-- Parse: Original Trade Id
iex_iexoptions_marketdata_sbe_v1_04.original_trade_id.parse = TvbRange.le_uint64

-- Display: Original Trade Id
iex_iexoptions_marketdata_sbe_v1_04.original_trade_id.display = function(value)
  return "Original Trade Id: "..value
end

-- Dissect: Original Trade Id
iex_iexoptions_marketdata_sbe_v1_04.original_trade_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.original_trade_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.original_trade_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.original_trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.original_trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Orp Enablement

iex_iexoptions_marketdata_sbe_v1_04.orp_enablement = {}

-- Size: Orp Enablement
iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.size = 1

-- Parse: Orp Enablement
iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.parse = TvbRange.int

-- Display: Orp Enablement
iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.labels = {
  [0] = "Orp Enablement: Orp Protection Enabled (0)",
  [1] = "Orp Enablement: Orp Protection Disabled (1)",
}

iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.labels[value] or "Orp Enablement: Unknown("..value..")"
end

-- Dissect: Orp Enablement
iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.orp_enablement, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Osi Symbol

iex_iexoptions_marketdata_sbe_v1_04.osi_symbol = {}

-- Size: Osi Symbol
iex_iexoptions_marketdata_sbe_v1_04.osi_symbol.size = 32

-- Display: Osi Symbol
iex_iexoptions_marketdata_sbe_v1_04.osi_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Osi Symbol: No Value"
  end

  return "Osi Symbol: "..value
end

-- Dissect: Osi Symbol
iex_iexoptions_marketdata_sbe_v1_04.osi_symbol.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.osi_symbol.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = iex_iexoptions_marketdata_sbe_v1_04.osi_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.osi_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Total packet length in bytes including this field

iex_iexoptions_marketdata_sbe_v1_04.packet_length = {}

-- Size: Packet Length
iex_iexoptions_marketdata_sbe_v1_04.packet_length.size = 2

-- Parse: Packet Length
iex_iexoptions_marketdata_sbe_v1_04.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
iex_iexoptions_marketdata_sbe_v1_04.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
iex_iexoptions_marketdata_sbe_v1_04.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.packet_length.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.packet_length.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id

iex_iexoptions_marketdata_sbe_v1_04.participant_id = {}

-- Size: Participant Id
iex_iexoptions_marketdata_sbe_v1_04.participant_id.size = 4

-- Display: Participant Id
iex_iexoptions_marketdata_sbe_v1_04.participant_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Participant Id: No Value"
  end

  return "Participant Id: "..value
end

-- Dissect: Participant Id
iex_iexoptions_marketdata_sbe_v1_04.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.participant_id.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = iex_iexoptions_marketdata_sbe_v1_04.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price

iex_iexoptions_marketdata_sbe_v1_04.price = {}

-- Size: Price
iex_iexoptions_marketdata_sbe_v1_04.price.size = 8

-- Parse: Price
iex_iexoptions_marketdata_sbe_v1_04.price.parse = TvbRange.le_int64

-- Display: Price
iex_iexoptions_marketdata_sbe_v1_04.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
iex_iexoptions_marketdata_sbe_v1_04.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
iex_iexoptions_marketdata_sbe_v1_04.price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.price.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_marketdata_sbe_v1_04.price.parse(range)
  local value = iex_iexoptions_marketdata_sbe_v1_04.price.translate(raw)
  local display = iex_iexoptions_marketdata_sbe_v1_04.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Relief Multiplier

iex_iexoptions_marketdata_sbe_v1_04.quote_relief_multiplier = {}

-- Size: Quote Relief Multiplier
iex_iexoptions_marketdata_sbe_v1_04.quote_relief_multiplier.size = 1

-- Parse: Quote Relief Multiplier
iex_iexoptions_marketdata_sbe_v1_04.quote_relief_multiplier.parse = TvbRange.uint

-- Display: Quote Relief Multiplier
iex_iexoptions_marketdata_sbe_v1_04.quote_relief_multiplier.display = function(value)
  return "Quote Relief Multiplier: "..value
end

-- Dissect: Quote Relief Multiplier
iex_iexoptions_marketdata_sbe_v1_04.quote_relief_multiplier.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.quote_relief_multiplier.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.quote_relief_multiplier.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.quote_relief_multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.quote_relief_multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Contracts

iex_iexoptions_marketdata_sbe_v1_04.remaining_contracts = {}

-- Size: Remaining Contracts
iex_iexoptions_marketdata_sbe_v1_04.remaining_contracts.size = 4

-- Parse: Remaining Contracts
iex_iexoptions_marketdata_sbe_v1_04.remaining_contracts.parse = TvbRange.le_uint

-- Display: Remaining Contracts
iex_iexoptions_marketdata_sbe_v1_04.remaining_contracts.display = function(value)
  return "Remaining Contracts: "..value
end

-- Dissect: Remaining Contracts
iex_iexoptions_marketdata_sbe_v1_04.remaining_contracts.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.remaining_contracts.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.remaining_contracts.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.remaining_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.remaining_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request Id

iex_iexoptions_marketdata_sbe_v1_04.request_id = {}

-- Size: Request Id
iex_iexoptions_marketdata_sbe_v1_04.request_id.size = 4

-- Parse: Request Id
iex_iexoptions_marketdata_sbe_v1_04.request_id.parse = TvbRange.le_uint

-- Display: Request Id
iex_iexoptions_marketdata_sbe_v1_04.request_id.display = function(value)
  return "Request Id: "..value
end

-- Dissect: Request Id
iex_iexoptions_marketdata_sbe_v1_04.request_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.request_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.request_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.request_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.request_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Schema Id: Identifier of the schema publishing the message (10000 market data, 20000 session,
-- 20001 order entry business)

iex_iexoptions_marketdata_sbe_v1_04.schema_id = {}

-- Size: Schema Id
iex_iexoptions_marketdata_sbe_v1_04.schema_id.size = 2

-- Parse: Schema Id
iex_iexoptions_marketdata_sbe_v1_04.schema_id.parse = TvbRange.le_uint

-- Display: Schema Id
iex_iexoptions_marketdata_sbe_v1_04.schema_id.display = function(value)
  if value == 10000 then
    return "Schema Id: Iex Options Codec Sbe Marketdata (10000)"
  end

  return "Schema Id: Unknown("..value..")"
end

-- Dissect: Schema Id
iex_iexoptions_marketdata_sbe_v1_04.schema_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.schema_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.schema_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.schema_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.schema_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number

iex_iexoptions_marketdata_sbe_v1_04.sequence_number = {}

-- Size: Sequence Number
iex_iexoptions_marketdata_sbe_v1_04.sequence_number.size = 8

-- Parse: Sequence Number
iex_iexoptions_marketdata_sbe_v1_04.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
iex_iexoptions_marketdata_sbe_v1_04.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
iex_iexoptions_marketdata_sbe_v1_04.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.sequence_number.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.sequence_number.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Time

iex_iexoptions_marketdata_sbe_v1_04.sequence_time = {}

-- Size: Sequence Time
iex_iexoptions_marketdata_sbe_v1_04.sequence_time.size = 8

-- Parse: Sequence Time
iex_iexoptions_marketdata_sbe_v1_04.sequence_time.parse = TvbRange.le_uint64

-- Dissect: Sequence Time
iex_iexoptions_marketdata_sbe_v1_04.sequence_time.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.sequence_time.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.sequence_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequence_time
  if iex_iexoptions_marketdata_sbe_v1_04.timestamp_format == 3 then field = omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequence_time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Side

iex_iexoptions_marketdata_sbe_v1_04.side = {}

-- Size: Side
iex_iexoptions_marketdata_sbe_v1_04.side.size = 1

-- Parse: Side
iex_iexoptions_marketdata_sbe_v1_04.side.parse = TvbRange.int

-- Display: Side
iex_iexoptions_marketdata_sbe_v1_04.side.labels = {
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
}

iex_iexoptions_marketdata_sbe_v1_04.side.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
iex_iexoptions_marketdata_sbe_v1_04.side.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.side.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.side.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Snapshot Id

iex_iexoptions_marketdata_sbe_v1_04.snapshot_id = {}

-- Size: Snapshot Id
iex_iexoptions_marketdata_sbe_v1_04.snapshot_id.size = 4

-- Parse: Snapshot Id
iex_iexoptions_marketdata_sbe_v1_04.snapshot_id.parse = TvbRange.le_uint

-- Display: Snapshot Id
iex_iexoptions_marketdata_sbe_v1_04.snapshot_id.display = function(value)
  return "Snapshot Id: "..value
end

-- Dissect: Snapshot Id
iex_iexoptions_marketdata_sbe_v1_04.snapshot_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.snapshot_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.snapshot_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.snapshot_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.snapshot_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status Retransmission Status Type: status

iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type = {}

-- Size: Status Retransmission Status Type
iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.size = 1

-- Parse: Status Retransmission Status Type
iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.parse = TvbRange.uint

-- Display: Status Retransmission Status Type
iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.labels = {
  [0] = "Status Retransmission Status Type: Success (0)",
  [1] = "Status Retransmission Status Type: Invalid Channel Id (1)",
  [2] = "Status Retransmission Status Type: Invalid Feed (2)",
  [3] = "Status Retransmission Status Type: Invalid Logon Id (3)",
  [4] = "Status Retransmission Status Type: Invalid Request Id (4)",
  [5] = "Status Retransmission Status Type: Invalid Packet Length (5)",
  [6] = "Status Retransmission Status Type: Invalid Message (6)",
  [7] = "Status Retransmission Status Type: Invalid Seq Num Range (7)",
  [8] = "Status Retransmission Status Type: Denial Of Service (8)",
  [9] = "Status Retransmission Status Type: Max Daily Requests Exceeded (9)",
  [10] = "Status Retransmission Status Type: Max Seq Num Range Exceeded (10)",
  [11] = "Status Retransmission Status Type: Seq Num Ttl Expired (11)",
  [12] = "Status Retransmission Status Type: Internal Error (12)",
}

iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.labels[value] or "Status Retransmission Status Type: Unknown("..value..")"
end

-- Dissect: Status Retransmission Status Type
iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.status_retransmission_status_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status Status Type: status

iex_iexoptions_marketdata_sbe_v1_04.status_status_type = {}

-- Size: Status Status Type
iex_iexoptions_marketdata_sbe_v1_04.status_status_type.size = 1

-- Parse: Status Status Type
iex_iexoptions_marketdata_sbe_v1_04.status_status_type.parse = TvbRange.int

-- Display: Status Status Type
iex_iexoptions_marketdata_sbe_v1_04.status_status_type.labels = {
  [0] = "Status Status Type: Regular Trading (0)",
  [1] = "Status Status Type: Trading Halted (1)",
}

iex_iexoptions_marketdata_sbe_v1_04.status_status_type.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.status_status_type.labels[value] or "Status Status Type: Unknown("..value..")"
end

-- Dissect: Status Status Type
iex_iexoptions_marketdata_sbe_v1_04.status_status_type.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.status_status_type.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.status_status_type.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.status_status_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.status_status_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price

iex_iexoptions_marketdata_sbe_v1_04.strike_price = {}

-- Size: Strike Price
iex_iexoptions_marketdata_sbe_v1_04.strike_price.size = 8

-- Parse: Strike Price
iex_iexoptions_marketdata_sbe_v1_04.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
iex_iexoptions_marketdata_sbe_v1_04.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
iex_iexoptions_marketdata_sbe_v1_04.strike_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Strike Price
iex_iexoptions_marketdata_sbe_v1_04.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.strike_price.size
  local range = buffer(offset, length)
  local raw = iex_iexoptions_marketdata_sbe_v1_04.strike_price.parse(range)
  local value = iex_iexoptions_marketdata_sbe_v1_04.strike_price.translate(raw)
  local display = iex_iexoptions_marketdata_sbe_v1_04.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Template Id: Template ID used to encode the message

iex_iexoptions_marketdata_sbe_v1_04.template_id = {}

-- Size: Template Id
iex_iexoptions_marketdata_sbe_v1_04.template_id.size = 2

-- Parse: Template Id
iex_iexoptions_marketdata_sbe_v1_04.template_id.parse = TvbRange.le_uint

-- Display: Template Id
iex_iexoptions_marketdata_sbe_v1_04.template_id.labels = {
  [1] = "Template Id: Underlying Ref Data Message (1)",
  [2] = "Template Id: Symbol Mapping Message (2)",
  [3] = "Template Id: Instrument Clear Message (3)",
  [4] = "Template Id: Trading Status Message (4)",
  [5] = "Template Id: Options Auction Summary Message (5)",
  [6] = "Template Id: Options Auction Width Update Message (6)",
  [7] = "Template Id: Liquidity Event Notification Message (7)",
  [8] = "Template Id: Liquidity Event Execution Message (8)",
  [9] = "Template Id: Liquidity Event Cancel Message (9)",
  [100] = "Template Id: Add Order Non Customer Message (100)",
  [101] = "Template Id: Add Order Customer Message (101)",
  [102] = "Template Id: Modify Order Message (102)",
  [103] = "Template Id: Delete Order Message (103)",
  [104] = "Template Id: Order Execution Message (104)",
  [105] = "Template Id: Deep Trade Break Message (105)",
  [200] = "Template Id: Quote Update No Customer Interest Message (200)",
  [201] = "Template Id: Quote Update Customer Interest Message (201)",
  [202] = "Template Id: Trade Message (202)",
  [203] = "Template Id: Trade Correction Message (203)",
  [204] = "Template Id: Tops Trade Break Message (204)",
  [300] = "Template Id: Heartbeat Message (300)",
  [301] = "Template Id: Sequenced Packet Message (301)",
  [302] = "Template Id: Session Shutdown Message (302)",
  [303] = "Template Id: Sequence Number Reset Message (303)",
  [400] = "Template Id: Server Heartbeat Message (400)",
  [401] = "Template Id: Client Heartbeat Message (401)",
  [402] = "Template Id: Retransmission Request Message (402)",
  [403] = "Template Id: Retransmission Response Message (403)",
  [601] = "Template Id: Snapshot Header Message (601)",
}

iex_iexoptions_marketdata_sbe_v1_04.template_id.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
iex_iexoptions_marketdata_sbe_v1_04.template_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.template_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.template_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time

iex_iexoptions_marketdata_sbe_v1_04.time = {}

-- Size: Time
iex_iexoptions_marketdata_sbe_v1_04.time.size = 8

-- Parse: Time
iex_iexoptions_marketdata_sbe_v1_04.time.parse = TvbRange.le_uint64

-- Dissect: Time
iex_iexoptions_marketdata_sbe_v1_04.time.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.time.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_iex_iexoptions_marketdata_sbe_v1_04.fields.time
  if iex_iexoptions_marketdata_sbe_v1_04.timestamp_format == 3 then field = omi_iex_iexoptions_marketdata_sbe_v1_04.fields.time_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Total Packet Count

iex_iexoptions_marketdata_sbe_v1_04.total_packet_count = {}

-- Size: Total Packet Count
iex_iexoptions_marketdata_sbe_v1_04.total_packet_count.size = 4

-- Parse: Total Packet Count
iex_iexoptions_marketdata_sbe_v1_04.total_packet_count.parse = TvbRange.le_uint

-- Display: Total Packet Count
iex_iexoptions_marketdata_sbe_v1_04.total_packet_count.display = function(value)
  return "Total Packet Count: "..value
end

-- Dissect: Total Packet Count
iex_iexoptions_marketdata_sbe_v1_04.total_packet_count.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.total_packet_count.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.total_packet_count.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.total_packet_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.total_packet_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition

iex_iexoptions_marketdata_sbe_v1_04.trade_condition = {}

-- Size: Trade Condition
iex_iexoptions_marketdata_sbe_v1_04.trade_condition.size = 1

-- Display: Trade Condition
iex_iexoptions_marketdata_sbe_v1_04.trade_condition.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 then
    return "Trade Condition: No Value"
  end

  return "Trade Condition: "..value
end

-- Dissect: Trade Condition
iex_iexoptions_marketdata_sbe_v1_04.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.trade_condition.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = iex_iexoptions_marketdata_sbe_v1_04.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id

iex_iexoptions_marketdata_sbe_v1_04.trade_id = {}

-- Size: Trade Id
iex_iexoptions_marketdata_sbe_v1_04.trade_id.size = 8

-- Parse: Trade Id
iex_iexoptions_marketdata_sbe_v1_04.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
iex_iexoptions_marketdata_sbe_v1_04.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
iex_iexoptions_marketdata_sbe_v1_04.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.trade_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.trade_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Ring

iex_iexoptions_marketdata_sbe_v1_04.trading_ring = {}

-- Size: Trading Ring
iex_iexoptions_marketdata_sbe_v1_04.trading_ring.size = 1

-- Parse: Trading Ring
iex_iexoptions_marketdata_sbe_v1_04.trading_ring.parse = TvbRange.int

-- Display: Trading Ring
iex_iexoptions_marketdata_sbe_v1_04.trading_ring.display = function(value)
  return "Trading Ring: "..value
end

-- Dissect: Trading Ring
iex_iexoptions_marketdata_sbe_v1_04.trading_ring.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.trading_ring.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.trading_ring.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.trading_ring.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trading_ring, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status

iex_iexoptions_marketdata_sbe_v1_04.trading_status = {}

-- Size: Trading Status
iex_iexoptions_marketdata_sbe_v1_04.trading_status.size = 1

-- Parse: Trading Status
iex_iexoptions_marketdata_sbe_v1_04.trading_status.parse = TvbRange.int

-- Display: Trading Status
iex_iexoptions_marketdata_sbe_v1_04.trading_status.labels = {
  [0] = "Trading Status: Halted (0)",
  [1] = "Trading Status: Pre Opening (1)",
  [2] = "Trading Status: Opening Process (2)",
  [3] = "Trading Status: Continuous Trading (3)",
  [4] = "Trading Status: Re Opening Process (4)",
  [5] = "Trading Status: Suspended (5)",
  [6] = "Trading Status: Queueing (6)",
}

iex_iexoptions_marketdata_sbe_v1_04.trading_status.display = function(value)
  return iex_iexoptions_marketdata_sbe_v1_04.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
iex_iexoptions_marketdata_sbe_v1_04.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.trading_status.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.trading_status.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Id

iex_iexoptions_marketdata_sbe_v1_04.underlying_id = {}

-- Size: Underlying Id
iex_iexoptions_marketdata_sbe_v1_04.underlying_id.size = 4

-- Parse: Underlying Id
iex_iexoptions_marketdata_sbe_v1_04.underlying_id.parse = TvbRange.le_uint

-- Display: Underlying Id
iex_iexoptions_marketdata_sbe_v1_04.underlying_id.display = function(value)
  return "Underlying Id: "..value
end

-- Dissect: Underlying Id
iex_iexoptions_marketdata_sbe_v1_04.underlying_id.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.underlying_id.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.underlying_id.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.underlying_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.underlying_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol

iex_iexoptions_marketdata_sbe_v1_04.underlying_symbol = {}

-- Size: Underlying Symbol
iex_iexoptions_marketdata_sbe_v1_04.underlying_symbol.size = 16

-- Display: Underlying Symbol
iex_iexoptions_marketdata_sbe_v1_04.underlying_symbol.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Underlying Symbol: No Value"
  end

  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
iex_iexoptions_marketdata_sbe_v1_04.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.underlying_symbol.size
  local range = buffer(offset, length)

  -- parse last octet
  local last = buffer(offset + length - 1, 1):uint()

  -- read full string or up to first zero
  local value = ''
  if last == 0 then
    value = range:stringz()
  else
    value = range:string()
  end

  local display = iex_iexoptions_marketdata_sbe_v1_04.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version: Schema version

iex_iexoptions_marketdata_sbe_v1_04.version = {}

-- Size: Version
iex_iexoptions_marketdata_sbe_v1_04.version.size = 2

-- Parse: Version
iex_iexoptions_marketdata_sbe_v1_04.version.parse = TvbRange.le_uint

-- Display: Version
iex_iexoptions_marketdata_sbe_v1_04.version.display = function(value)
  if value == 0 then
    return "Version: 0"
  end

  return "Version: Unknown("..value..")"
end

-- Dissect: Version
iex_iexoptions_marketdata_sbe_v1_04.version.dissect = function(buffer, offset, packet, parent)
  local length = iex_iexoptions_marketdata_sbe_v1_04.version.size
  local range = buffer(offset, length)
  local value = iex_iexoptions_marketdata_sbe_v1_04.version.parse(range)
  local display = iex_iexoptions_marketdata_sbe_v1_04.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Iex IexOptions MarketData Sbe 1.04
-----------------------------------------------------------------------

-- ***********************************************************************
-- Snapshot Header Message

iex_iexoptions_marketdata_sbe_v1_04.snapshot_header_message = {}

-- Size: Snapshot Header Message
iex_iexoptions_marketdata_sbe_v1_04.snapshot_header_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.snapshot_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.current_packet_number.size + 
  iex_iexoptions_marketdata_sbe_v1_04.total_packet_count.size + 
  iex_iexoptions_marketdata_sbe_v1_04.as_of_sequence_number.size

-- Display: Snapshot Header Message
iex_iexoptions_marketdata_sbe_v1_04.snapshot_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Header Message
iex_iexoptions_marketdata_sbe_v1_04.snapshot_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Snapshot Id: SnapshotId
  index, snapshot_id = iex_iexoptions_marketdata_sbe_v1_04.snapshot_id.dissect(buffer, index, packet, parent)

  -- Current Packet Number: PacketCount
  index, current_packet_number = iex_iexoptions_marketdata_sbe_v1_04.current_packet_number.dissect(buffer, index, packet, parent)

  -- Total Packet Count: PacketCount
  index, total_packet_count = iex_iexoptions_marketdata_sbe_v1_04.total_packet_count.dissect(buffer, index, packet, parent)

  -- As Of Sequence Number: SequenceNumber
  index, as_of_sequence_number = iex_iexoptions_marketdata_sbe_v1_04.as_of_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Snapshot Header Message
iex_iexoptions_marketdata_sbe_v1_04.snapshot_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.snapshot_header_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.snapshot_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.snapshot_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.snapshot_header_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmission Response Message

iex_iexoptions_marketdata_sbe_v1_04.retransmission_response_message = {}

-- Size: Retransmission Response Message
iex_iexoptions_marketdata_sbe_v1_04.retransmission_response_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.logon_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.request_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.channel_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.feed.size + 
  iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.size

-- Display: Retransmission Response Message
iex_iexoptions_marketdata_sbe_v1_04.retransmission_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Response Message
iex_iexoptions_marketdata_sbe_v1_04.retransmission_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logon Id: LogonId
  index, logon_id = iex_iexoptions_marketdata_sbe_v1_04.logon_id.dissect(buffer, index, packet, parent)

  -- Request Id: RequestId
  index, request_id = iex_iexoptions_marketdata_sbe_v1_04.request_id.dissect(buffer, index, packet, parent)

  -- Channel Id: ChannelId
  index, channel_id = iex_iexoptions_marketdata_sbe_v1_04.channel_id.dissect(buffer, index, packet, parent)

  -- Feed: FeedType
  index, feed = iex_iexoptions_marketdata_sbe_v1_04.feed.dissect(buffer, index, packet, parent)

  -- Status Retransmission Status Type: RetransmissionStatusType
  index, status_retransmission_status_type = iex_iexoptions_marketdata_sbe_v1_04.status_retransmission_status_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Response Message
iex_iexoptions_marketdata_sbe_v1_04.retransmission_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.retransmission_response_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.retransmission_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.retransmission_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.retransmission_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Retransmission Request Message

iex_iexoptions_marketdata_sbe_v1_04.retransmission_request_message = {}

-- Size: Retransmission Request Message
iex_iexoptions_marketdata_sbe_v1_04.retransmission_request_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.begin_sequence.size + 
  iex_iexoptions_marketdata_sbe_v1_04.end_sequence.size + 
  iex_iexoptions_marketdata_sbe_v1_04.logon_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.request_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.channel_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.feed.size

-- Display: Retransmission Request Message
iex_iexoptions_marketdata_sbe_v1_04.retransmission_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request Message
iex_iexoptions_marketdata_sbe_v1_04.retransmission_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Begin Sequence: SequenceNumber
  index, begin_sequence = iex_iexoptions_marketdata_sbe_v1_04.begin_sequence.dissect(buffer, index, packet, parent)

  -- End Sequence: SequenceNumber
  index, end_sequence = iex_iexoptions_marketdata_sbe_v1_04.end_sequence.dissect(buffer, index, packet, parent)

  -- Logon Id: LogonId
  index, logon_id = iex_iexoptions_marketdata_sbe_v1_04.logon_id.dissect(buffer, index, packet, parent)

  -- Request Id: RequestId
  index, request_id = iex_iexoptions_marketdata_sbe_v1_04.request_id.dissect(buffer, index, packet, parent)

  -- Channel Id: ChannelId
  index, channel_id = iex_iexoptions_marketdata_sbe_v1_04.channel_id.dissect(buffer, index, packet, parent)

  -- Feed: FeedType
  index, feed = iex_iexoptions_marketdata_sbe_v1_04.feed.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request Message
iex_iexoptions_marketdata_sbe_v1_04.retransmission_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.retransmission_request_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.retransmission_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.retransmission_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.retransmission_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Heartbeat Message

iex_iexoptions_marketdata_sbe_v1_04.client_heartbeat_message = {}

-- Display: Client Heartbeat Message
iex_iexoptions_marketdata_sbe_v1_04.client_heartbeat_message.display = function(packet, parent, length)
  return "Client Heartbeat Message"
end


-- Dissect: Client Heartbeat Message
iex_iexoptions_marketdata_sbe_v1_04.client_heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = iex_iexoptions_marketdata_sbe_v1_04.client_heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat Message

iex_iexoptions_marketdata_sbe_v1_04.server_heartbeat_message = {}

-- Display: Server Heartbeat Message
iex_iexoptions_marketdata_sbe_v1_04.server_heartbeat_message.display = function(packet, parent, length)
  return "Server Heartbeat Message"
end


-- Dissect: Server Heartbeat Message
iex_iexoptions_marketdata_sbe_v1_04.server_heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = iex_iexoptions_marketdata_sbe_v1_04.server_heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Sequence Number Reset Message

iex_iexoptions_marketdata_sbe_v1_04.sequence_number_reset_message = {}

-- Size: Sequence Number Reset Message
iex_iexoptions_marketdata_sbe_v1_04.sequence_number_reset_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.channel_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.sequence_number.size + 
  iex_iexoptions_marketdata_sbe_v1_04.sequence_time.size

-- Display: Sequence Number Reset Message
iex_iexoptions_marketdata_sbe_v1_04.sequence_number_reset_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequence Number Reset Message
iex_iexoptions_marketdata_sbe_v1_04.sequence_number_reset_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: ChannelId
  index, channel_id = iex_iexoptions_marketdata_sbe_v1_04.channel_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: SequenceNumber
  index, sequence_number = iex_iexoptions_marketdata_sbe_v1_04.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequence Time: EpochNanos
  index, sequence_time = iex_iexoptions_marketdata_sbe_v1_04.sequence_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequence Number Reset Message
iex_iexoptions_marketdata_sbe_v1_04.sequence_number_reset_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequence_number_reset_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.sequence_number_reset_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.sequence_number_reset_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.sequence_number_reset_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Session Shutdown Message

iex_iexoptions_marketdata_sbe_v1_04.session_shutdown_message = {}

-- Size: Session Shutdown Message
iex_iexoptions_marketdata_sbe_v1_04.session_shutdown_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.channel_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.sequence_number.size

-- Display: Session Shutdown Message
iex_iexoptions_marketdata_sbe_v1_04.session_shutdown_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Session Shutdown Message
iex_iexoptions_marketdata_sbe_v1_04.session_shutdown_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: ChannelId
  index, channel_id = iex_iexoptions_marketdata_sbe_v1_04.channel_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: SequenceNumber
  index, sequence_number = iex_iexoptions_marketdata_sbe_v1_04.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Session Shutdown Message
iex_iexoptions_marketdata_sbe_v1_04.session_shutdown_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.session_shutdown_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.session_shutdown_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.session_shutdown_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.session_shutdown_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: message data struct

iex_iexoptions_marketdata_sbe_v1_04.message = {}

-- Calculate size of: Message
iex_iexoptions_marketdata_sbe_v1_04.message.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_marketdata_sbe_v1_04.message_length.size

  local message_length = buffer(offset + 0, 2):le_uint()

  if message_length > 0 then
    -- Parse runtime size of: Message Data
    index = index + buffer(offset + index - 2, 2):le_uint()

  end

  return index
end

-- Display: Message
iex_iexoptions_marketdata_sbe_v1_04.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
iex_iexoptions_marketdata_sbe_v1_04.message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: uint16
  index, message_length = iex_iexoptions_marketdata_sbe_v1_04.message_length.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Message Data
  local message_data = nil

  local message_data_exists = message_length > 0

  if message_data_exists then

    -- Runtime Size Of: Message Data
    index, message_data = iex_iexoptions_marketdata_sbe_v1_04.message_data.dissect(buffer, index, packet, parent, message_length)
  end

  return index
end

-- Dissect: Message
iex_iexoptions_marketdata_sbe_v1_04.message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Packet Message Messages Group: messages

iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_group = {}

-- Calculate size of: Sequenced Packet Message Messages Group
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_group.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_marketdata_sbe_v1_04.message.size(buffer, offset + index)

  return index
end

-- Display: Sequenced Packet Message Messages Group
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Packet Message Messages Group
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_group.fields = function(buffer, offset, packet, parent, sequenced_packet_message_messages_group_index)
  local index = offset

  -- Implicit Sequenced Packet Message Messages Group Index
  if sequenced_packet_message_messages_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequenced_packet_message_messages_group_index, sequenced_packet_message_messages_group_index)
    tree.set_generated(iteration)
  end

  -- Message: Struct of 2 fields
  index, message = iex_iexoptions_marketdata_sbe_v1_04.message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Packet Message Messages Group
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_group.dissect = function(buffer, offset, packet, parent, sequenced_packet_message_messages_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequenced_packet_message_messages_group, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_group.fields(buffer, offset, packet, parent, sequenced_packet_message_messages_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_group.fields(buffer, offset, packet, parent, sequenced_packet_message_messages_group_index)
  end
end

-- ***********************************************************************
-- Message List Group Encoding

iex_iexoptions_marketdata_sbe_v1_04.message_list_group_encoding = {}

-- Size: Message List Group Encoding
iex_iexoptions_marketdata_sbe_v1_04.message_list_group_encoding.size =
  iex_iexoptions_marketdata_sbe_v1_04.block_length_short.size + 
  iex_iexoptions_marketdata_sbe_v1_04.num_in_group.size

-- Display: Message List Group Encoding
iex_iexoptions_marketdata_sbe_v1_04.message_list_group_encoding.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message List Group Encoding
iex_iexoptions_marketdata_sbe_v1_04.message_list_group_encoding.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length Short: uint8
  index, block_length_short = iex_iexoptions_marketdata_sbe_v1_04.block_length_short.dissect(buffer, index, packet, parent)

  -- Num In Group: uint8
  index, num_in_group = iex_iexoptions_marketdata_sbe_v1_04.num_in_group.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message List Group Encoding
iex_iexoptions_marketdata_sbe_v1_04.message_list_group_encoding.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.message_list_group_encoding, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.message_list_group_encoding.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.message_list_group_encoding.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.message_list_group_encoding.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Packet Message Messages Groups: messages Block

iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_groups = {}

-- Calculate size of: Sequenced Packet Message Messages Groups
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_groups.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_marketdata_sbe_v1_04.message_list_group_encoding.size

  -- Calculate field size from count
  local sequenced_packet_message_messages_group_count = buffer(offset + index - 1, 1):uint()
  for i = 1, sequenced_packet_message_messages_group_count do
    index = index + iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_group.size(buffer, offset + index)
  end
  return index
end

-- Display: Sequenced Packet Message Messages Groups
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_groups.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Packet Message Messages Groups
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_groups.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message List Group Encoding: Struct of 2 fields
  index, message_list_group_encoding = iex_iexoptions_marketdata_sbe_v1_04.message_list_group_encoding.dissect(buffer, index, packet, parent)

  -- Dependency element: Num In Group
  local num_in_group = buffer(index - 1, 1):uint()

  -- Repeating: Sequenced Packet Message Messages Group
  for sequenced_packet_message_messages_group_index = 1, num_in_group do
    index, sequenced_packet_message_messages_group = iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_group.dissect(buffer, index, packet, parent, sequenced_packet_message_messages_group_index)
  end

  return index
end

-- Dissect: Sequenced Packet Message Messages Groups
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_groups.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequenced_packet_message_messages_groups, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_groups.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_groups.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_groups.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Packet Message

iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message = {}

-- Calculate size of: Sequenced Packet Message
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message.size = function(buffer, offset)
  local index = 0

  index = index + iex_iexoptions_marketdata_sbe_v1_04.channel_id.size

  index = index + iex_iexoptions_marketdata_sbe_v1_04.sequence_number.size

  index = index + iex_iexoptions_marketdata_sbe_v1_04.sequence_time.size

  index = index + iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_groups.size(buffer, offset + index)

  return index
end

-- Display: Sequenced Packet Message
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Packet Message
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: ChannelId
  index, channel_id = iex_iexoptions_marketdata_sbe_v1_04.channel_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: SequenceNumber
  index, sequence_number = iex_iexoptions_marketdata_sbe_v1_04.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequence Time: EpochNanos
  index, sequence_time = iex_iexoptions_marketdata_sbe_v1_04.sequence_time.dissect(buffer, index, packet, parent)

  -- Sequenced Packet Message Messages Groups: Struct of 2 fields
  index, sequenced_packet_message_messages_groups = iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message_messages_groups.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Packet Message
iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sequenced_packet_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Heartbeat Message

iex_iexoptions_marketdata_sbe_v1_04.heartbeat_message = {}

-- Size: Heartbeat Message
iex_iexoptions_marketdata_sbe_v1_04.heartbeat_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.channel_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.sequence_number.size

-- Display: Heartbeat Message
iex_iexoptions_marketdata_sbe_v1_04.heartbeat_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Heartbeat Message
iex_iexoptions_marketdata_sbe_v1_04.heartbeat_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Id: ChannelId
  index, channel_id = iex_iexoptions_marketdata_sbe_v1_04.channel_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: SequenceNumber
  index, sequence_number = iex_iexoptions_marketdata_sbe_v1_04.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Heartbeat Message
iex_iexoptions_marketdata_sbe_v1_04.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.heartbeat_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.heartbeat_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.heartbeat_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.heartbeat_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tops Trade Break Message

iex_iexoptions_marketdata_sbe_v1_04.tops_trade_break_message = {}

-- Size: Tops Trade Break Message
iex_iexoptions_marketdata_sbe_v1_04.tops_trade_break_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trade_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trade_condition.size

-- Display: Tops Trade Break Message
iex_iexoptions_marketdata_sbe_v1_04.tops_trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tops Trade Break Message
iex_iexoptions_marketdata_sbe_v1_04.tops_trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = iex_iexoptions_marketdata_sbe_v1_04.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: char
  index, trade_condition = iex_iexoptions_marketdata_sbe_v1_04.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tops Trade Break Message
iex_iexoptions_marketdata_sbe_v1_04.tops_trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.tops_trade_break_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.tops_trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.tops_trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.tops_trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Correction Message

iex_iexoptions_marketdata_sbe_v1_04.trade_correction_message = {}

-- Size: Trade Correction Message
iex_iexoptions_marketdata_sbe_v1_04.trade_correction_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.original_trade_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trade_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.contracts.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trade_condition.size

-- Display: Trade Correction Message
iex_iexoptions_marketdata_sbe_v1_04.trade_correction_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Correction Message
iex_iexoptions_marketdata_sbe_v1_04.trade_correction_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Original Trade Id: TradeId
  index, original_trade_id = iex_iexoptions_marketdata_sbe_v1_04.original_trade_id.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = iex_iexoptions_marketdata_sbe_v1_04.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Price8
  index, price = iex_iexoptions_marketdata_sbe_v1_04.price.dissect(buffer, index, packet, parent)

  -- Contracts: Quantity
  index, contracts = iex_iexoptions_marketdata_sbe_v1_04.contracts.dissect(buffer, index, packet, parent)

  -- Trade Condition: char
  index, trade_condition = iex_iexoptions_marketdata_sbe_v1_04.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Correction Message
iex_iexoptions_marketdata_sbe_v1_04.trade_correction_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trade_correction_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.trade_correction_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.trade_correction_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.trade_correction_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message

iex_iexoptions_marketdata_sbe_v1_04.trade_message = {}

-- Size: Trade Message
iex_iexoptions_marketdata_sbe_v1_04.trade_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trade_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.contracts.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trade_condition.size

-- Display: Trade Message
iex_iexoptions_marketdata_sbe_v1_04.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
iex_iexoptions_marketdata_sbe_v1_04.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = iex_iexoptions_marketdata_sbe_v1_04.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Price8
  index, price = iex_iexoptions_marketdata_sbe_v1_04.price.dissect(buffer, index, packet, parent)

  -- Contracts: Quantity
  index, contracts = iex_iexoptions_marketdata_sbe_v1_04.contracts.dissect(buffer, index, packet, parent)

  -- Trade Condition: char
  index, trade_condition = iex_iexoptions_marketdata_sbe_v1_04.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
iex_iexoptions_marketdata_sbe_v1_04.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trade_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Update Customer Interest Message

iex_iexoptions_marketdata_sbe_v1_04.quote_update_customer_interest_message = {}

-- Size: Quote Update Customer Interest Message
iex_iexoptions_marketdata_sbe_v1_04.quote_update_customer_interest_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.bid_size.size + 
  iex_iexoptions_marketdata_sbe_v1_04.bid_customer_size.size + 
  iex_iexoptions_marketdata_sbe_v1_04.bid_price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.ask_size.size + 
  iex_iexoptions_marketdata_sbe_v1_04.ask_customer_size.size + 
  iex_iexoptions_marketdata_sbe_v1_04.ask_price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.status_status_type.size

-- Display: Quote Update Customer Interest Message
iex_iexoptions_marketdata_sbe_v1_04.quote_update_customer_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Customer Interest Message
iex_iexoptions_marketdata_sbe_v1_04.quote_update_customer_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Size: Quantity
  index, bid_size = iex_iexoptions_marketdata_sbe_v1_04.bid_size.dissect(buffer, index, packet, parent)

  -- Bid Customer Size: Quantity
  index, bid_customer_size = iex_iexoptions_marketdata_sbe_v1_04.bid_customer_size.dissect(buffer, index, packet, parent)

  -- Bid Price: Price8
  index, bid_price = iex_iexoptions_marketdata_sbe_v1_04.bid_price.dissect(buffer, index, packet, parent)

  -- Ask Size: Quantity
  index, ask_size = iex_iexoptions_marketdata_sbe_v1_04.ask_size.dissect(buffer, index, packet, parent)

  -- Ask Customer Size: Quantity
  index, ask_customer_size = iex_iexoptions_marketdata_sbe_v1_04.ask_customer_size.dissect(buffer, index, packet, parent)

  -- Ask Price: Price8
  index, ask_price = iex_iexoptions_marketdata_sbe_v1_04.ask_price.dissect(buffer, index, packet, parent)

  -- Status Status Type: StatusType
  index, status_status_type = iex_iexoptions_marketdata_sbe_v1_04.status_status_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Update Customer Interest Message
iex_iexoptions_marketdata_sbe_v1_04.quote_update_customer_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.quote_update_customer_interest_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.quote_update_customer_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.quote_update_customer_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.quote_update_customer_interest_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Update No Customer Interest Message

iex_iexoptions_marketdata_sbe_v1_04.quote_update_no_customer_interest_message = {}

-- Size: Quote Update No Customer Interest Message
iex_iexoptions_marketdata_sbe_v1_04.quote_update_no_customer_interest_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.bid_size.size + 
  iex_iexoptions_marketdata_sbe_v1_04.bid_price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.ask_size.size + 
  iex_iexoptions_marketdata_sbe_v1_04.ask_price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.status_status_type.size

-- Display: Quote Update No Customer Interest Message
iex_iexoptions_marketdata_sbe_v1_04.quote_update_no_customer_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update No Customer Interest Message
iex_iexoptions_marketdata_sbe_v1_04.quote_update_no_customer_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Size: Quantity
  index, bid_size = iex_iexoptions_marketdata_sbe_v1_04.bid_size.dissect(buffer, index, packet, parent)

  -- Bid Price: Price8
  index, bid_price = iex_iexoptions_marketdata_sbe_v1_04.bid_price.dissect(buffer, index, packet, parent)

  -- Ask Size: Quantity
  index, ask_size = iex_iexoptions_marketdata_sbe_v1_04.ask_size.dissect(buffer, index, packet, parent)

  -- Ask Price: Price8
  index, ask_price = iex_iexoptions_marketdata_sbe_v1_04.ask_price.dissect(buffer, index, packet, parent)

  -- Status Status Type: StatusType
  index, status_status_type = iex_iexoptions_marketdata_sbe_v1_04.status_status_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Update No Customer Interest Message
iex_iexoptions_marketdata_sbe_v1_04.quote_update_no_customer_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.quote_update_no_customer_interest_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.quote_update_no_customer_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.quote_update_no_customer_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.quote_update_no_customer_interest_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Deep Trade Break Message

iex_iexoptions_marketdata_sbe_v1_04.deep_trade_break_message = {}

-- Size: Deep Trade Break Message
iex_iexoptions_marketdata_sbe_v1_04.deep_trade_break_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trade_id.size

-- Display: Deep Trade Break Message
iex_iexoptions_marketdata_sbe_v1_04.deep_trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Deep Trade Break Message
iex_iexoptions_marketdata_sbe_v1_04.deep_trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = iex_iexoptions_marketdata_sbe_v1_04.trade_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Deep Trade Break Message
iex_iexoptions_marketdata_sbe_v1_04.deep_trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.deep_trade_break_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.deep_trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.deep_trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.deep_trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Execution Message

iex_iexoptions_marketdata_sbe_v1_04.order_execution_message = {}

-- Size: Order Execution Message
iex_iexoptions_marketdata_sbe_v1_04.order_execution_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.order_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trade_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.executed_contracts.size + 
  iex_iexoptions_marketdata_sbe_v1_04.remaining_contracts.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trade_condition.size

-- Display: Order Execution Message
iex_iexoptions_marketdata_sbe_v1_04.order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Execution Message
iex_iexoptions_marketdata_sbe_v1_04.order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_marketdata_sbe_v1_04.order_id.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = iex_iexoptions_marketdata_sbe_v1_04.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Price8
  index, price = iex_iexoptions_marketdata_sbe_v1_04.price.dissect(buffer, index, packet, parent)

  -- Executed Contracts: Quantity
  index, executed_contracts = iex_iexoptions_marketdata_sbe_v1_04.executed_contracts.dissect(buffer, index, packet, parent)

  -- Remaining Contracts: Quantity
  index, remaining_contracts = iex_iexoptions_marketdata_sbe_v1_04.remaining_contracts.dissect(buffer, index, packet, parent)

  -- Trade Condition: char
  index, trade_condition = iex_iexoptions_marketdata_sbe_v1_04.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Execution Message
iex_iexoptions_marketdata_sbe_v1_04.order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.order_execution_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message

iex_iexoptions_marketdata_sbe_v1_04.delete_order_message = {}

-- Size: Delete Order Message
iex_iexoptions_marketdata_sbe_v1_04.delete_order_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.order_id.size

-- Display: Delete Order Message
iex_iexoptions_marketdata_sbe_v1_04.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
iex_iexoptions_marketdata_sbe_v1_04.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_marketdata_sbe_v1_04.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
iex_iexoptions_marketdata_sbe_v1_04.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.delete_order_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Message

iex_iexoptions_marketdata_sbe_v1_04.modify_order_message = {}

-- Size: Modify Order Message
iex_iexoptions_marketdata_sbe_v1_04.modify_order_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.order_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.contracts.size + 
  iex_iexoptions_marketdata_sbe_v1_04.mod_flag.size

-- Display: Modify Order Message
iex_iexoptions_marketdata_sbe_v1_04.modify_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Message
iex_iexoptions_marketdata_sbe_v1_04.modify_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_marketdata_sbe_v1_04.order_id.dissect(buffer, index, packet, parent)

  -- Price: Price8
  index, price = iex_iexoptions_marketdata_sbe_v1_04.price.dissect(buffer, index, packet, parent)

  -- Contracts: Quantity
  index, contracts = iex_iexoptions_marketdata_sbe_v1_04.contracts.dissect(buffer, index, packet, parent)

  -- Mod Flag: ModFlagType
  index, mod_flag = iex_iexoptions_marketdata_sbe_v1_04.mod_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Message
iex_iexoptions_marketdata_sbe_v1_04.modify_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.modify_order_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.modify_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.modify_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.modify_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Customer Message

iex_iexoptions_marketdata_sbe_v1_04.add_order_customer_message = {}

-- Size: Add Order Customer Message
iex_iexoptions_marketdata_sbe_v1_04.add_order_customer_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.order_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.side.size + 
  iex_iexoptions_marketdata_sbe_v1_04.price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.contracts.size + 
  iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.size

-- Display: Add Order Customer Message
iex_iexoptions_marketdata_sbe_v1_04.add_order_customer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Customer Message
iex_iexoptions_marketdata_sbe_v1_04.add_order_customer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_marketdata_sbe_v1_04.order_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = iex_iexoptions_marketdata_sbe_v1_04.side.dissect(buffer, index, packet, parent)

  -- Price: Price8
  index, price = iex_iexoptions_marketdata_sbe_v1_04.price.dissect(buffer, index, packet, parent)

  -- Contracts: Quantity
  index, contracts = iex_iexoptions_marketdata_sbe_v1_04.contracts.dissect(buffer, index, packet, parent)

  -- Customer Indicator: CustIndType
  index, customer_indicator = iex_iexoptions_marketdata_sbe_v1_04.customer_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Customer Message
iex_iexoptions_marketdata_sbe_v1_04.add_order_customer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.add_order_customer_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.add_order_customer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.add_order_customer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.add_order_customer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Non Customer Message

iex_iexoptions_marketdata_sbe_v1_04.add_order_non_customer_message = {}

-- Size: Add Order Non Customer Message
iex_iexoptions_marketdata_sbe_v1_04.add_order_non_customer_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.order_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.side.size + 
  iex_iexoptions_marketdata_sbe_v1_04.price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.contracts.size

-- Display: Add Order Non Customer Message
iex_iexoptions_marketdata_sbe_v1_04.add_order_non_customer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Non Customer Message
iex_iexoptions_marketdata_sbe_v1_04.add_order_non_customer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Order Id: OrderId
  index, order_id = iex_iexoptions_marketdata_sbe_v1_04.order_id.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = iex_iexoptions_marketdata_sbe_v1_04.side.dissect(buffer, index, packet, parent)

  -- Price: Price8
  index, price = iex_iexoptions_marketdata_sbe_v1_04.price.dissect(buffer, index, packet, parent)

  -- Contracts: Quantity
  index, contracts = iex_iexoptions_marketdata_sbe_v1_04.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Non Customer Message
iex_iexoptions_marketdata_sbe_v1_04.add_order_non_customer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.add_order_non_customer_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.add_order_non_customer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.add_order_non_customer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.add_order_non_customer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Liquidity Event Cancel Message

iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_cancel_message = {}

-- Size: Liquidity Event Cancel Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_cancel_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.event_id.size

-- Display: Liquidity Event Cancel Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Event Cancel Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Event Id: EventId
  index, event_id = iex_iexoptions_marketdata_sbe_v1_04.event_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Event Cancel Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.liquidity_event_cancel_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Liquidity Event Execution Message

iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_execution_message = {}

-- Size: Liquidity Event Execution Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_execution_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.event_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trade_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.contracts.size

-- Display: Liquidity Event Execution Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Event Execution Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Event Id: EventId
  index, event_id = iex_iexoptions_marketdata_sbe_v1_04.event_id.dissect(buffer, index, packet, parent)

  -- Trade Id: TradeId
  index, trade_id = iex_iexoptions_marketdata_sbe_v1_04.trade_id.dissect(buffer, index, packet, parent)

  -- Price: Price8
  index, price = iex_iexoptions_marketdata_sbe_v1_04.price.dissect(buffer, index, packet, parent)

  -- Contracts: Quantity
  index, contracts = iex_iexoptions_marketdata_sbe_v1_04.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Event Execution Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.liquidity_event_execution_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Liquidity Event Notification Message

iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_notification_message = {}

-- Size: Liquidity Event Notification Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_notification_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.event_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.size + 
  iex_iexoptions_marketdata_sbe_v1_04.side.size + 
  iex_iexoptions_marketdata_sbe_v1_04.price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.contracts.size + 
  iex_iexoptions_marketdata_sbe_v1_04.capacity.size + 
  iex_iexoptions_marketdata_sbe_v1_04.participant_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.event_end_offset.size

-- Display: Liquidity Event Notification Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Liquidity Event Notification Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Event Id: EventId
  index, event_id = iex_iexoptions_marketdata_sbe_v1_04.event_id.dissect(buffer, index, packet, parent)

  -- Liquidity Event Type: LiquidityEventType
  index, liquidity_event_type = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_type.dissect(buffer, index, packet, parent)

  -- Side: SideType
  index, side = iex_iexoptions_marketdata_sbe_v1_04.side.dissect(buffer, index, packet, parent)

  -- Price: Price8
  index, price = iex_iexoptions_marketdata_sbe_v1_04.price.dissect(buffer, index, packet, parent)

  -- Contracts: Quantity
  index, contracts = iex_iexoptions_marketdata_sbe_v1_04.contracts.dissect(buffer, index, packet, parent)

  -- Capacity: CapacityType
  index, capacity = iex_iexoptions_marketdata_sbe_v1_04.capacity.dissect(buffer, index, packet, parent)

  -- Participant Id: String4
  index, participant_id = iex_iexoptions_marketdata_sbe_v1_04.participant_id.dissect(buffer, index, packet, parent)

  -- Event End Offset: TimeOffset
  index, event_end_offset = iex_iexoptions_marketdata_sbe_v1_04.event_end_offset.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Liquidity Event Notification Message
iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.liquidity_event_notification_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Auction Width Update Message

iex_iexoptions_marketdata_sbe_v1_04.options_auction_width_update_message = {}

-- Size: Options Auction Width Update Message
iex_iexoptions_marketdata_sbe_v1_04.options_auction_width_update_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.underlying_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.quote_relief_multiplier.size

-- Display: Options Auction Width Update Message
iex_iexoptions_marketdata_sbe_v1_04.options_auction_width_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Auction Width Update Message
iex_iexoptions_marketdata_sbe_v1_04.options_auction_width_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Underlying Id: UnderlyingId
  index, underlying_id = iex_iexoptions_marketdata_sbe_v1_04.underlying_id.dissect(buffer, index, packet, parent)

  -- Quote Relief Multiplier: uint8
  index, quote_relief_multiplier = iex_iexoptions_marketdata_sbe_v1_04.quote_relief_multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Auction Width Update Message
iex_iexoptions_marketdata_sbe_v1_04.options_auction_width_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.options_auction_width_update_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.options_auction_width_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.options_auction_width_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.options_auction_width_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Auction Summary Message

iex_iexoptions_marketdata_sbe_v1_04.options_auction_summary_message = {}

-- Size: Options Auction Summary Message
iex_iexoptions_marketdata_sbe_v1_04.options_auction_summary_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.size + 
  iex_iexoptions_marketdata_sbe_v1_04.price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.contracts.size

-- Display: Options Auction Summary Message
iex_iexoptions_marketdata_sbe_v1_04.options_auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Auction Summary Message
iex_iexoptions_marketdata_sbe_v1_04.options_auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Auction Summary Type: AuctionType
  index, auction_summary_type = iex_iexoptions_marketdata_sbe_v1_04.auction_summary_type.dissect(buffer, index, packet, parent)

  -- Price: Price8
  index, price = iex_iexoptions_marketdata_sbe_v1_04.price.dissect(buffer, index, packet, parent)

  -- Contracts: Quantity
  index, contracts = iex_iexoptions_marketdata_sbe_v1_04.contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Auction Summary Message
iex_iexoptions_marketdata_sbe_v1_04.options_auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.options_auction_summary_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.options_auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.options_auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.options_auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message

iex_iexoptions_marketdata_sbe_v1_04.trading_status_message = {}

-- Size: Trading Status Message
iex_iexoptions_marketdata_sbe_v1_04.trading_status_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trading_status.size

-- Display: Trading Status Message
iex_iexoptions_marketdata_sbe_v1_04.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
iex_iexoptions_marketdata_sbe_v1_04.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Trading Status: TradingStatusType
  index, trading_status = iex_iexoptions_marketdata_sbe_v1_04.trading_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Status Message
iex_iexoptions_marketdata_sbe_v1_04.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.trading_status_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Instrument Clear Message

iex_iexoptions_marketdata_sbe_v1_04.instrument_clear_message = {}

-- Size: Instrument Clear Message
iex_iexoptions_marketdata_sbe_v1_04.instrument_clear_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size

-- Display: Instrument Clear Message
iex_iexoptions_marketdata_sbe_v1_04.instrument_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Clear Message
iex_iexoptions_marketdata_sbe_v1_04.instrument_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Clear Message
iex_iexoptions_marketdata_sbe_v1_04.instrument_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.instrument_clear_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.instrument_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.instrument_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.instrument_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol Mapping Message

iex_iexoptions_marketdata_sbe_v1_04.symbol_mapping_message = {}

-- Size: Symbol Mapping Message
iex_iexoptions_marketdata_sbe_v1_04.symbol_mapping_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.instrument_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.osi_symbol.size + 
  iex_iexoptions_marketdata_sbe_v1_04.trading_ring.size + 
  iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.size + 
  iex_iexoptions_marketdata_sbe_v1_04.underlying_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.maturity_date.size + 
  iex_iexoptions_marketdata_sbe_v1_04.option_type.size + 
  iex_iexoptions_marketdata_sbe_v1_04.strike_price.size + 
  iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.size

-- Display: Symbol Mapping Message
iex_iexoptions_marketdata_sbe_v1_04.symbol_mapping_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Mapping Message
iex_iexoptions_marketdata_sbe_v1_04.symbol_mapping_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Instrument Id: InstrumentId
  index, instrument_id = iex_iexoptions_marketdata_sbe_v1_04.instrument_id.dissect(buffer, index, packet, parent)

  -- Osi Symbol: String32
  index, osi_symbol = iex_iexoptions_marketdata_sbe_v1_04.osi_symbol.dissect(buffer, index, packet, parent)

  -- Trading Ring: int8
  index, trading_ring = iex_iexoptions_marketdata_sbe_v1_04.trading_ring.dissect(buffer, index, packet, parent)

  -- Closing Only Series: BooleanType
  index, closing_only_series = iex_iexoptions_marketdata_sbe_v1_04.closing_only_series.dissect(buffer, index, packet, parent)

  -- Underlying Id: UnderlyingId
  index, underlying_id = iex_iexoptions_marketdata_sbe_v1_04.underlying_id.dissect(buffer, index, packet, parent)

  -- Maturity Date: String8
  index, maturity_date = iex_iexoptions_marketdata_sbe_v1_04.maturity_date.dissect(buffer, index, packet, parent)

  -- Option Type: OptionType
  index, option_type = iex_iexoptions_marketdata_sbe_v1_04.option_type.dissect(buffer, index, packet, parent)

  -- Strike Price: Price8
  index, strike_price = iex_iexoptions_marketdata_sbe_v1_04.strike_price.dissect(buffer, index, packet, parent)

  -- Orp Enablement: ORPType
  index, orp_enablement = iex_iexoptions_marketdata_sbe_v1_04.orp_enablement.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Mapping Message
iex_iexoptions_marketdata_sbe_v1_04.symbol_mapping_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.symbol_mapping_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.symbol_mapping_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.symbol_mapping_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.symbol_mapping_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Ref Data Message

iex_iexoptions_marketdata_sbe_v1_04.underlying_ref_data_message = {}

-- Size: Underlying Ref Data Message
iex_iexoptions_marketdata_sbe_v1_04.underlying_ref_data_message.size =
  iex_iexoptions_marketdata_sbe_v1_04.time.size + 
  iex_iexoptions_marketdata_sbe_v1_04.underlying_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.underlying_symbol.size + 
  iex_iexoptions_marketdata_sbe_v1_04.exchange_code.size + 
  iex_iexoptions_marketdata_sbe_v1_04.mpv_group.size + 
  iex_iexoptions_marketdata_sbe_v1_04.close_indicator.size

-- Display: Underlying Ref Data Message
iex_iexoptions_marketdata_sbe_v1_04.underlying_ref_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Ref Data Message
iex_iexoptions_marketdata_sbe_v1_04.underlying_ref_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: EpochNanos
  index, time = iex_iexoptions_marketdata_sbe_v1_04.time.dissect(buffer, index, packet, parent)

  -- Underlying Id: UnderlyingId
  index, underlying_id = iex_iexoptions_marketdata_sbe_v1_04.underlying_id.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: UnderlyingSymbol
  index, underlying_symbol = iex_iexoptions_marketdata_sbe_v1_04.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Exchange Code: ExchangeCode
  index, exchange_code = iex_iexoptions_marketdata_sbe_v1_04.exchange_code.dissect(buffer, index, packet, parent)

  -- Mpv Group: MPVType
  index, mpv_group = iex_iexoptions_marketdata_sbe_v1_04.mpv_group.dissect(buffer, index, packet, parent)

  -- Close Indicator: CloseIndicatorType
  index, close_indicator = iex_iexoptions_marketdata_sbe_v1_04.close_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Underlying Ref Data Message
iex_iexoptions_marketdata_sbe_v1_04.underlying_ref_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.underlying_ref_data_message, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.underlying_ref_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.underlying_ref_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.underlying_ref_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

iex_iexoptions_marketdata_sbe_v1_04.payload = {}

-- Dispatch: Payload
iex_iexoptions_marketdata_sbe_v1_04.payload.dispatch = {
  [1] = iex_iexoptions_marketdata_sbe_v1_04.underlying_ref_data_message.dissect,
  [2] = iex_iexoptions_marketdata_sbe_v1_04.symbol_mapping_message.dissect,
  [3] = iex_iexoptions_marketdata_sbe_v1_04.instrument_clear_message.dissect,
  [4] = iex_iexoptions_marketdata_sbe_v1_04.trading_status_message.dissect,
  [5] = iex_iexoptions_marketdata_sbe_v1_04.options_auction_summary_message.dissect,
  [6] = iex_iexoptions_marketdata_sbe_v1_04.options_auction_width_update_message.dissect,
  [7] = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_notification_message.dissect,
  [8] = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_execution_message.dissect,
  [9] = iex_iexoptions_marketdata_sbe_v1_04.liquidity_event_cancel_message.dissect,
  [100] = iex_iexoptions_marketdata_sbe_v1_04.add_order_non_customer_message.dissect,
  [101] = iex_iexoptions_marketdata_sbe_v1_04.add_order_customer_message.dissect,
  [102] = iex_iexoptions_marketdata_sbe_v1_04.modify_order_message.dissect,
  [103] = iex_iexoptions_marketdata_sbe_v1_04.delete_order_message.dissect,
  [104] = iex_iexoptions_marketdata_sbe_v1_04.order_execution_message.dissect,
  [105] = iex_iexoptions_marketdata_sbe_v1_04.deep_trade_break_message.dissect,
  [200] = iex_iexoptions_marketdata_sbe_v1_04.quote_update_no_customer_interest_message.dissect,
  [201] = iex_iexoptions_marketdata_sbe_v1_04.quote_update_customer_interest_message.dissect,
  [202] = iex_iexoptions_marketdata_sbe_v1_04.trade_message.dissect,
  [203] = iex_iexoptions_marketdata_sbe_v1_04.trade_correction_message.dissect,
  [204] = iex_iexoptions_marketdata_sbe_v1_04.tops_trade_break_message.dissect,
  [300] = iex_iexoptions_marketdata_sbe_v1_04.heartbeat_message.dissect,
  [301] = iex_iexoptions_marketdata_sbe_v1_04.sequenced_packet_message.dissect,
  [302] = iex_iexoptions_marketdata_sbe_v1_04.session_shutdown_message.dissect,
  [303] = iex_iexoptions_marketdata_sbe_v1_04.sequence_number_reset_message.dissect,
  [400] = iex_iexoptions_marketdata_sbe_v1_04.server_heartbeat_message.dissect,
  [401] = iex_iexoptions_marketdata_sbe_v1_04.client_heartbeat_message.dissect,
  [402] = iex_iexoptions_marketdata_sbe_v1_04.retransmission_request_message.dissect,
  [403] = iex_iexoptions_marketdata_sbe_v1_04.retransmission_response_message.dissect,
  [601] = iex_iexoptions_marketdata_sbe_v1_04.snapshot_header_message.dissect,
}

-- Dissect: Payload
iex_iexoptions_marketdata_sbe_v1_04.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = iex_iexoptions_marketdata_sbe_v1_04.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Iex Options Sbe message header — message identifiers and length of message root

iex_iexoptions_marketdata_sbe_v1_04.message_header = {}

-- Size: Message Header
iex_iexoptions_marketdata_sbe_v1_04.message_header.size =
  iex_iexoptions_marketdata_sbe_v1_04.block_length.size + 
  iex_iexoptions_marketdata_sbe_v1_04.template_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.schema_id.size + 
  iex_iexoptions_marketdata_sbe_v1_04.version.size

-- Display: Message Header
iex_iexoptions_marketdata_sbe_v1_04.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
iex_iexoptions_marketdata_sbe_v1_04.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Block Length: uint16
  index, block_length = iex_iexoptions_marketdata_sbe_v1_04.block_length.dissect(buffer, index, packet, parent)

  -- Template Id: uint16
  index, template_id = iex_iexoptions_marketdata_sbe_v1_04.template_id.dissect(buffer, index, packet, parent)

  -- Schema Id: uint16
  index, schema_id = iex_iexoptions_marketdata_sbe_v1_04.schema_id.dissect(buffer, index, packet, parent)

  -- Version: uint16
  index, version = iex_iexoptions_marketdata_sbe_v1_04.version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
iex_iexoptions_marketdata_sbe_v1_04.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.message_header, buffer(offset, 0))
    local index = iex_iexoptions_marketdata_sbe_v1_04.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = iex_iexoptions_marketdata_sbe_v1_04.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return iex_iexoptions_marketdata_sbe_v1_04.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sbe Message: Iex Options length-framed Sbe Message

iex_iexoptions_marketdata_sbe_v1_04.sbe_message = {}

-- Display: Sbe Message
iex_iexoptions_marketdata_sbe_v1_04.sbe_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sbe Message
iex_iexoptions_marketdata_sbe_v1_04.sbe_message.fields = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset

  -- Packet Length: uint16
  index, packet_length = iex_iexoptions_marketdata_sbe_v1_04.packet_length.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 4 fields
  index, message_header = iex_iexoptions_marketdata_sbe_v1_04.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 2):le_uint()

  -- Payload: Runtime Type with 29 branches
  index = iex_iexoptions_marketdata_sbe_v1_04.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Sbe Message
iex_iexoptions_marketdata_sbe_v1_04.sbe_message.dissect = function(buffer, offset, packet, parent, size_of_sbe_message)
  local index = offset + size_of_sbe_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04.fields.sbe_message, buffer(offset, 0))
    local decoded, failure = pcall(iex_iexoptions_marketdata_sbe_v1_04.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexoptions_marketdata_sbe_v1_04.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexoptions_marketdata_sbe_v1_04.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end
    tree.set_len(parent, size_of_sbe_message)
    local display = iex_iexoptions_marketdata_sbe_v1_04.sbe_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(iex_iexoptions_marketdata_sbe_v1_04.sbe_message.fields, bounded, offset, packet, parent, size_of_sbe_message)
    if not decoded then
      undecoded(failure, parent, omi_iex_iexoptions_marketdata_sbe_v1_04.experts.undecoded, "Sbe Message does not decode within its "..size_of_sbe_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_iex_iexoptions_marketdata_sbe_v1_04.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sbe Message reads "..(failure - offset).." of its "..size_of_sbe_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet: Iex Options Market Data Udp Packet

iex_iexoptions_marketdata_sbe_v1_04.packet = {}

-- Verify required size of Udp packet
iex_iexoptions_marketdata_sbe_v1_04.packet.requiredsize = function(buffer)
  return buffer:len() >= iex_iexoptions_marketdata_sbe_v1_04.packet_length.size + iex_iexoptions_marketdata_sbe_v1_04.message_header.size
end

-- Dissect Packet
iex_iexoptions_marketdata_sbe_v1_04.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Sbe Message
  local end_of_payload = buffer:len()

  -- Sbe Message: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_iex_iexoptions_marketdata_sbe_v1_04.experts.undecoded, "Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Packet Length
    local packet_length = buffer(index, 2):le_uint()

    -- Runtime Size Of: Sbe Message
    local size_of_sbe_message = packet_length - 2

    -- Stop where the size cannot hold what it is read from
    if size_of_sbe_message < 2 then
      parent:add_proto_expert_info(omi_iex_iexoptions_marketdata_sbe_v1_04.experts.packet_length_too_small, "Sbe Message of "..size_of_sbe_message.." bytes ends inside its Packet Length")
      break
    end

    -- Sbe Message: Struct of 3 fields
    index, sbe_message = iex_iexoptions_marketdata_sbe_v1_04.sbe_message.dissect(buffer, index, packet, parent, size_of_sbe_message)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_iex_iexoptions_marketdata_sbe_v1_04.init()
end

-- Dissector for Iex IexOptions MarketData Sbe 1.04
function omi_iex_iexoptions_marketdata_sbe_v1_04.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_iex_iexoptions_marketdata_sbe_v1_04.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_iex_iexoptions_marketdata_sbe_v1_04, buffer(), omi_iex_iexoptions_marketdata_sbe_v1_04.description, "("..buffer:len().." Bytes)")
  return iex_iexoptions_marketdata_sbe_v1_04.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
iex_iexoptions_marketdata_sbe_v1_04.packet.fingerprint = function(buffer)
  if buffer:len() < 6 then
    return false
  end

  local template_id = buffer(4, 2):le_uint()

  -- Underlying Ref Data Message
  if template_id == 1 then
    return true
  end

  -- Symbol Mapping Message
  if template_id == 2 then
    return true
  end

  -- Instrument Clear Message
  if template_id == 3 then
    return true
  end

  -- Trading Status Message
  if template_id == 4 then
    return true
  end

  -- Options Auction Summary Message
  if template_id == 5 then
    return true
  end

  -- Options Auction Width Update Message
  if template_id == 6 then
    return true
  end

  -- Liquidity Event Notification Message
  if template_id == 7 then
    return true
  end

  -- Liquidity Event Execution Message
  if template_id == 8 then
    return true
  end

  -- Liquidity Event Cancel Message
  if template_id == 9 then
    return true
  end

  -- Add Order Non Customer Message
  if template_id == 100 then
    return true
  end

  -- Add Order Customer Message
  if template_id == 101 then
    return true
  end

  -- Modify Order Message
  if template_id == 102 then
    return true
  end

  -- Delete Order Message
  if template_id == 103 then
    return true
  end

  -- Order Execution Message
  if template_id == 104 then
    return true
  end

  -- Deep Trade Break Message
  if template_id == 105 then
    return true
  end

  -- Quote Update No Customer Interest Message
  if template_id == 200 then
    return true
  end

  -- Quote Update Customer Interest Message
  if template_id == 201 then
    return true
  end

  -- Trade Message
  if template_id == 202 then
    return true
  end

  -- Trade Correction Message
  if template_id == 203 then
    return true
  end

  -- Tops Trade Break Message
  if template_id == 204 then
    return true
  end

  -- Heartbeat Message
  if template_id == 300 then
    return true
  end

  -- Sequenced Packet Message
  if template_id == 301 then
    return true
  end

  -- Session Shutdown Message
  if template_id == 302 then
    return true
  end

  -- Sequence Number Reset Message
  if template_id == 303 then
    return true
  end

  -- Server Heartbeat Message
  if template_id == 400 then
    return true
  end

  -- Client Heartbeat Message
  if template_id == 401 then
    return true
  end

  -- Retransmission Request Message
  if template_id == 402 then
    return true
  end

  -- Retransmission Response Message
  if template_id == 403 then
    return true
  end

  -- Snapshot Header Message
  if template_id == 601 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Schema Id Field
iex_iexoptions_marketdata_sbe_v1_04.schema_id.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 6 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(6, 2):le_uint()

  if value == 10000 then
    return true
  end

  return false
end

-- Verify Version Field
iex_iexoptions_marketdata_sbe_v1_04.version.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 8 + 2 then
    return false
  end

  -- Attempt to read field
  local value = buffer(8, 2):le_uint()

  if value == 0 then
    return true
  end

  return false
end

-- Dissector Heuristic for Iex IexOptions MarketData Sbe 1.04 (Udp)
local function omi_iex_iexoptions_marketdata_sbe_v1_04_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not iex_iexoptions_marketdata_sbe_v1_04.packet.requiredsize(buffer) then return false end

  -- Verify Schema Id
  if not iex_iexoptions_marketdata_sbe_v1_04.schema_id.verify(buffer) then return false end

  -- Verify Version
  if not iex_iexoptions_marketdata_sbe_v1_04.version.verify(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not iex_iexoptions_marketdata_sbe_v1_04.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_iex_iexoptions_marketdata_sbe_v1_04
  omi_iex_iexoptions_marketdata_sbe_v1_04.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Iex IexOptions MarketData Sbe 1.04
omi_iex_iexoptions_marketdata_sbe_v1_04:register_heuristic("udp", omi_iex_iexoptions_marketdata_sbe_v1_04_udp_heuristic)

-- Register Iex IexOptions MarketData Sbe 1.04 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_iex_iexoptions_marketdata_sbe_v1_04)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Investors Exchange
--   Version: 1.04
--   Date: Friday, August 14, 2026
--   Specification: IEX Options Market Data Transport Protocol Specification.pdf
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
