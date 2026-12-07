-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- OtcMarkets LinkAts Multicast Link 4.13 Protocol
local omi_otcmarkets_linkats_multicast_link_v4_13 = Proto("Omi.OtcMarkets.LinkAts.Multicast.Link.v4.13", "OtcMarkets LinkAts Multicast Link 4.13")

-- Protocol table
local otcmarkets_linkats_multicast_link_v4_13 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- OtcMarkets LinkAts Multicast Link 4.13 Fields
omi_otcmarkets_linkats_multicast_link_v4_13.fields.accepts_fractional_trade_messages_flag = ProtoField.new("Accepts Fractional Trade Messages Flag", "otcmarkets.linkats.multicast.link.v4.13.acceptsfractionaltrademessagesflag", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Indicates whether or not the quoting participant accepts fractional size trade messages.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.adr_level = ProtoField.new("Adr Level", "otcmarkets.linkats.multicast.link.v4.13.adrlevel", ftypes.STRING, nil, nil, nil, "ADR level. Equity ADR/GDR only.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.adr_ratio = ProtoField.new("Adr Ratio", "otcmarkets.linkats.multicast.link.v4.13.adrratio", ftypes.DOUBLE, nil, nil, nil, "ADR ratio with 6 decimal places assumed. Equity ADR/GDR only.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_bid_wanted = ProtoField.new("Ask Bid Wanted", "otcmarkets.linkats.multicast.link.v4.13.askbidwanted", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_num_priced_mp = ProtoField.new("Ask Num Priced Mp", "otcmarkets.linkats.multicast.link.v4.13.asknumpricedmp", ftypes.UINT8, nil, nil, nil, "Number of market participants at the ask inside price level.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_price = ProtoField.new("Ask Price", "otcmarkets.linkats.multicast.link.v4.13.askprice", ftypes.DOUBLE, nil, nil, nil, "Ask price, 6 decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_priced = ProtoField.new("Ask Priced", "otcmarkets.linkats.multicast.link.v4.13.askpriced", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_qap = ProtoField.new("Ask Qap", "otcmarkets.linkats.multicast.link.v4.13.askqap", ftypes.INT8, nil, nil, nil, "Specifies the access fee or rebate for the offer. Positive values (1 to 30) indicate a rebate, negative values (-1 to -30) indicate an access fee, and 0 indicates no rebate or access fee.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_size_unsigned_integer_4 = ProtoField.new("Ask Size Unsigned Integer 4", "otcmarkets.linkats.multicast.link.v4.13.asksizeunsignedinteger4", ftypes.UINT32, nil, nil, nil, "Number of shares on the ask.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_size_unsigned_integer_8 = ProtoField.new("Ask Size Unsigned Integer 8", "otcmarkets.linkats.multicast.link.v4.13.asksizeunsignedinteger8", ftypes.DOUBLE, nil, nil, nil, "Number of shares, 8 decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_time_milli_utc = ProtoField.new("Ask Time Milli", "otcmarkets.linkats.multicast.link.v4.13.asktimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_time_milli = ProtoField.new("Ask Time Milli", "otcmarkets.linkats.multicast.link.v4.13.asktimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_unsolicited = ProtoField.new("Ask Unsolicited", "otcmarkets.linkats.multicast.link.v4.13.askunsolicited", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.asset_class = ProtoField.new("Asset Class", "otcmarkets.linkats.multicast.link.v4.13.assetclass", ftypes.UINT8, nil, nil, nil, "Asset class of the security.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_ask_wanted = ProtoField.new("Bid Ask Wanted", "otcmarkets.linkats.multicast.link.v4.13.bidaskwanted", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_auto_ex = ProtoField.new("Bid Auto Ex", "otcmarkets.linkats.multicast.link.v4.13.bidautoex", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "If the AutoEx flag is set for the bid side, responses to OTC Link trade messages are immediate.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_num_priced_mp = ProtoField.new("Bid Num Priced Mp", "otcmarkets.linkats.multicast.link.v4.13.bidnumpricedmp", ftypes.UINT8, nil, nil, nil, "Number of market participants at the bid inside price level.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_price = ProtoField.new("Bid Price", "otcmarkets.linkats.multicast.link.v4.13.bidprice", ftypes.DOUBLE, nil, nil, nil, "Bid price, 6 decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_priced = ProtoField.new("Bid Priced", "otcmarkets.linkats.multicast.link.v4.13.bidpriced", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_qap = ProtoField.new("Bid Qap", "otcmarkets.linkats.multicast.link.v4.13.bidqap", ftypes.INT8, nil, nil, nil, "Specifies the access fee or rebate for the bid. Positive values (1 to 30) indicate a rebate, negative values (-1 to -30) indicate an access fee, and 0 indicates no rebate or access fee.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_size_unsigned_integer_4 = ProtoField.new("Bid Size Unsigned Integer 4", "otcmarkets.linkats.multicast.link.v4.13.bidsizeunsignedinteger4", ftypes.UINT32, nil, nil, nil, "Number of shares on the bid.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_size_unsigned_integer_8 = ProtoField.new("Bid Size Unsigned Integer 8", "otcmarkets.linkats.multicast.link.v4.13.bidsizeunsignedinteger8", ftypes.DOUBLE, nil, nil, nil, "Number of shares, 8 decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_time_milli_utc = ProtoField.new("Bid Time Milli", "otcmarkets.linkats.multicast.link.v4.13.bidtimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_time_milli = ProtoField.new("Bid Time Milli", "otcmarkets.linkats.multicast.link.v4.13.bidtimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_unsolicited = ProtoField.new("Bid Unsolicited", "otcmarkets.linkats.multicast.link.v4.13.bidunsolicited", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.callable = ProtoField.new("Callable", "otcmarkets.linkats.multicast.link.v4.13.callable", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Indicates if the security is callable")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.callable_date_milli_utc = ProtoField.new("Callable Date Milli", "otcmarkets.linkats.multicast.link.v4.13.callabledatemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Callable date in milliseconds since UTC epoch. Fixed income only.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.callable_date_milli = ProtoField.new("Callable Date Milli", "otcmarkets.linkats.multicast.link.v4.13.callabledatemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Callable date in milliseconds since UTC epoch. Fixed income only.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.caveat_emptor_warning = ProtoField.new("Caveat Emptor Warning", "otcmarkets.linkats.multicast.link.v4.13.caveatemptorwarning", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Indicates whether a Caveat Emptor warning has been applied.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.channel_seq_num = ProtoField.new("Channel Seq Num", "otcmarkets.linkats.multicast.link.v4.13.channelseqnum", ftypes.UINT32, nil, nil, nil, "Monotonically increasing message sequence number at the channel level.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.coupon = ProtoField.new("Coupon", "otcmarkets.linkats.multicast.link.v4.13.coupon", ftypes.DOUBLE, nil, nil, nil, "Coupon rate with 6 decimal places assumed. Fixed income only.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.cusip = ProtoField.new("Cusip", "otcmarkets.linkats.multicast.link.v4.13.cusip", ftypes.STRING, nil, nil, nil, "CUSIP identifier.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.deprecated_utf_85 = ProtoField.new("Deprecated Utf 85", "otcmarkets.linkats.multicast.link.v4.13.deprecatedutf85", ftypes.STRING, nil, nil, nil, "Deprecated field. Spaces will be sent in message.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.disclosure_status = ProtoField.new("Disclosure Status", "otcmarkets.linkats.multicast.link.v4.13.disclosurestatus", ftypes.UINT8, nil, nil, nil, "Current disclosure status of the issuer.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_quote_flags = ProtoField.new("Extended Quote Flags", "otcmarkets.linkats.multicast.link.v4.13.extendedquoteflags", ftypes.STRING, nil, nil, nil, "Extended Quote Information")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_security_flags = ProtoField.new("Extended Security Flags", "otcmarkets.linkats.multicast.link.v4.13.extendedsecurityflags", ftypes.STRING, nil, nil, nil, "notes security level attributes")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_trade_price = ProtoField.new("Extended Trade Price", "otcmarkets.linkats.multicast.link.v4.13.extendedtradeprice", ftypes.DOUBLE, nil, nil, nil, "Trade price. Eight decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_ask_price = ProtoField.new("Fractional Ask Price", "otcmarkets.linkats.multicast.link.v4.13.fractionalaskprice", ftypes.DOUBLE, nil, nil, nil, "Ask price, 6 decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_bid_price = ProtoField.new("Fractional Bid Price", "otcmarkets.linkats.multicast.link.v4.13.fractionalbidprice", ftypes.DOUBLE, nil, nil, nil, "Bid price, 6 decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_price = ProtoField.new("Fractional Price", "otcmarkets.linkats.multicast.link.v4.13.fractionalprice", ftypes.DOUBLE, nil, nil, nil, "Price with 6 decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.heartbeat = ProtoField.new("Heartbeat", "otcmarkets.linkats.multicast.link.v4.13.heartbeat", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "A Heartbeat is sent if no business level message has been published for more than a second")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_action = ProtoField.new("Inside Action", "otcmarkets.linkats.multicast.link.v4.13.insideaction", ftypes.UINT8, nil, nil, nil, "Inside action indicator (Add, Delete, Spin).")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_id = ProtoField.new("Inside Id", "otcmarkets.linkats.multicast.link.v4.13.insideid", ftypes.UINT32, nil, nil, nil, "Unique inside quote identifier.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_time_milli_utc = ProtoField.new("Inside Time Milli", "otcmarkets.linkats.multicast.link.v4.13.insidetimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_time_milli = ProtoField.new("Inside Time Milli", "otcmarkets.linkats.multicast.link.v4.13.insidetimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.investment_grade = ProtoField.new("Investment Grade", "otcmarkets.linkats.multicast.link.v4.13.investmentgrade", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Indicates if the security is investment grade")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.irregular = ProtoField.new("Irregular", "otcmarkets.linkats.multicast.link.v4.13.irregular", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Indicates irregular trade")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.issuer = ProtoField.new("Issuer", "otcmarkets.linkats.multicast.link.v4.13.issuer", ftypes.STRING)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.issuer_name = ProtoField.new("Issuer Name", "otcmarkets.linkats.multicast.link.v4.13.issuername", ftypes.STRING)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.issuer_size = ProtoField.new("Issuer Size", "otcmarkets.linkats.multicast.link.v4.13.issuersize", ftypes.UINT8, nil, nil, nil, "Size of the IssuerName field. If zero, IssuerName is not present.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.last_update_milli_utc = ProtoField.new("Last Update Milli", "otcmarkets.linkats.multicast.link.v4.13.lastupdatemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.last_update_milli = ProtoField.new("Last Update Milli", "otcmarkets.linkats.multicast.link.v4.13.lastupdatemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_close_utc = ProtoField.new("Market Close", "otcmarkets.linkats.multicast.link.v4.13.marketclose.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Anticipated market close time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_close = ProtoField.new("Market Close", "otcmarkets.linkats.multicast.link.v4.13.marketclose", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Anticipated market close time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_close_time_milli_utc = ProtoField.new("Market Close Time Milli", "otcmarkets.linkats.multicast.link.v4.13.marketclosetimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Market close time in milliseconds since UTC epoch midnight.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_close_time_milli = ProtoField.new("Market Close Time Milli", "otcmarkets.linkats.multicast.link.v4.13.marketclosetimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Market close time in milliseconds since UTC epoch midnight.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_msg_ct = ProtoField.new("Market Msg Ct", "otcmarkets.linkats.multicast.link.v4.13.marketmsgct", ftypes.UINT32, nil, nil, nil, "Total day message count.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_open_utc = ProtoField.new("Market Open", "otcmarkets.linkats.multicast.link.v4.13.marketopen.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Market open time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_open = ProtoField.new("Market Open", "otcmarkets.linkats.multicast.link.v4.13.marketopen", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Market open time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.maturity_date_milli_utc = ProtoField.new("Maturity Date Milli", "otcmarkets.linkats.multicast.link.v4.13.maturitydatemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Maturity date in milliseconds since UTC epoch. Fixed income only.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.maturity_date_milli = ProtoField.new("Maturity Date Milli", "otcmarkets.linkats.multicast.link.v4.13.maturitydatemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Maturity date in milliseconds since UTC epoch. Fixed income only.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_count = ProtoField.new("Message Count", "otcmarkets.linkats.multicast.link.v4.13.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages in packet")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_size = ProtoField.new("Message Size", "otcmarkets.linkats.multicast.link.v4.13.messagesize", ftypes.UINT16, nil, nil, nil, "Size of message in bytes")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_type = ProtoField.new("Message Type", "otcmarkets.linkats.multicast.link.v4.13.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.min_notional_value = ProtoField.new("Min Notional Value", "otcmarkets.linkats.multicast.link.v4.13.minnotionalvalue", ftypes.UINT32, nil, nil, nil, "Notional value below which quotes and trade messages cannot be entered.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.min_quote_size = ProtoField.new("Min Quote Size", "otcmarkets.linkats.multicast.link.v4.13.minquotesize", ftypes.UINT32, nil, nil, nil, "Minimum size that can be entered on a quote. Zero means any size can be entered, even fractions below 1.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.mpid = ProtoField.new("Mpid", "otcmarkets.linkats.multicast.link.v4.13.mpid", ftypes.STRING, nil, nil, nil, "Market Participant ID owning the quote (always 4 characters).")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.multiplier_flag = ProtoField.new("Multiplier Flag", "otcmarkets.linkats.multicast.link.v4.13.multiplierflag", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Indicates if multiplier applies to security quote.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.nms_conditional_quote = ProtoField.new("Nms Conditional Quote", "otcmarkets.linkats.multicast.link.v4.13.nmsconditionalquote", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "The displayed quote size is a round lot at least two times greater than the minimum round lot size and cannot be partially filled.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.num_priced_mp = ProtoField.new("Num Priced Mp", "otcmarkets.linkats.multicast.link.v4.13.numpricedmp", ftypes.UINT8, nil, nil, nil, "Number of market participants at the inside price level.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.offer_auto_ex = ProtoField.new("Offer Auto Ex", "otcmarkets.linkats.multicast.link.v4.13.offerautoex", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "If the AutoEx flag is set for the offer side, responses to OTC Link trade messages are immediate.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.otc_issuer_id = ProtoField.new("Otc Issuer Id", "otcmarkets.linkats.multicast.link.v4.13.otcissuerid", ftypes.UINT32, nil, nil, nil, "Unique OTC issuer identifier.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.otc_link_ecn_eligible = ProtoField.new("Otc Link Ecn Eligible", "otcmarkets.linkats.multicast.link.v4.13.otclinkecneligible", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "OTC Link ECN eligible.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.otc_link_messaging_disabled = ProtoField.new("Otc Link Messaging Disabled", "otcmarkets.linkats.multicast.link.v4.13.otclinkmessagingdisabled", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "OTC Link Messaging Disabled.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.packet_flag = ProtoField.new("Packet Flag", "otcmarkets.linkats.multicast.link.v4.13.packetflag", ftypes.STRING, nil, nil, nil, "Packet Flags")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.packet_milli = ProtoField.new("Packet Milli", "otcmarkets.linkats.multicast.link.v4.13.packetmilli", ftypes.UINT32, nil, nil, nil, "Milliseconds since local time midnight (EST/EDT)")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.packet_size = ProtoField.new("Packet Size", "otcmarkets.linkats.multicast.link.v4.13.packetsize", ftypes.UINT16, nil, nil, nil, "Size of packet in bytes")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.par_value = ProtoField.new("Par Value", "otcmarkets.linkats.multicast.link.v4.13.parvalue", ftypes.DOUBLE, nil, nil, nil, "Par value with 6 decimal places assumed. Zero indicates not available.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.price = ProtoField.new("Price", "otcmarkets.linkats.multicast.link.v4.13.price", ftypes.DOUBLE, nil, nil, nil, "Price with 6 decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.primary_market = ProtoField.new("Primary Market", "otcmarkets.linkats.multicast.link.v4.13.primarymarket", ftypes.STRING, nil, nil, nil, "Primary market or exchange where the security trades.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.proprietary_quote_eligible = ProtoField.new("Proprietary Quote Eligible", "otcmarkets.linkats.multicast.link.v4.13.proprietaryquoteeligible", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Security is eligible for proprietary quoting under SEC Rule 15c-211.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.qap = ProtoField.new("Qap", "otcmarkets.linkats.multicast.link.v4.13.qap", ftypes.INT8, nil, nil, nil, "Specifies the access fee or rebate for the bid/offer. Positive values (1 to 30) indicate a rebate, negative values (-1 to -30) indicate an access fee, and 0 indicates no rebate or access fee.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.qualified_institutional_buyers_only = ProtoField.new("Qualified Institutional Buyers Only", "otcmarkets.linkats.multicast.link.v4.13.qualifiedinstitutionalbuyersonly", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Indicates if the security is restricted to Qualified Institutional Buyers.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_action = ProtoField.new("Quote Action", "otcmarkets.linkats.multicast.link.v4.13.quoteaction", ftypes.UINT8, nil, nil, nil, "Quote action indicator.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_flags = ProtoField.new("Quote Flags", "otcmarkets.linkats.multicast.link.v4.13.quoteflags", ftypes.STRING, nil, nil, nil, "Quote Information")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_id = ProtoField.new("Quote Id", "otcmarkets.linkats.multicast.link.v4.13.quoteid", ftypes.UINT32, nil, nil, nil, "Unique Quote ID.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_reference_id = ProtoField.new("Quote Reference Id", "otcmarkets.linkats.multicast.link.v4.13.quotereferenceid", ftypes.UINT16, nil, nil, nil, "Numeric value (0 to 64,999) assigned by the quote owner for correlation purposes (FIX Tag 9670).")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_saturated = ProtoField.new("Quote Saturated", "otcmarkets.linkats.multicast.link.v4.13.quotesaturated", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Determines whether the quote should be considered for the inside price.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_time_milli_utc = ProtoField.new("Quote Time Milli", "otcmarkets.linkats.multicast.link.v4.13.quotetimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_time_milli = ProtoField.new("Quote Time Milli", "otcmarkets.linkats.multicast.link.v4.13.quotetimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.reference_price_action = ProtoField.new("Reference Price Action", "otcmarkets.linkats.multicast.link.v4.13.referencepriceaction", ftypes.UINT8, nil, nil, nil, "Action applied to the reference price. See ReferencePriceAction definition.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.reference_price_id = ProtoField.new("Reference Price Id", "otcmarkets.linkats.multicast.link.v4.13.referencepriceid", ftypes.UINT32, nil, nil, nil, "Unique reference price identifier.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.replay = ProtoField.new("Replay", "otcmarkets.linkats.multicast.link.v4.13.replay", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Packet contains replay messages")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.reporting_status = ProtoField.new("Reporting Status", "otcmarkets.linkats.multicast.link.v4.13.reportingstatus", ftypes.STRING, nil, nil, nil, "Reporting status of the issuer.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.reserved_2 = ProtoField.new("Reserved 2", "otcmarkets.linkats.multicast.link.v4.13.reserved2", ftypes.UINT16, nil, base.DEC, 0xC000, "Reserved")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.reserved_3 = ProtoField.new("Reserved 3", "otcmarkets.linkats.multicast.link.v4.13.reserved3", ftypes.UINT8, nil, base.DEC, 0xE0, "Reserved Extended Quote Flag Bits")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.reserved_4 = ProtoField.new("Reserved 4", "otcmarkets.linkats.multicast.link.v4.13.reserved4", ftypes.UINT8, nil, base.DEC, 0x3C)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.reserved_7 = ProtoField.new("Reserved 7", "otcmarkets.linkats.multicast.link.v4.13.reserved7", ftypes.UINT8, nil, base.DEC, 0xFE, "Reserved Trade Flag bits.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.saturation_eligible = ProtoField.new("Saturation Eligible", "otcmarkets.linkats.multicast.link.v4.13.saturationeligible", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Indicates if a security is eligible to have their quotes saturated.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_action = ProtoField.new("Security Action", "otcmarkets.linkats.multicast.link.v4.13.securityaction", ftypes.UINT8, nil, nil, nil, "Security action indicator.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_desc = ProtoField.new("Security Desc", "otcmarkets.linkats.multicast.link.v4.13.securitydesc", ftypes.STRING, nil, nil, nil, "Security description.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_detail = ProtoField.new("Security Detail", "otcmarkets.linkats.multicast.link.v4.13.securitydetail", ftypes.STRING, nil, nil, nil, "SecurityDetail")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_detail_name = ProtoField.new("Security Detail Name", "otcmarkets.linkats.multicast.link.v4.13.securitydetailname", ftypes.STRING)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_detail_size = ProtoField.new("Security Detail Size", "otcmarkets.linkats.multicast.link.v4.13.securitydetailsize", ftypes.UINT8, nil, nil, nil, "Size of the SecurityDetail field. If zero, SecurityDetail is not present.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_flags = ProtoField.new("Security Flags", "otcmarkets.linkats.multicast.link.v4.13.securityflags", ftypes.STRING, nil, nil, nil, "Notes security level attributes")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_id = ProtoField.new("Security Id", "otcmarkets.linkats.multicast.link.v4.13.securityid", ftypes.UINT32, nil, nil, nil, "Unique security ID issued by OTC Markets.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_status = ProtoField.new("Security Status", "otcmarkets.linkats.multicast.link.v4.13.securitystatus", ftypes.STRING, nil, nil, nil, "Current security status.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_type = ProtoField.new("Security Type", "otcmarkets.linkats.multicast.link.v4.13.securitytype", ftypes.STRING, nil, nil, nil, "Indicates the type of security.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.seq_num = ProtoField.new("Seq Num", "otcmarkets.linkats.multicast.link.v4.13.seqnum", ftypes.UINT32, nil, nil, nil, "Channel specific Sequence number of packet")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.seq_num_reset = ProtoField.new("Seq Num Reset", "otcmarkets.linkats.multicast.link.v4.13.seqnumreset", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "indicates that the channel sequence numbers are being reset to 1")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.short_name = ProtoField.new("Short Name", "otcmarkets.linkats.multicast.link.v4.13.shortname", ftypes.STRING, nil, nil, nil, "Short name of the security.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.size_unsigned_integer_4 = ProtoField.new("Size Unsigned Integer 4", "otcmarkets.linkats.multicast.link.v4.13.sizeunsignedinteger4", ftypes.UINT32, nil, nil, nil, "Number of shares.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.size_unsigned_integer_8 = ProtoField.new("Size Unsigned Integer 8", "otcmarkets.linkats.multicast.link.v4.13.sizeunsignedinteger8", ftypes.DOUBLE, nil, nil, nil, "Number of shares, 8 decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_end_time_milli_utc = ProtoField.new("Spin End Time Milli", "otcmarkets.linkats.multicast.link.v4.13.spinendtimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_end_time_milli = ProtoField.new("Spin End Time Milli", "otcmarkets.linkats.multicast.link.v4.13.spinendtimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_last_seq_num = ProtoField.new("Spin Last Seq Num", "otcmarkets.linkats.multicast.link.v4.13.spinlastseqnum", ftypes.UINT32, nil, nil, nil, "Last sequence number applied to this spin.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_msg_ct = ProtoField.new("Spin Msg Ct", "otcmarkets.linkats.multicast.link.v4.13.spinmsgct", ftypes.UINT32, nil, nil, nil, "Total number of messages in the spin.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_start_time_milli_utc = ProtoField.new("Spin Start Time Milli", "otcmarkets.linkats.multicast.link.v4.13.spinstarttimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_start_time_milli = ProtoField.new("Spin Start Time Milli", "otcmarkets.linkats.multicast.link.v4.13.spinstarttimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_type = ProtoField.new("Spin Type", "otcmarkets.linkats.multicast.link.v4.13.spintype", ftypes.UINT8)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.state = ProtoField.new("State", "otcmarkets.linkats.multicast.link.v4.13.state", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Open or Closed")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.symbol = ProtoField.new("Symbol", "otcmarkets.linkats.multicast.link.v4.13.symbol", ftypes.STRING, nil, nil, nil, "Ticker symbol. Fixed income symbols may not have a symbol. For these securities, the SecurityID or CUSIP (Reference Data Security Message) must be used as an identifier.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.test = ProtoField.new("Test", "otcmarkets.linkats.multicast.link.v4.13.test", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Packet contains test messages")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.tier = ProtoField.new("Tier", "otcmarkets.linkats.multicast.link.v4.13.tier", ftypes.UINT8, nil, nil, nil, "Market tier assigned by OTC Markets Group.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.time_milli_utc = ProtoField.new("Time Milli", "otcmarkets.linkats.multicast.link.v4.13.timemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Timestamp in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.time_milli = ProtoField.new("Time Milli", "otcmarkets.linkats.multicast.link.v4.13.timemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Timestamp in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.tokenized_security = ProtoField.new("Tokenized Security", "otcmarkets.linkats.multicast.link.v4.13.tokenizedsecurity", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Indicates security is enabled for tokenization.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.tokenized_security_orf_reportable = ProtoField.new("Tokenized Security Orf Reportable", "otcmarkets.linkats.multicast.link.v4.13.tokenizedsecurityorfreportable", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Indicates tokenized security is ORF reportable.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_action = ProtoField.new("Trade Action", "otcmarkets.linkats.multicast.link.v4.13.tradeaction", ftypes.UINT8, nil, nil, nil, "Trade action indicator.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_flags = ProtoField.new("Trade Flags", "otcmarkets.linkats.multicast.link.v4.13.tradeflags", ftypes.UINT8, nil, nil, nil, "Trade flags. See TradeFlag definition.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_id_unsigned_integer_4 = ProtoField.new("Trade Id Unsigned Integer 4", "otcmarkets.linkats.multicast.link.v4.13.tradeidunsignedinteger4", ftypes.UINT32, nil, nil, nil, "Unique Trade ID.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_id_unsigned_integer_8 = ProtoField.new("Trade Id Unsigned Integer 8", "otcmarkets.linkats.multicast.link.v4.13.tradeidunsignedinteger8", ftypes.UINT64, nil, nil, nil, "Unique Trade ID.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_price = ProtoField.new("Trade Price", "otcmarkets.linkats.multicast.link.v4.13.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Trade price. Six decimal places assumed.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_size_unsigned_integer_4 = ProtoField.new("Trade Size Unsigned Integer 4", "otcmarkets.linkats.multicast.link.v4.13.tradesizeunsignedinteger4", ftypes.UINT32, nil, nil, nil, "Number of shares.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_size_unsigned_integer_8 = ProtoField.new("Trade Size Unsigned Integer 8", "otcmarkets.linkats.multicast.link.v4.13.tradesizeunsignedinteger8", ftypes.DOUBLE, nil, nil, nil, "Number of shares. Eight decimal places assumed for fractional shares.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_status = ProtoField.new("Trade Status", "otcmarkets.linkats.multicast.link.v4.13.tradestatus", ftypes.STRING, nil, nil, nil, "Trade Status Information")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_time_milli_utc = ProtoField.new("Trade Time Milli", "otcmarkets.linkats.multicast.link.v4.13.tradetimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds from UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_time_milli = ProtoField.new("Trade Time Milli", "otcmarkets.linkats.multicast.link.v4.13.tradetimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds from UTC epoch.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trades_in_fractions = ProtoField.new("Trades In Fractions", "otcmarkets.linkats.multicast.link.v4.13.tradesinfractions", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Indicates security is enabled to quote and trade fractional shares.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trading_flat = ProtoField.new("Trading Flat", "otcmarkets.linkats.multicast.link.v4.13.tradingflat", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Indicates if the security is trading flat (no coupon)")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.unsolicited_only = ProtoField.new("Unsolicited Only", "otcmarkets.linkats.multicast.link.v4.13.unsolicitedonly", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Indicates if the security may only be quoted unsolicited.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.update_side = ProtoField.new("Update Side", "otcmarkets.linkats.multicast.link.v4.13.updateside", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Ask or Bid")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.venue = ProtoField.new("Venue", "otcmarkets.linkats.multicast.link.v4.13.venue", ftypes.STRING, nil, nil, nil, "Executing venue. For the Trade Channel this is always ATS.")

-- OtcMarkets LinkAts Multicast Link 4.13 Framing
omi_otcmarkets_linkats_multicast_link_v4_13.fields.message = ProtoField.new("Message", "otcmarkets.linkats.multicast.link.v4.13.message", ftypes.STRING)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_header = ProtoField.new("Message Header", "otcmarkets.linkats.multicast.link.v4.13.messageheader", ftypes.STRING, nil, nil, nil, "Otc Udp Message Header")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.packet = ProtoField.new("Packet", "otcmarkets.linkats.multicast.link.v4.13.packet", ftypes.STRING, nil, nil, nil, "Otc Udp Packet")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.packet_header = ProtoField.new("Packet Header", "otcmarkets.linkats.multicast.link.v4.13.packetheader", ftypes.STRING)

-- OtcMarkets LinkAts Multicast 4.13 Application Messages
omi_otcmarkets_linkats_multicast_link_v4_13.fields.end_of_spin_message = ProtoField.new("End Of Spin Message", "otcmarkets.linkats.multicast.link.v4.13.endofspinmessage", ftypes.STRING, nil, nil, nil, "This message appears on all quote channels and indicates the end of a spin message cycle.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_security_message = ProtoField.new("Extended Security Message", "otcmarkets.linkats.multicast.link.v4.13.extendedsecuritymessage", ftypes.STRING, nil, nil, nil, "Extended security attribute information for OTC Markets securities.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_security_no_cusip_message = ProtoField.new("Extended Security No Cusip Message", "otcmarkets.linkats.multicast.link.v4.13.extendedsecuritynocusipmessage", ftypes.STRING, nil, nil, nil, "This message is sent out at 6 AM on all channels. The message can also be sent mid-day if a technical outage caused a temporary closure of the market.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_trade_message = ProtoField.new("Extended Trade Message", "otcmarkets.linkats.multicast.link.v4.13.extendedtrademessage", ftypes.STRING, nil, nil, nil, "Extended Trade Channel message. Created for every trade that occurs on OTC Markets OTC Link ATS, OTC Link ECN, and OTC Link NQB platforms. Differs from Trade in that TradeID is 8 bytes, and TradeSize and TradePrice are 8 bytes with 8 decimal places assumed for fractional shares.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_extended_security_message = ProtoField.new("Fractional Extended Security Message", "otcmarkets.linkats.multicast.link.v4.13.fractionalextendedsecuritymessage", ftypes.STRING, nil, nil, nil, "Fractional extended security attribute information for OTC Markets securities.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_extended_security_no_cusip_message = ProtoField.new("Fractional Extended Security No Cusip Message", "otcmarkets.linkats.multicast.link.v4.13.fractionalextendedsecuritynocusipmessage", ftypes.STRING, nil, nil, nil, "Fractional extended security attribute information for OTC Markets securities, without CUSIP.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_inside_message = ProtoField.new("Fractional Inside Message", "otcmarkets.linkats.multicast.link.v4.13.fractionalinsidemessage", ftypes.STRING, nil, nil, nil, "This message is sent on the Quote Inside Channel and the Quote Inside with Global OTC data channel.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_inside_update_message = ProtoField.new("Fractional Inside Update Message", "otcmarkets.linkats.multicast.link.v4.13.fractionalinsideupdatemessage", ftypes.STRING, nil, nil, nil, "Quote update information for the Quote Inside channel and the Quote Inside with Global OTC data channel.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_quote_message = ProtoField.new("Fractional Quote Message", "otcmarkets.linkats.multicast.link.v4.13.fractionalquotemessage", ftypes.STRING, nil, nil, nil, "This message is sent on the Quote Book channel and the Quote Book with Global OTC data channel.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_quote_update_message = ProtoField.new("Fractional Quote Update Message", "otcmarkets.linkats.multicast.link.v4.13.fractionalquoteupdatemessage", ftypes.STRING, nil, nil, nil, "Quote update information for the Quote Book channel and the Quote Book with Global OTC data channel.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_security_message = ProtoField.new("Fractional Security Message", "otcmarkets.linkats.multicast.link.v4.13.fractionalsecuritymessage", ftypes.STRING, nil, nil, nil, "The Security Message is included in all the quote channels and provides basic security attribute information.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_message = ProtoField.new("Inside Message", "otcmarkets.linkats.multicast.link.v4.13.insidemessage", ftypes.STRING, nil, nil, nil, "This message is sent on the Quote Inside Channel and the Quote Inside with Global OTC data channel.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_update_message = ProtoField.new("Inside Update Message", "otcmarkets.linkats.multicast.link.v4.13.insideupdatemessage", ftypes.STRING, nil, nil, nil, "Quote update information for the Quote Inside channel and the Quote Inside with Global OTC data channel.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_close_message = ProtoField.new("Market Close Message", "otcmarkets.linkats.multicast.link.v4.13.marketclosemessage", ftypes.STRING, nil, nil, nil, "This message is sent out at 5 PM on all channels. The message can also be sent mid-day if a technical outage causes a temporary closure of the market.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_open_message = ProtoField.new("Market Open Message", "otcmarkets.linkats.multicast.link.v4.13.marketopenmessage", ftypes.STRING, nil, nil, nil, "This message is sent out at 6 AM on all channels. The message can also be sent mid-day if a technical outage caused a temporary closure of the market.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_message = ProtoField.new("Quote Message", "otcmarkets.linkats.multicast.link.v4.13.quotemessage", ftypes.STRING, nil, nil, nil, "This message is sent on the Quote Book channel and the Quote Book with Global OTC data channel.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_update_message = ProtoField.new("Quote Update Message", "otcmarkets.linkats.multicast.link.v4.13.quoteupdatemessage", ftypes.STRING, nil, nil, nil, "Quote update information for the Quote Book channel and the Quote Book with Global OTC data channel.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.reference_price_message = ProtoField.new("Reference Price Message", "otcmarkets.linkats.multicast.link.v4.13.referencepricemessage", ftypes.STRING, nil, nil, nil, "This message is sent on the Reference Prices Channel. Size fields will always be set to 1.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.reference_price_update_message = ProtoField.new("Reference Price Update Message", "otcmarkets.linkats.multicast.link.v4.13.referencepriceupdatemessage", ftypes.STRING, nil, nil, nil, "Quote update information for the Reference Price channel.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_message = ProtoField.new("Security Message", "otcmarkets.linkats.multicast.link.v4.13.securitymessage", ftypes.STRING, nil, nil, nil, "The Security Message is included in all quote channels and provides basic security attribute information.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.start_of_spin_message = ProtoField.new("Start Of Spin Message", "otcmarkets.linkats.multicast.link.v4.13.startofspinmessage", ftypes.STRING, nil, nil, nil, "This message appears on all quote channels and indicates the beginning of a spin message cycle.")
omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_message = ProtoField.new("Trade Message", "otcmarkets.linkats.multicast.link.v4.13.trademessage", ftypes.STRING, nil, nil, nil, "A Trade Message is created for every trade that occurs on OTC Markets OTC Link ATS.")

-- OtcMarkets LinkAts Multicast 4.13 Session Messages
omi_otcmarkets_linkats_multicast_link_v4_13.fields.heartbeat_packet = ProtoField.new("Heartbeat Packet", "otcmarkets.linkats.multicast.link.v4.13.heartbeatpacket", ftypes.BYTES, nil, nil, nil, "Otc Markets heartbeat, a packet header with no messages behind it")

-- OtcMarkets LinkAts Multicast Link 4.13 Generated Fields
omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_index = ProtoField.new("Message Index", "otcmarkets.linkats.multicast.link.v4.13.messageindex", ftypes.UINT16)
omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "otcmarkets.linkats.multicast.link.v4.13.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- OtcMarkets LinkAts Multicast Link 4.13 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 },
  { 5, "DateTime America/New York", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
otcmarkets_linkats_multicast_link_v4_13.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- OtcMarkets LinkAts Multicast Link 4.13 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register OtcMarkets LinkAts Multicast Link 4.13 Show Options
omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_otcmarkets_linkats_multicast_link_v4_13.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_otcmarkets_linkats_multicast_link_v4_13.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_application_messages then
    show.application_messages = omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_application_messages
  end
  if show.headers ~= omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_headers then
    show.headers = omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_headers
  end
  if show.structs ~= omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_structs then
    show.structs = omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_structs
  end
  if show.indexes ~= omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_indexes then
    show.indexes = omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_indexes
  end
  if show.sequences ~= omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_sequences then
    show.sequences = omi_otcmarkets_linkats_multicast_link_v4_13.prefs.show_sequences
  end
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format ~= omi_otcmarkets_linkats_multicast_link_v4_13.prefs.timestamp_format then
    otcmarkets_linkats_multicast_link_v4_13.timestamp_format = omi_otcmarkets_linkats_multicast_link_v4_13.prefs.timestamp_format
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
-- OtcMarkets LinkAts Multicast Link 4.13 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Adr Level: ADR level. Equity ADR/GDR only.

otcmarkets_linkats_multicast_link_v4_13.adr_level = {}

-- Size: Adr Level
otcmarkets_linkats_multicast_link_v4_13.adr_level.size = 15

-- Parse: Adr Level
otcmarkets_linkats_multicast_link_v4_13.adr_level.parse = TvbRange.string

-- Display: Adr Level
otcmarkets_linkats_multicast_link_v4_13.adr_level.display = function(value)
  return "Adr Level: "..value
end

-- Dissect: Adr Level
otcmarkets_linkats_multicast_link_v4_13.adr_level.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.adr_level.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.adr_level.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.adr_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.adr_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Adr Ratio: ADR ratio with 6 decimal places assumed. Equity ADR/GDR only.

otcmarkets_linkats_multicast_link_v4_13.adr_ratio = {}

-- Size: Adr Ratio
otcmarkets_linkats_multicast_link_v4_13.adr_ratio.size = 8

-- Parse: Adr Ratio
otcmarkets_linkats_multicast_link_v4_13.adr_ratio.parse = TvbRange.uint64

-- Display: Adr Ratio
otcmarkets_linkats_multicast_link_v4_13.adr_ratio.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Adr Ratio: No Value"
  end

  return "Adr Ratio: "..value
end

-- Translate: Adr Ratio
otcmarkets_linkats_multicast_link_v4_13.adr_ratio.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Adr Ratio
otcmarkets_linkats_multicast_link_v4_13.adr_ratio.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.adr_ratio.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.adr_ratio.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.adr_ratio.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.adr_ratio.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.adr_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Num Priced Mp: Number of market participants at the ask inside price level.

otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp = {}

-- Size: Ask Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.size = 1

-- Parse: Ask Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.parse = TvbRange.uint

-- Display: Ask Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.display = function(value)
  return "Ask Num Priced Mp: "..value
end

-- Dissect: Ask Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_num_priced_mp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price: Ask price, 6 decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.ask_price = {}

-- Size: Ask Price
otcmarkets_linkats_multicast_link_v4_13.ask_price.size = 8

-- Parse: Ask Price
otcmarkets_linkats_multicast_link_v4_13.ask_price.parse = TvbRange.uint64

-- Display: Ask Price
otcmarkets_linkats_multicast_link_v4_13.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
otcmarkets_linkats_multicast_link_v4_13.ask_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Ask Price
otcmarkets_linkats_multicast_link_v4_13.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.ask_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.ask_price.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.ask_price.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Qap: Specifies the access fee or rebate for the offer. Positive values (1 to 30) indicate a
-- rebate, negative values (-1 to -30) indicate an access fee, and 0 indicates no rebate or access
-- fee.

otcmarkets_linkats_multicast_link_v4_13.ask_qap = {}

-- Size: Ask Qap
otcmarkets_linkats_multicast_link_v4_13.ask_qap.size = 1

-- Parse: Ask Qap
otcmarkets_linkats_multicast_link_v4_13.ask_qap.parse = TvbRange.int

-- Display: Ask Qap
otcmarkets_linkats_multicast_link_v4_13.ask_qap.display = function(value)
  return "Ask Qap: "..value
end

-- Dissect: Ask Qap
otcmarkets_linkats_multicast_link_v4_13.ask_qap.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.ask_qap.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.ask_qap.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.ask_qap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_qap, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Unsigned Integer 4: Number of shares on the ask.

otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4 = {}

-- Size: Ask Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.size = 4

-- Parse: Ask Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.parse = TvbRange.uint

-- Display: Ask Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.display = function(value)
  return "Ask Size Unsigned Integer 4: "..value
end

-- Dissect: Ask Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_size_unsigned_integer_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Unsigned Integer 8: Number of shares, 8 decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8 = {}

-- Size: Ask Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.size = 8

-- Parse: Ask Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.parse = TvbRange.uint64

-- Display: Ask Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.display = function(value)
  return "Ask Size Unsigned Integer 8: "..value
end

-- Translate: Ask Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Ask Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_size_unsigned_integer_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Time Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.ask_time_milli = {}

-- Size: Ask Time Milli
otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.size = 8

-- Parse: Ask Time Milli
otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.parse = TvbRange.uint64

-- Dissect: Ask Time Milli
otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_time_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Asset Class: Asset class of the security.

otcmarkets_linkats_multicast_link_v4_13.asset_class = {}

-- Size: Asset Class
otcmarkets_linkats_multicast_link_v4_13.asset_class.size = 1

-- Parse: Asset Class
otcmarkets_linkats_multicast_link_v4_13.asset_class.parse = TvbRange.uint

-- Display: Asset Class
otcmarkets_linkats_multicast_link_v4_13.asset_class.labels = {
  [1] = "Asset Class: Equity (1)",
  [2] = "Asset Class: Fixed Income (2)",
}

otcmarkets_linkats_multicast_link_v4_13.asset_class.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.asset_class.labels[value] or "Asset Class: Unknown("..value..")"
end

-- Dissect: Asset Class
otcmarkets_linkats_multicast_link_v4_13.asset_class.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.asset_class.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.asset_class.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.asset_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.asset_class, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Num Priced Mp: Number of market participants at the bid inside price level.

otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp = {}

-- Size: Bid Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.size = 1

-- Parse: Bid Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.parse = TvbRange.uint

-- Display: Bid Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.display = function(value)
  return "Bid Num Priced Mp: "..value
end

-- Dissect: Bid Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_num_priced_mp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: Bid price, 6 decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.bid_price = {}

-- Size: Bid Price
otcmarkets_linkats_multicast_link_v4_13.bid_price.size = 8

-- Parse: Bid Price
otcmarkets_linkats_multicast_link_v4_13.bid_price.parse = TvbRange.uint64

-- Display: Bid Price
otcmarkets_linkats_multicast_link_v4_13.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
otcmarkets_linkats_multicast_link_v4_13.bid_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Bid Price
otcmarkets_linkats_multicast_link_v4_13.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.bid_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.bid_price.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.bid_price.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Qap: Specifies the access fee or rebate for the bid. Positive values (1 to 30) indicate a
-- rebate, negative values (-1 to -30) indicate an access fee, and 0 indicates no rebate or access
-- fee.

otcmarkets_linkats_multicast_link_v4_13.bid_qap = {}

-- Size: Bid Qap
otcmarkets_linkats_multicast_link_v4_13.bid_qap.size = 1

-- Parse: Bid Qap
otcmarkets_linkats_multicast_link_v4_13.bid_qap.parse = TvbRange.int

-- Display: Bid Qap
otcmarkets_linkats_multicast_link_v4_13.bid_qap.display = function(value)
  return "Bid Qap: "..value
end

-- Dissect: Bid Qap
otcmarkets_linkats_multicast_link_v4_13.bid_qap.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.bid_qap.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.bid_qap.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.bid_qap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_qap, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Unsigned Integer 4: Number of shares on the bid.

otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4 = {}

-- Size: Bid Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.size = 4

-- Parse: Bid Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.parse = TvbRange.uint

-- Display: Bid Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.display = function(value)
  return "Bid Size Unsigned Integer 4: "..value
end

-- Dissect: Bid Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_size_unsigned_integer_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Unsigned Integer 8: Number of shares, 8 decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8 = {}

-- Size: Bid Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.size = 8

-- Parse: Bid Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.parse = TvbRange.uint64

-- Display: Bid Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.display = function(value)
  return "Bid Size Unsigned Integer 8: "..value
end

-- Translate: Bid Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_size_unsigned_integer_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Time Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.bid_time_milli = {}

-- Size: Bid Time Milli
otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.size = 8

-- Parse: Bid Time Milli
otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.parse = TvbRange.uint64

-- Dissect: Bid Time Milli
otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_time_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Callable Date Milli: Callable date in milliseconds since UTC epoch. Fixed income only.

otcmarkets_linkats_multicast_link_v4_13.callable_date_milli = {}

-- Size: Callable Date Milli
otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.size = 8

-- Parse: Callable Date Milli
otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.parse = TvbRange.uint64

-- Dissect: Callable Date Milli
otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.callable_date_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.callable_date_milli_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Callable Date Milli: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Channel Seq Num: Monotonically increasing message sequence number at the channel level.

otcmarkets_linkats_multicast_link_v4_13.channel_seq_num = {}

-- Size: Channel Seq Num
otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size = 4

-- Parse: Channel Seq Num
otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.parse = TvbRange.uint

-- Display: Channel Seq Num
otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.display = function(value)
  return "Channel Seq Num: "..value
end

-- Dissect: Channel Seq Num
otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.channel_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon: Coupon rate with 6 decimal places assumed. Fixed income only.

otcmarkets_linkats_multicast_link_v4_13.coupon = {}

-- Size: Coupon
otcmarkets_linkats_multicast_link_v4_13.coupon.size = 8

-- Parse: Coupon
otcmarkets_linkats_multicast_link_v4_13.coupon.parse = TvbRange.uint64

-- Display: Coupon
otcmarkets_linkats_multicast_link_v4_13.coupon.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Coupon: No Value"
  end

  return "Coupon: "..value
end

-- Translate: Coupon
otcmarkets_linkats_multicast_link_v4_13.coupon.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Coupon
otcmarkets_linkats_multicast_link_v4_13.coupon.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.coupon.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.coupon.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.coupon.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.coupon.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.coupon, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cusip: CUSIP identifier.

otcmarkets_linkats_multicast_link_v4_13.cusip = {}

-- Size: Cusip
otcmarkets_linkats_multicast_link_v4_13.cusip.size = 9

-- Parse: Cusip
otcmarkets_linkats_multicast_link_v4_13.cusip.parse = TvbRange.string

-- Display: Cusip
otcmarkets_linkats_multicast_link_v4_13.cusip.display = function(value)
  return "Cusip: "..value
end

-- Dissect: Cusip
otcmarkets_linkats_multicast_link_v4_13.cusip.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.cusip.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.cusip.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.cusip.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.cusip, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deprecated Utf 85: Deprecated field. Spaces will be sent in message.

otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85 = {}

-- Size: Deprecated Utf 85
otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.size = 5

-- Parse: Deprecated Utf 85
otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.parse = TvbRange.string

-- Display: Deprecated Utf 85
otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.display = function(value)
  return "Deprecated Utf 85: "..value
end

-- Dissect: Deprecated Utf 85
otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.deprecated_utf_85, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Disclosure Status: Current disclosure status of the issuer.

otcmarkets_linkats_multicast_link_v4_13.disclosure_status = {}

-- Size: Disclosure Status
otcmarkets_linkats_multicast_link_v4_13.disclosure_status.size = 1

-- Parse: Disclosure Status
otcmarkets_linkats_multicast_link_v4_13.disclosure_status.parse = TvbRange.uint

-- Display: Disclosure Status
otcmarkets_linkats_multicast_link_v4_13.disclosure_status.labels = {
  [0] = "Disclosure Status: No Disclosure (0)",
  [2] = "Disclosure Status: Current Information (2)",
  [3] = "Disclosure Status: Limited Information (3)",
  [4] = "Disclosure Status: No Information (4)",
}

otcmarkets_linkats_multicast_link_v4_13.disclosure_status.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.disclosure_status.labels[value] or "Disclosure Status: Unknown("..value..")"
end

-- Dissect: Disclosure Status
otcmarkets_linkats_multicast_link_v4_13.disclosure_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.disclosure_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.disclosure_status.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.disclosure_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.disclosure_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Extended Trade Price: Trade price. Eight decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.extended_trade_price = {}

-- Size: Extended Trade Price
otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.size = 8

-- Parse: Extended Trade Price
otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.parse = TvbRange.uint64

-- Display: Extended Trade Price
otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.display = function(value)
  return "Extended Trade Price: "..value
end

-- Translate: Extended Trade Price
otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Extended Trade Price
otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Ask Price: Ask price, 6 decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price = {}

-- Size: Fractional Ask Price
otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.size = 8

-- Parse: Fractional Ask Price
otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.parse = TvbRange.uint64

-- Display: Fractional Ask Price
otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.display = function(value)
  return "Fractional Ask Price: "..value
end

-- Translate: Fractional Ask Price
otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Fractional Ask Price
otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Bid Price: Bid price, 6 decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price = {}

-- Size: Fractional Bid Price
otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.size = 8

-- Parse: Fractional Bid Price
otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.parse = TvbRange.uint64

-- Display: Fractional Bid Price
otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.display = function(value)
  return "Fractional Bid Price: "..value
end

-- Translate: Fractional Bid Price
otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Fractional Bid Price
otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fractional Price: Price with 6 decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.fractional_price = {}

-- Size: Fractional Price
otcmarkets_linkats_multicast_link_v4_13.fractional_price.size = 8

-- Parse: Fractional Price
otcmarkets_linkats_multicast_link_v4_13.fractional_price.parse = TvbRange.uint64

-- Display: Fractional Price
otcmarkets_linkats_multicast_link_v4_13.fractional_price.display = function(value)
  return "Fractional Price: "..value
end

-- Translate: Fractional Price
otcmarkets_linkats_multicast_link_v4_13.fractional_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Fractional Price
otcmarkets_linkats_multicast_link_v4_13.fractional_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.fractional_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.fractional_price.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.fractional_price.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.fractional_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inside Action: Inside action indicator (Add, Delete, Spin).

otcmarkets_linkats_multicast_link_v4_13.inside_action = {}

-- Size: Inside Action
otcmarkets_linkats_multicast_link_v4_13.inside_action.size = 1

-- Parse: Inside Action
otcmarkets_linkats_multicast_link_v4_13.inside_action.parse = TvbRange.uint

-- Display: Inside Action
otcmarkets_linkats_multicast_link_v4_13.inside_action.labels = {
  [2] = "Inside Action: Add (2)",
  [3] = "Inside Action: Delete (3)",
  [4] = "Inside Action: Spin (4)",
}

otcmarkets_linkats_multicast_link_v4_13.inside_action.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.inside_action.labels[value] or "Inside Action: Unknown("..value..")"
end

-- Dissect: Inside Action
otcmarkets_linkats_multicast_link_v4_13.inside_action.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.inside_action.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.inside_action.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.inside_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inside Id: Unique inside quote identifier.

otcmarkets_linkats_multicast_link_v4_13.inside_id = {}

-- Size: Inside Id
otcmarkets_linkats_multicast_link_v4_13.inside_id.size = 4

-- Parse: Inside Id
otcmarkets_linkats_multicast_link_v4_13.inside_id.parse = TvbRange.uint

-- Display: Inside Id
otcmarkets_linkats_multicast_link_v4_13.inside_id.display = function(value)
  return "Inside Id: "..value
end

-- Dissect: Inside Id
otcmarkets_linkats_multicast_link_v4_13.inside_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.inside_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.inside_id.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.inside_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inside Time Milli: Timestamp in milliseconds since UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.inside_time_milli = {}

-- Size: Inside Time Milli
otcmarkets_linkats_multicast_link_v4_13.inside_time_milli.size = 8

-- Parse: Inside Time Milli
otcmarkets_linkats_multicast_link_v4_13.inside_time_milli.parse = TvbRange.uint64

-- Dissect: Inside Time Milli
otcmarkets_linkats_multicast_link_v4_13.inside_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.inside_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.inside_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_time_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Issuer Name

otcmarkets_linkats_multicast_link_v4_13.issuer_name = {}

-- Display: Issuer Name
otcmarkets_linkats_multicast_link_v4_13.issuer_name.display = function(value)
  return "Issuer Name: "..value
end

-- Dissect runtime sized field: Issuer Name
otcmarkets_linkats_multicast_link_v4_13.issuer_name.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.issuer_name.display(value, packet, parent, size)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.issuer_name, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Issuer Size: Size of the IssuerName field. If zero, IssuerName is not present.

otcmarkets_linkats_multicast_link_v4_13.issuer_size = {}

-- Size: Issuer Size
otcmarkets_linkats_multicast_link_v4_13.issuer_size.size = 1

-- Parse: Issuer Size
otcmarkets_linkats_multicast_link_v4_13.issuer_size.parse = TvbRange.uint

-- Display: Issuer Size
otcmarkets_linkats_multicast_link_v4_13.issuer_size.display = function(value)
  return "Issuer Size: "..value
end

-- Dissect: Issuer Size
otcmarkets_linkats_multicast_link_v4_13.issuer_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.issuer_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.issuer_size.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.issuer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.issuer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Update Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.last_update_milli = {}

-- Size: Last Update Milli
otcmarkets_linkats_multicast_link_v4_13.last_update_milli.size = 8

-- Parse: Last Update Milli
otcmarkets_linkats_multicast_link_v4_13.last_update_milli.parse = TvbRange.uint64

-- Dissect: Last Update Milli
otcmarkets_linkats_multicast_link_v4_13.last_update_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.last_update_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.last_update_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.last_update_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.last_update_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Market Close: Anticipated market close time in milliseconds since UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.market_close = {}

-- Size: Market Close
otcmarkets_linkats_multicast_link_v4_13.market_close.size = 8

-- Parse: Market Close
otcmarkets_linkats_multicast_link_v4_13.market_close.parse = TvbRange.uint64

-- Dissect: Market Close
otcmarkets_linkats_multicast_link_v4_13.market_close.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.market_close.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.market_close.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_close
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_close_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Market Close Time Milli: Market close time in milliseconds since UTC epoch midnight.

otcmarkets_linkats_multicast_link_v4_13.market_close_time_milli = {}

-- Size: Market Close Time Milli
otcmarkets_linkats_multicast_link_v4_13.market_close_time_milli.size = 8

-- Parse: Market Close Time Milli
otcmarkets_linkats_multicast_link_v4_13.market_close_time_milli.parse = TvbRange.uint64

-- Dissect: Market Close Time Milli
otcmarkets_linkats_multicast_link_v4_13.market_close_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.market_close_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.market_close_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_close_time_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_close_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Market Msg Ct: Total day message count.

otcmarkets_linkats_multicast_link_v4_13.market_msg_ct = {}

-- Size: Market Msg Ct
otcmarkets_linkats_multicast_link_v4_13.market_msg_ct.size = 4

-- Parse: Market Msg Ct
otcmarkets_linkats_multicast_link_v4_13.market_msg_ct.parse = TvbRange.uint

-- Display: Market Msg Ct
otcmarkets_linkats_multicast_link_v4_13.market_msg_ct.display = function(value)
  return "Market Msg Ct: "..value
end

-- Dissect: Market Msg Ct
otcmarkets_linkats_multicast_link_v4_13.market_msg_ct.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.market_msg_ct.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.market_msg_ct.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.market_msg_ct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_msg_ct, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Open: Market open time in milliseconds since UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.market_open = {}

-- Size: Market Open
otcmarkets_linkats_multicast_link_v4_13.market_open.size = 8

-- Parse: Market Open
otcmarkets_linkats_multicast_link_v4_13.market_open.parse = TvbRange.uint64

-- Dissect: Market Open
otcmarkets_linkats_multicast_link_v4_13.market_open.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.market_open.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.market_open.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_open
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_open_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date Milli: Maturity date in milliseconds since UTC epoch. Fixed income only.

otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli = {}

-- Size: Maturity Date Milli
otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.size = 8

-- Parse: Maturity Date Milli
otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.parse = TvbRange.uint64

-- Dissect: Maturity Date Milli
otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.maturity_date_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.maturity_date_milli_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Maturity Date Milli: No Value")
    return offset + length, value
  end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages in packet

otcmarkets_linkats_multicast_link_v4_13.message_count = {}

-- Size: Message Count
otcmarkets_linkats_multicast_link_v4_13.message_count.size = 1

-- Parse: Message Count
otcmarkets_linkats_multicast_link_v4_13.message_count.parse = TvbRange.uint

-- Display: Message Count
otcmarkets_linkats_multicast_link_v4_13.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
otcmarkets_linkats_multicast_link_v4_13.message_count.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.message_count.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.message_count.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size: Size of message in bytes

otcmarkets_linkats_multicast_link_v4_13.message_size = {}

-- Size: Message Size
otcmarkets_linkats_multicast_link_v4_13.message_size.size = 2

-- Parse: Message Size
otcmarkets_linkats_multicast_link_v4_13.message_size.parse = TvbRange.uint

-- Display: Message Size
otcmarkets_linkats_multicast_link_v4_13.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
otcmarkets_linkats_multicast_link_v4_13.message_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.message_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.message_size.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

otcmarkets_linkats_multicast_link_v4_13.message_type = {}

-- Size: Message Type
otcmarkets_linkats_multicast_link_v4_13.message_type.size = 1

-- Parse: Message Type
otcmarkets_linkats_multicast_link_v4_13.message_type.parse = TvbRange.uint

-- Display: Message Type
otcmarkets_linkats_multicast_link_v4_13.message_type.labels = {
  [11] = "Message Type: Start Of Spin Message (11)",
  [12] = "Message Type: End Of Spin Message (12)",
  [13] = "Message Type: Market Open Message (13)",
  [14] = "Message Type: Market Close Message (14)",
  [9] = "Message Type: Security Message (9)",
  [1] = "Message Type: Quote Message (1)",
  [2] = "Message Type: Quote Update Message (2)",
  [3] = "Message Type: Inside Message (3)",
  [4] = "Message Type: Inside Update Message (4)",
  [7] = "Message Type: Reference Price Message (7)",
  [8] = "Message Type: Reference Price Update Message (8)",
  [15] = "Message Type: Extended Security Message (15)",
  [16] = "Message Type: Extended Security No Cusip Message (16)",
  [17] = "Message Type: Trade Message (17)",
  [18] = "Message Type: Extended Trade Message (18)",
  [19] = "Message Type: Fractional Quote Message (19)",
  [20] = "Message Type: Fractional Quote Update Message (20)",
  [21] = "Message Type: Fractional Inside Message (21)",
  [22] = "Message Type: Fractional Inside Update Message (22)",
  [23] = "Message Type: Fractional Security Message (23)",
  [24] = "Message Type: Fractional Extended Security Message (24)",
  [25] = "Message Type: Fractional Extended Security No Cusip Message (25)",
}

otcmarkets_linkats_multicast_link_v4_13.message_type.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
otcmarkets_linkats_multicast_link_v4_13.message_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.message_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.message_type.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Notional Value: Notional value below which quotes and trade messages cannot be entered.

otcmarkets_linkats_multicast_link_v4_13.min_notional_value = {}

-- Size: Min Notional Value
otcmarkets_linkats_multicast_link_v4_13.min_notional_value.size = 4

-- Parse: Min Notional Value
otcmarkets_linkats_multicast_link_v4_13.min_notional_value.parse = TvbRange.uint

-- Display: Min Notional Value
otcmarkets_linkats_multicast_link_v4_13.min_notional_value.display = function(value)
  return "Min Notional Value: "..value
end

-- Dissect: Min Notional Value
otcmarkets_linkats_multicast_link_v4_13.min_notional_value.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.min_notional_value.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.min_notional_value.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.min_notional_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.min_notional_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Quote Size: Minimum size that can be entered on a quote. Zero means any size can be entered,
-- even fractions below 1.

otcmarkets_linkats_multicast_link_v4_13.min_quote_size = {}

-- Size: Min Quote Size
otcmarkets_linkats_multicast_link_v4_13.min_quote_size.size = 4

-- Parse: Min Quote Size
otcmarkets_linkats_multicast_link_v4_13.min_quote_size.parse = TvbRange.uint

-- Display: Min Quote Size
otcmarkets_linkats_multicast_link_v4_13.min_quote_size.display = function(value)
  return "Min Quote Size: "..value
end

-- Dissect: Min Quote Size
otcmarkets_linkats_multicast_link_v4_13.min_quote_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.min_quote_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.min_quote_size.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.min_quote_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.min_quote_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpid: Market Participant ID owning the quote (always 4 characters).

otcmarkets_linkats_multicast_link_v4_13.mpid = {}

-- Size: Mpid
otcmarkets_linkats_multicast_link_v4_13.mpid.size = 4

-- Parse: Mpid
otcmarkets_linkats_multicast_link_v4_13.mpid.parse = TvbRange.string

-- Display: Mpid
otcmarkets_linkats_multicast_link_v4_13.mpid.display = function(value)
  return "Mpid: "..value
end

-- Dissect: Mpid
otcmarkets_linkats_multicast_link_v4_13.mpid.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.mpid.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.mpid.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.mpid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.mpid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Priced Mp: Number of market participants at the inside price level.

otcmarkets_linkats_multicast_link_v4_13.num_priced_mp = {}

-- Size: Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.size = 1

-- Parse: Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.parse = TvbRange.uint

-- Display: Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.display = function(value)
  return "Num Priced Mp: "..value
end

-- Dissect: Num Priced Mp
otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.num_priced_mp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Otc Issuer Id: Unique OTC issuer identifier.

otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id = {}

-- Size: Otc Issuer Id
otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.size = 4

-- Parse: Otc Issuer Id
otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.parse = TvbRange.uint

-- Display: Otc Issuer Id
otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.display = function(value)
  return "Otc Issuer Id: "..value
end

-- Dissect: Otc Issuer Id
otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.otc_issuer_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Milli: Milliseconds since local time midnight (EST/EDT)

otcmarkets_linkats_multicast_link_v4_13.packet_milli = {}

-- Size: Packet Milli
otcmarkets_linkats_multicast_link_v4_13.packet_milli.size = 4

-- Parse: Packet Milli
otcmarkets_linkats_multicast_link_v4_13.packet_milli.parse = TvbRange.uint

-- Display: Packet Milli
otcmarkets_linkats_multicast_link_v4_13.packet_milli.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 0 then
    return "Packet Milli: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Packet Milli: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Packet Milli: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Packet Milli: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Packet Milli
otcmarkets_linkats_multicast_link_v4_13.packet_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.packet_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.packet_milli.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.packet_milli.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.packet_milli, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Size: Size of packet in bytes

otcmarkets_linkats_multicast_link_v4_13.packet_size = {}

-- Size: Packet Size
otcmarkets_linkats_multicast_link_v4_13.packet_size.size = 2

-- Parse: Packet Size
otcmarkets_linkats_multicast_link_v4_13.packet_size.parse = TvbRange.uint

-- Display: Packet Size
otcmarkets_linkats_multicast_link_v4_13.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
otcmarkets_linkats_multicast_link_v4_13.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.packet_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.packet_size.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.packet_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Par Value: Par value with 6 decimal places assumed. Zero indicates not available.

otcmarkets_linkats_multicast_link_v4_13.par_value = {}

-- Size: Par Value
otcmarkets_linkats_multicast_link_v4_13.par_value.size = 8

-- Parse: Par Value
otcmarkets_linkats_multicast_link_v4_13.par_value.parse = TvbRange.uint64

-- Display: Par Value
otcmarkets_linkats_multicast_link_v4_13.par_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Par Value: No Value"
  end

  return "Par Value: "..value
end

-- Translate: Par Value
otcmarkets_linkats_multicast_link_v4_13.par_value.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Par Value
otcmarkets_linkats_multicast_link_v4_13.par_value.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.par_value.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.par_value.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.par_value.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.par_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.par_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: Price with 6 decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.price = {}

-- Size: Price
otcmarkets_linkats_multicast_link_v4_13.price.size = 8

-- Parse: Price
otcmarkets_linkats_multicast_link_v4_13.price.parse = TvbRange.uint64

-- Display: Price
otcmarkets_linkats_multicast_link_v4_13.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
otcmarkets_linkats_multicast_link_v4_13.price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Price
otcmarkets_linkats_multicast_link_v4_13.price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.price.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.price.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Market: Primary market or exchange where the security trades.

otcmarkets_linkats_multicast_link_v4_13.primary_market = {}

-- Size: Primary Market
otcmarkets_linkats_multicast_link_v4_13.primary_market.size = 3

-- Parse: Primary Market
otcmarkets_linkats_multicast_link_v4_13.primary_market.parse = TvbRange.string

-- Display: Primary Market
otcmarkets_linkats_multicast_link_v4_13.primary_market.display = function(value)
  return "Primary Market: "..value
end

-- Dissect: Primary Market
otcmarkets_linkats_multicast_link_v4_13.primary_market.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.primary_market.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.primary_market.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.primary_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.primary_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Qap: Specifies the access fee or rebate for the bid/offer. Positive values (1 to 30) indicate a
-- rebate, negative values (-1 to -30) indicate an access fee, and 0 indicates no rebate or access
-- fee.

otcmarkets_linkats_multicast_link_v4_13.qap = {}

-- Size: Qap
otcmarkets_linkats_multicast_link_v4_13.qap.size = 1

-- Parse: Qap
otcmarkets_linkats_multicast_link_v4_13.qap.parse = TvbRange.int

-- Display: Qap
otcmarkets_linkats_multicast_link_v4_13.qap.display = function(value)
  return "Qap: "..value
end

-- Dissect: Qap
otcmarkets_linkats_multicast_link_v4_13.qap.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.qap.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.qap.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.qap.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.qap, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Action: Quote action indicator.

otcmarkets_linkats_multicast_link_v4_13.quote_action = {}

-- Size: Quote Action
otcmarkets_linkats_multicast_link_v4_13.quote_action.size = 1

-- Parse: Quote Action
otcmarkets_linkats_multicast_link_v4_13.quote_action.parse = TvbRange.uint

-- Display: Quote Action
otcmarkets_linkats_multicast_link_v4_13.quote_action.display = function(value)
  return "Quote Action: "..value
end

-- Dissect: Quote Action
otcmarkets_linkats_multicast_link_v4_13.quote_action.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.quote_action.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.quote_action.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.quote_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Id: Unique Quote ID.

otcmarkets_linkats_multicast_link_v4_13.quote_id = {}

-- Size: Quote Id
otcmarkets_linkats_multicast_link_v4_13.quote_id.size = 4

-- Parse: Quote Id
otcmarkets_linkats_multicast_link_v4_13.quote_id.parse = TvbRange.uint

-- Display: Quote Id
otcmarkets_linkats_multicast_link_v4_13.quote_id.display = function(value)
  return "Quote Id: "..value
end

-- Dissect: Quote Id
otcmarkets_linkats_multicast_link_v4_13.quote_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.quote_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.quote_id.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.quote_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Reference Id: Numeric value (0 to 64,999) assigned by the quote owner for correlation
-- purposes (FIX Tag 9670).

otcmarkets_linkats_multicast_link_v4_13.quote_reference_id = {}

-- Size: Quote Reference Id
otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.size = 2

-- Parse: Quote Reference Id
otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.parse = TvbRange.uint

-- Display: Quote Reference Id
otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.display = function(value)
  return "Quote Reference Id: "..value
end

-- Dissect: Quote Reference Id
otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_reference_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Time Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.quote_time_milli = {}

-- Size: Quote Time Milli
otcmarkets_linkats_multicast_link_v4_13.quote_time_milli.size = 8

-- Parse: Quote Time Milli
otcmarkets_linkats_multicast_link_v4_13.quote_time_milli.parse = TvbRange.uint64

-- Dissect: Quote Time Milli
otcmarkets_linkats_multicast_link_v4_13.quote_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.quote_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.quote_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_time_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price Action: Action applied to the reference price. See ReferencePriceAction
-- definition.

otcmarkets_linkats_multicast_link_v4_13.reference_price_action = {}

-- Size: Reference Price Action
otcmarkets_linkats_multicast_link_v4_13.reference_price_action.size = 1

-- Parse: Reference Price Action
otcmarkets_linkats_multicast_link_v4_13.reference_price_action.parse = TvbRange.uint

-- Display: Reference Price Action
otcmarkets_linkats_multicast_link_v4_13.reference_price_action.labels = {
  [2] = "Reference Price Action: Add (2)",
  [3] = "Reference Price Action: Delete (3)",
  [4] = "Reference Price Action: Spin (4)",
}

otcmarkets_linkats_multicast_link_v4_13.reference_price_action.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.reference_price_action.labels[value] or "Reference Price Action: Unknown("..value..")"
end

-- Dissect: Reference Price Action
otcmarkets_linkats_multicast_link_v4_13.reference_price_action.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.reference_price_action.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.reference_price_action.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.reference_price_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.reference_price_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price Id: Unique reference price identifier.

otcmarkets_linkats_multicast_link_v4_13.reference_price_id = {}

-- Size: Reference Price Id
otcmarkets_linkats_multicast_link_v4_13.reference_price_id.size = 4

-- Parse: Reference Price Id
otcmarkets_linkats_multicast_link_v4_13.reference_price_id.parse = TvbRange.uint

-- Display: Reference Price Id
otcmarkets_linkats_multicast_link_v4_13.reference_price_id.display = function(value)
  return "Reference Price Id: "..value
end

-- Dissect: Reference Price Id
otcmarkets_linkats_multicast_link_v4_13.reference_price_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.reference_price_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.reference_price_id.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.reference_price_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.reference_price_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reporting Status: Reporting status of the issuer.

otcmarkets_linkats_multicast_link_v4_13.reporting_status = {}

-- Size: Reporting Status
otcmarkets_linkats_multicast_link_v4_13.reporting_status.size = 1

-- Parse: Reporting Status
otcmarkets_linkats_multicast_link_v4_13.reporting_status.parse = TvbRange.string

-- Display: Reporting Status
otcmarkets_linkats_multicast_link_v4_13.reporting_status.labels = {
  ["A"] = "Reporting Status: Alternative Reporting (A)",
  ["B"] = "Reporting Status: Bank Thrift (B)",
  ["C"] = "Reporting Status: Sec Reporting Reg Cf (C)",
  ["F"] = "Reporting Status: Sec Reporting (F)",
  ["G"] = "Reporting Status: International Reporting (G)",
  ["I"] = "Reporting Status: Insurance Company (I)",
  ["N"] = "Reporting Status: No Reporting (N)",
  ["O"] = "Reporting Status: Other Reporting (O)",
  ["R"] = "Reporting Status: Finra Reporting (R)",
  ["V"] = "Reporting Status: Sec Investment Company (V)",
  ["W"] = "Reporting Status: Sec Reporting Reg A (W)",
}

otcmarkets_linkats_multicast_link_v4_13.reporting_status.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.reporting_status.labels[value] or "Reporting Status: Unknown("..value..")"
end

-- Dissect: Reporting Status
otcmarkets_linkats_multicast_link_v4_13.reporting_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.reporting_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.reporting_status.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.reporting_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.reporting_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Action: Security action indicator.

otcmarkets_linkats_multicast_link_v4_13.security_action = {}

-- Size: Security Action
otcmarkets_linkats_multicast_link_v4_13.security_action.size = 1

-- Parse: Security Action
otcmarkets_linkats_multicast_link_v4_13.security_action.parse = TvbRange.uint

-- Display: Security Action
otcmarkets_linkats_multicast_link_v4_13.security_action.labels = {
  [1] = "Security Action: Update (1)",
  [2] = "Security Action: Add (2)",
  [3] = "Security Action: Delete (3)",
  [4] = "Security Action: Spin (4)",
}

otcmarkets_linkats_multicast_link_v4_13.security_action.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.security_action.labels[value] or "Security Action: Unknown("..value..")"
end

-- Dissect: Security Action
otcmarkets_linkats_multicast_link_v4_13.security_action.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.security_action.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.security_action.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.security_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Desc: Security description.

otcmarkets_linkats_multicast_link_v4_13.security_desc = {}

-- Size: Security Desc
otcmarkets_linkats_multicast_link_v4_13.security_desc.size = 25

-- Parse: Security Desc
otcmarkets_linkats_multicast_link_v4_13.security_desc.parse = TvbRange.string

-- Display: Security Desc
otcmarkets_linkats_multicast_link_v4_13.security_desc.display = function(value)
  return "Security Desc: "..value
end

-- Dissect: Security Desc
otcmarkets_linkats_multicast_link_v4_13.security_desc.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.security_desc.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.security_desc.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.security_desc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_desc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Detail Name

otcmarkets_linkats_multicast_link_v4_13.security_detail_name = {}

-- Display: Security Detail Name
otcmarkets_linkats_multicast_link_v4_13.security_detail_name.display = function(value)
  return "Security Detail Name: "..value
end

-- Dissect runtime sized field: Security Detail Name
otcmarkets_linkats_multicast_link_v4_13.security_detail_name.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.security_detail_name.display(value, packet, parent, size)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_detail_name, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Security Detail Size: Size of the SecurityDetail field. If zero, SecurityDetail is not present.

otcmarkets_linkats_multicast_link_v4_13.security_detail_size = {}

-- Size: Security Detail Size
otcmarkets_linkats_multicast_link_v4_13.security_detail_size.size = 1

-- Parse: Security Detail Size
otcmarkets_linkats_multicast_link_v4_13.security_detail_size.parse = TvbRange.uint

-- Display: Security Detail Size
otcmarkets_linkats_multicast_link_v4_13.security_detail_size.display = function(value)
  return "Security Detail Size: "..value
end

-- Dissect: Security Detail Size
otcmarkets_linkats_multicast_link_v4_13.security_detail_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.security_detail_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.security_detail_size.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.security_detail_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_detail_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id: Unique security ID issued by OTC Markets.

otcmarkets_linkats_multicast_link_v4_13.security_id = {}

-- Size: Security Id
otcmarkets_linkats_multicast_link_v4_13.security_id.size = 4

-- Parse: Security Id
otcmarkets_linkats_multicast_link_v4_13.security_id.parse = TvbRange.uint

-- Display: Security Id
otcmarkets_linkats_multicast_link_v4_13.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
otcmarkets_linkats_multicast_link_v4_13.security_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.security_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.security_id.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Status: Current security status.

otcmarkets_linkats_multicast_link_v4_13.security_status = {}

-- Size: Security Status
otcmarkets_linkats_multicast_link_v4_13.security_status.size = 1

-- Parse: Security Status
otcmarkets_linkats_multicast_link_v4_13.security_status.parse = TvbRange.string

-- Display: Security Status
otcmarkets_linkats_multicast_link_v4_13.security_status.labels = {
  ["A"] = "Security Status: Active (A)",
  ["Q"] = "Security Status: Quote Only (Q)",
  ["S"] = "Security Status: Suspended (S)",
  ["H"] = "Security Status: Halted (H)",
  ["I"] = "Security Status: Internal Halt (I)",
  ["R"] = "Security Status: Revoked (R)",
  ["D"] = "Security Status: Deleted (D)",
}

otcmarkets_linkats_multicast_link_v4_13.security_status.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.security_status.labels[value] or "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
otcmarkets_linkats_multicast_link_v4_13.security_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.security_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.security_status.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type: Indicates the type of security.

otcmarkets_linkats_multicast_link_v4_13.security_type = {}

-- Size: Security Type
otcmarkets_linkats_multicast_link_v4_13.security_type.size = 5

-- Parse: Security Type
otcmarkets_linkats_multicast_link_v4_13.security_type.parse = TvbRange.string

-- Display: Security Type
otcmarkets_linkats_multicast_link_v4_13.security_type.labels = {
  ["CS"] = "Security Type: Common Stock (CS)",
  ["PS"] = "Security Type: Preferred Stock (PS)",
  ["RTS"] = "Security Type: Rights (RTS)",
  ["UTS"] = "Security Type: Units (UTS)",
  ["OS"] = "Security Type: Ordinary Shares (OS)",
  ["ADR"] = "Security Type: American Depository Receipts (ADR)",
  ["GDR"] = "Security Type: Global Depository Receipts (GDR)",
  ["WTS"] = "Security Type: Warrants (WTS)",
  ["OTHER"] = "Security Type: Other (OTHER)",
  ["FUND"] = "Security Type: Fund (FUND)",
  ["NYRS"] = "Security Type: New York Registry Shares (NYRS)",
  ["SP"] = "Security Type: Structured Product (SP)",
  ["ETF"] = "Security Type: Exchange Traded Fund (ETF)",
  ["CORP"] = "Security Type: Corporate Bond (CORP)",
  ["AGEN"] = "Security Type: Agency Bond (AGEN)",
  ["EQLK"] = "Security Type: Equity Linked Bond (EQLK)",
}

otcmarkets_linkats_multicast_link_v4_13.security_type.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.security_type.labels[value] or "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
otcmarkets_linkats_multicast_link_v4_13.security_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.security_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.security_type.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seq Num: Channel specific Sequence number of packet

otcmarkets_linkats_multicast_link_v4_13.seq_num = {}

-- Size: Seq Num
otcmarkets_linkats_multicast_link_v4_13.seq_num.size = 4

-- Parse: Seq Num
otcmarkets_linkats_multicast_link_v4_13.seq_num.parse = TvbRange.uint

-- Display: Seq Num
otcmarkets_linkats_multicast_link_v4_13.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
otcmarkets_linkats_multicast_link_v4_13.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.seq_num.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Name: Short name of the security.

otcmarkets_linkats_multicast_link_v4_13.short_name = {}

-- Size: Short Name
otcmarkets_linkats_multicast_link_v4_13.short_name.size = 25

-- Parse: Short Name
otcmarkets_linkats_multicast_link_v4_13.short_name.parse = TvbRange.string

-- Display: Short Name
otcmarkets_linkats_multicast_link_v4_13.short_name.display = function(value)
  return "Short Name: "..value
end

-- Dissect: Short Name
otcmarkets_linkats_multicast_link_v4_13.short_name.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.short_name.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.short_name.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.short_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.short_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size Unsigned Integer 4: Number of shares.

otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4 = {}

-- Size: Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.size = 4

-- Parse: Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.parse = TvbRange.uint

-- Display: Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.display = function(value)
  return "Size Unsigned Integer 4: "..value
end

-- Dissect: Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.size_unsigned_integer_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size Unsigned Integer 8: Number of shares, 8 decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8 = {}

-- Size: Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.size = 8

-- Parse: Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.parse = TvbRange.uint64

-- Display: Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.display = function(value)
  return "Size Unsigned Integer 8: "..value
end

-- Translate: Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.size_unsigned_integer_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin End Time Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.spin_end_time_milli = {}

-- Size: Spin End Time Milli
otcmarkets_linkats_multicast_link_v4_13.spin_end_time_milli.size = 8

-- Parse: Spin End Time Milli
otcmarkets_linkats_multicast_link_v4_13.spin_end_time_milli.parse = TvbRange.uint64

-- Dissect: Spin End Time Milli
otcmarkets_linkats_multicast_link_v4_13.spin_end_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.spin_end_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.spin_end_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_end_time_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_end_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Spin Last Seq Num: Last sequence number applied to this spin.

otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num = {}

-- Size: Spin Last Seq Num
otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.size = 4

-- Parse: Spin Last Seq Num
otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.parse = TvbRange.uint

-- Display: Spin Last Seq Num
otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.display = function(value)
  return "Spin Last Seq Num: "..value
end

-- Dissect: Spin Last Seq Num
otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_last_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Msg Ct: Total number of messages in the spin.

otcmarkets_linkats_multicast_link_v4_13.spin_msg_ct = {}

-- Size: Spin Msg Ct
otcmarkets_linkats_multicast_link_v4_13.spin_msg_ct.size = 4

-- Parse: Spin Msg Ct
otcmarkets_linkats_multicast_link_v4_13.spin_msg_ct.parse = TvbRange.uint

-- Display: Spin Msg Ct
otcmarkets_linkats_multicast_link_v4_13.spin_msg_ct.display = function(value)
  return "Spin Msg Ct: "..value
end

-- Dissect: Spin Msg Ct
otcmarkets_linkats_multicast_link_v4_13.spin_msg_ct.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.spin_msg_ct.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.spin_msg_ct.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.spin_msg_ct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_msg_ct, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Start Time Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.spin_start_time_milli = {}

-- Size: Spin Start Time Milli
otcmarkets_linkats_multicast_link_v4_13.spin_start_time_milli.size = 8

-- Parse: Spin Start Time Milli
otcmarkets_linkats_multicast_link_v4_13.spin_start_time_milli.parse = TvbRange.uint64

-- Dissect: Spin Start Time Milli
otcmarkets_linkats_multicast_link_v4_13.spin_start_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.spin_start_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.spin_start_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_start_time_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_start_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Spin Type

otcmarkets_linkats_multicast_link_v4_13.spin_type = {}

-- Size: Spin Type
otcmarkets_linkats_multicast_link_v4_13.spin_type.size = 1

-- Parse: Spin Type
otcmarkets_linkats_multicast_link_v4_13.spin_type.parse = TvbRange.uint

-- Display: Spin Type
otcmarkets_linkats_multicast_link_v4_13.spin_type.labels = {
  [1] = "Spin Type: Reference (1)",
  [2] = "Spin Type: Market Data (2)",
  [3] = "Spin Type: Opening (3)",
}

otcmarkets_linkats_multicast_link_v4_13.spin_type.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.spin_type.labels[value] or "Spin Type: Unknown("..value..")"
end

-- Dissect: Spin Type
otcmarkets_linkats_multicast_link_v4_13.spin_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.spin_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.spin_type.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.spin_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.spin_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Ticker symbol. Fixed income symbols may not have a symbol. For these securities, the
-- SecurityID or CUSIP (Reference Data Security Message) must be used as an identifier.

otcmarkets_linkats_multicast_link_v4_13.symbol = {}

-- Size: Symbol
otcmarkets_linkats_multicast_link_v4_13.symbol.size = 10

-- Parse: Symbol
otcmarkets_linkats_multicast_link_v4_13.symbol.parse = TvbRange.string

-- Display: Symbol
otcmarkets_linkats_multicast_link_v4_13.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
otcmarkets_linkats_multicast_link_v4_13.symbol.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.symbol.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.symbol.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tier: Market tier assigned by OTC Markets Group.

otcmarkets_linkats_multicast_link_v4_13.tier = {}

-- Size: Tier
otcmarkets_linkats_multicast_link_v4_13.tier.size = 1

-- Parse: Tier
otcmarkets_linkats_multicast_link_v4_13.tier.parse = TvbRange.uint

-- Display: Tier
otcmarkets_linkats_multicast_link_v4_13.tier.labels = {
  [0] = "Tier: No Tier (0)",
  [1] = "Tier: Otcqxus Premier (1)",
  [2] = "Tier: Otcqxus (2)",
  [5] = "Tier: Otcqx International Premier (5)",
  [6] = "Tier: Otcqx International (6)",
  [10] = "Tier: Otcqb (10)",
  [11] = "Tier: Otcbb Only (11)",
  [20] = "Tier: Pink Current (20)",
  [21] = "Tier: Pink Limited (21)",
  [22] = "Tier: Pink No Information (22)",
  [30] = "Tier: Grey Market (30)",
  [40] = "Tier: Expert Market (40)",
  [50] = "Tier: Otc Bonds (50)",
}

otcmarkets_linkats_multicast_link_v4_13.tier.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.tier.labels[value] or "Tier: Unknown("..value..")"
end

-- Dissect: Tier
otcmarkets_linkats_multicast_link_v4_13.tier.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.tier.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.tier.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.tier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Milli: Timestamp in milliseconds since UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.time_milli = {}

-- Size: Time Milli
otcmarkets_linkats_multicast_link_v4_13.time_milli.size = 8

-- Parse: Time Milli
otcmarkets_linkats_multicast_link_v4_13.time_milli.parse = TvbRange.uint64

-- Dissect: Time Milli
otcmarkets_linkats_multicast_link_v4_13.time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.time_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trade Action: Trade action indicator.

otcmarkets_linkats_multicast_link_v4_13.trade_action = {}

-- Size: Trade Action
otcmarkets_linkats_multicast_link_v4_13.trade_action.size = 1

-- Parse: Trade Action
otcmarkets_linkats_multicast_link_v4_13.trade_action.parse = TvbRange.uint

-- Display: Trade Action
otcmarkets_linkats_multicast_link_v4_13.trade_action.labels = {
  [2] = "Trade Action: Add (2)",
}

otcmarkets_linkats_multicast_link_v4_13.trade_action.display = function(value)
  return otcmarkets_linkats_multicast_link_v4_13.trade_action.labels[value] or "Trade Action: Unknown("..value..")"
end

-- Dissect: Trade Action
otcmarkets_linkats_multicast_link_v4_13.trade_action.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.trade_action.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.trade_action.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.trade_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Flags: Trade flags. See TradeFlag definition.

otcmarkets_linkats_multicast_link_v4_13.trade_flags = {}

-- Size: Trade Flags
otcmarkets_linkats_multicast_link_v4_13.trade_flags.size = 1

-- Parse: Trade Flags
otcmarkets_linkats_multicast_link_v4_13.trade_flags.parse = TvbRange.uint

-- Display: Trade Flags
otcmarkets_linkats_multicast_link_v4_13.trade_flags.display = function(value)
  return "Trade Flags: "..value
end

-- Dissect: Trade Flags
otcmarkets_linkats_multicast_link_v4_13.trade_flags.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.trade_flags.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.trade_flags.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.trade_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id Unsigned Integer 4: Unique Trade ID.

otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_4 = {}

-- Size: Trade Id Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_4.size = 4

-- Parse: Trade Id Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_4.parse = TvbRange.uint

-- Display: Trade Id Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_4.display = function(value)
  return "Trade Id Unsigned Integer 4: "..value
end

-- Dissect: Trade Id Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_4.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_4.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_4.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_id_unsigned_integer_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id Unsigned Integer 8: Unique Trade ID.

otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_8 = {}

-- Size: Trade Id Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_8.size = 8

-- Parse: Trade Id Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_8.parse = TvbRange.uint64

-- Display: Trade Id Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_8.display = function(value)
  return "Trade Id Unsigned Integer 8: "..value
end

-- Dissect: Trade Id Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_8.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_8.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_8.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_id_unsigned_integer_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Price: Trade price. Six decimal places assumed.

otcmarkets_linkats_multicast_link_v4_13.trade_price = {}

-- Size: Trade Price
otcmarkets_linkats_multicast_link_v4_13.trade_price.size = 8

-- Parse: Trade Price
otcmarkets_linkats_multicast_link_v4_13.trade_price.parse = TvbRange.uint64

-- Display: Trade Price
otcmarkets_linkats_multicast_link_v4_13.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
otcmarkets_linkats_multicast_link_v4_13.trade_price.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Trade Price
otcmarkets_linkats_multicast_link_v4_13.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.trade_price.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.trade_price.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.trade_price.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Size Unsigned Integer 4: Number of shares.

otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_4 = {}

-- Size: Trade Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_4.size = 4

-- Parse: Trade Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_4.parse = TvbRange.uint

-- Display: Trade Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_4.display = function(value)
  return "Trade Size Unsigned Integer 4: "..value
end

-- Dissect: Trade Size Unsigned Integer 4
otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_4.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_4.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_4.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_size_unsigned_integer_4, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Size Unsigned Integer 8: Number of shares. Eight decimal places assumed for fractional
-- shares.

otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8 = {}

-- Size: Trade Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.size = 8

-- Parse: Trade Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.parse = TvbRange.uint64

-- Display: Trade Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.display = function(value)
  return "Trade Size Unsigned Integer 8: "..value
end

-- Translate: Trade Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Trade Size Unsigned Integer 8
otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.parse(range)
  local value = otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.translate(raw)
  local display = otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_size_unsigned_integer_8, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Time Milli: Milliseconds from UTC epoch.

otcmarkets_linkats_multicast_link_v4_13.trade_time_milli = {}

-- Size: Trade Time Milli
otcmarkets_linkats_multicast_link_v4_13.trade_time_milli.size = 8

-- Parse: Trade Time Milli
otcmarkets_linkats_multicast_link_v4_13.trade_time_milli.parse = TvbRange.uint64

-- Dissect: Trade Time Milli
otcmarkets_linkats_multicast_link_v4_13.trade_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.trade_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.trade_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_time_milli
  if otcmarkets_linkats_multicast_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Venue: Executing venue. For the Trade Channel this is always ATS.

otcmarkets_linkats_multicast_link_v4_13.venue = {}

-- Size: Venue
otcmarkets_linkats_multicast_link_v4_13.venue.size = 3

-- Parse: Venue
otcmarkets_linkats_multicast_link_v4_13.venue.parse = TvbRange.string

-- Display: Venue
otcmarkets_linkats_multicast_link_v4_13.venue.display = function(value)
  return "Venue: "..value
end

-- Dissect: Venue
otcmarkets_linkats_multicast_link_v4_13.venue.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_multicast_link_v4_13.venue.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_multicast_link_v4_13.venue.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_multicast_link_v4_13.venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.venue, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect OtcMarkets LinkAts Multicast Link 4.13
-----------------------------------------------------------------------

-- ***********************************************************************
-- Issuer

otcmarkets_linkats_multicast_link_v4_13.issuer = {}

-- Calculate size of: Issuer
otcmarkets_linkats_multicast_link_v4_13.issuer.size = function(buffer, offset)
  local index = 0

  index = index + otcmarkets_linkats_multicast_link_v4_13.issuer_size.size

  local issuer_size = buffer(offset + 0, 1):uint()

  if issuer_size > 0 then
    -- Parse runtime size of: Issuer Name
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Issuer
otcmarkets_linkats_multicast_link_v4_13.issuer.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Issuer
otcmarkets_linkats_multicast_link_v4_13.issuer.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Issuer Size: Unsigned Integer
  index, issuer_size = otcmarkets_linkats_multicast_link_v4_13.issuer_size.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Issuer Name
  local issuer_name = nil

  local issuer_name_exists = issuer_size > 0

  if issuer_name_exists then

    -- Runtime Size Of: Issuer Name
    index, issuer_name = otcmarkets_linkats_multicast_link_v4_13.issuer_name.dissect(buffer, index, packet, parent, issuer_size)
  end

  return index
end

-- Dissect: Issuer
otcmarkets_linkats_multicast_link_v4_13.issuer.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.issuer, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.issuer.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.issuer.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.issuer.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Detail

otcmarkets_linkats_multicast_link_v4_13.security_detail = {}

-- Calculate size of: Security Detail
otcmarkets_linkats_multicast_link_v4_13.security_detail.size = function(buffer, offset)
  local index = 0

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_detail_size.size

  local security_detail_size = buffer(offset + 0, 1):uint()

  if security_detail_size > 0 then
    -- Parse runtime size of: Security Detail Name
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Security Detail
otcmarkets_linkats_multicast_link_v4_13.security_detail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Detail
otcmarkets_linkats_multicast_link_v4_13.security_detail.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Detail Size: Unsigned Integer
  index, security_detail_size = otcmarkets_linkats_multicast_link_v4_13.security_detail_size.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Security Detail Name
  local security_detail_name = nil

  local security_detail_name_exists = security_detail_size > 0

  if security_detail_name_exists then

    -- Runtime Size Of: Security Detail Name
    index, security_detail_name = otcmarkets_linkats_multicast_link_v4_13.security_detail_name.dissect(buffer, index, packet, parent, security_detail_size)
  end

  return index
end

-- Dissect: Security Detail
otcmarkets_linkats_multicast_link_v4_13.security_detail.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_detail, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.security_detail.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.security_detail.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.security_detail.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Extended Security Flags: notes security level attributes

otcmarkets_linkats_multicast_link_v4_13.extended_security_flags = {}

-- Size: Extended Security Flags
otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.size = 2

-- Parse: Extended Security Flags
otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.parse = TvbRange.uint

-- Display: Extended Security Flags
otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Proprietary Quote Eligible flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Proprietary Quote Eligible"
  end
  -- Is Caveat Emptor Warning flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Caveat Emptor Warning"
  end
  -- Is Qualified Institutional Buyers Only flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Qualified Institutional Buyers Only"
  end
  -- Is Unsolicited Only flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Unsolicited Only"
  end
  -- Is Multiplier Flag flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Multiplier Flag"
  end
  -- Is Otc Link Ecn Eligible flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Otc Link Ecn Eligible"
  end
  -- Is Otc Link Messaging Disabled flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Otc Link Messaging Disabled"
  end
  -- Is Saturation Eligible flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Saturation Eligible"
  end
  -- Is Investment Grade flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Investment Grade"
  end
  -- Is Trading Flat flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Trading Flat"
  end
  -- Is Callable flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Callable"
  end
  -- Is Trades In Fractions flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Trades In Fractions"
  end
  -- Is Tokenized Security flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Tokenized Security"
  end
  -- Is Tokenized Security Orf Reportable flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Tokenized Security Orf Reportable"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Extended Security Flags
otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.bits = function(range, value, packet, parent)

  -- Proprietary Quote Eligible: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.proprietary_quote_eligible, range, value)

  -- Caveat Emptor Warning: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.caveat_emptor_warning, range, value)

  -- Qualified Institutional Buyers Only: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.qualified_institutional_buyers_only, range, value)

  -- Unsolicited Only: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.unsolicited_only, range, value)

  -- Multiplier Flag: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.multiplier_flag, range, value)

  -- Otc Link Ecn Eligible: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.otc_link_ecn_eligible, range, value)

  -- Otc Link Messaging Disabled: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.otc_link_messaging_disabled, range, value)

  -- Saturation Eligible: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.saturation_eligible, range, value)

  -- Investment Grade: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.investment_grade, range, value)

  -- Trading Flat: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trading_flat, range, value)

  -- Callable: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.callable, range, value)

  -- Trades In Fractions: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trades_in_fractions, range, value)

  -- Tokenized Security: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.tokenized_security, range, value)

  -- Tokenized Security Orf Reportable: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.tokenized_security_orf_reportable, range, value)

  -- Reserved 2: 2 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.reserved_2, range, value)
end

-- Dissect: Extended Security Flags
otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.size
  local range = buffer(offset, size)
  local value = otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_security_flags, range, display)

  if show.structs then
    otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Fractional Extended Security No Cusip Message: Fractional extended security attribute information
-- for OTC Markets securities, without CUSIP.

otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_no_cusip_message = {}

-- Calculate size of: Fractional Extended Security No Cusip Message
otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_no_cusip_message.size = function(buffer, offset)
  local index = 0

  index = index + otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.symbol.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.last_update_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_action.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_desc.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.short_name.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.asset_class.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_type.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.primary_market.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_id.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.tier.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.reporting_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.disclosure_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.par_value.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.coupon.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.adr_ratio.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.adr_level.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_detail.size(buffer, offset + index)

  index = index + otcmarkets_linkats_multicast_link_v4_13.issuer.size(buffer, offset + index)

  index = index + otcmarkets_linkats_multicast_link_v4_13.min_notional_value.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.min_quote_size.size

  return index
end

-- Display: Fractional Extended Security No Cusip Message
otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_no_cusip_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Extended Security No Cusip Message
otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_no_cusip_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Symbol: UTF-8
  index, symbol = otcmarkets_linkats_multicast_link_v4_13.symbol.dissect(buffer, index, packet, parent)

  -- Last Update Milli: Unsigned Integer
  index, last_update_milli = otcmarkets_linkats_multicast_link_v4_13.last_update_milli.dissect(buffer, index, packet, parent)

  -- Security Action: Unsigned Integer
  index, security_action = otcmarkets_linkats_multicast_link_v4_13.security_action.dissect(buffer, index, packet, parent)

  -- Otc Issuer Id: Unsigned Integer
  index, otc_issuer_id = otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.dissect(buffer, index, packet, parent)

  -- Security Desc: UTF-8
  index, security_desc = otcmarkets_linkats_multicast_link_v4_13.security_desc.dissect(buffer, index, packet, parent)

  -- Short Name: UTF-8
  index, short_name = otcmarkets_linkats_multicast_link_v4_13.short_name.dissect(buffer, index, packet, parent)

  -- Asset Class: Unsigned Integer
  index, asset_class = otcmarkets_linkats_multicast_link_v4_13.asset_class.dissect(buffer, index, packet, parent)

  -- Security Type: UTF-8
  index, security_type = otcmarkets_linkats_multicast_link_v4_13.security_type.dissect(buffer, index, packet, parent)

  -- Primary Market: UTF-8
  index, primary_market = otcmarkets_linkats_multicast_link_v4_13.primary_market.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Extended Security Flags: Struct of 15 fields
  index, extended_security_flags = otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.dissect(buffer, index, packet, parent)

  -- Tier: Unsigned Integer
  index, tier = otcmarkets_linkats_multicast_link_v4_13.tier.dissect(buffer, index, packet, parent)

  -- Reporting Status: UTF-8
  index, reporting_status = otcmarkets_linkats_multicast_link_v4_13.reporting_status.dissect(buffer, index, packet, parent)

  -- Disclosure Status: Unsigned Integer
  index, disclosure_status = otcmarkets_linkats_multicast_link_v4_13.disclosure_status.dissect(buffer, index, packet, parent)

  -- Security Status: UTF-8
  index, security_status = otcmarkets_linkats_multicast_link_v4_13.security_status.dissect(buffer, index, packet, parent)

  -- Par Value: Unsigned Integer
  index, par_value = otcmarkets_linkats_multicast_link_v4_13.par_value.dissect(buffer, index, packet, parent)

  -- Coupon: Unsigned Integer
  index, coupon = otcmarkets_linkats_multicast_link_v4_13.coupon.dissect(buffer, index, packet, parent)

  -- Maturity Date Milli: Unsigned Integer
  index, maturity_date_milli = otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.dissect(buffer, index, packet, parent)

  -- Callable Date Milli: Unsigned Integer
  index, callable_date_milli = otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.dissect(buffer, index, packet, parent)

  -- Adr Ratio: Unsigned Integer
  index, adr_ratio = otcmarkets_linkats_multicast_link_v4_13.adr_ratio.dissect(buffer, index, packet, parent)

  -- Adr Level: UTF-8
  index, adr_level = otcmarkets_linkats_multicast_link_v4_13.adr_level.dissect(buffer, index, packet, parent)

  -- Security Detail: Struct of 2 fields
  index, security_detail = otcmarkets_linkats_multicast_link_v4_13.security_detail.dissect(buffer, index, packet, parent)

  -- Issuer: Struct of 2 fields
  index, issuer = otcmarkets_linkats_multicast_link_v4_13.issuer.dissect(buffer, index, packet, parent)

  -- Min Notional Value: Unsigned Integer
  index, min_notional_value = otcmarkets_linkats_multicast_link_v4_13.min_notional_value.dissect(buffer, index, packet, parent)

  -- Min Quote Size: Unsigned Integer
  index, min_quote_size = otcmarkets_linkats_multicast_link_v4_13.min_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Extended Security No Cusip Message
otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_no_cusip_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_extended_security_no_cusip_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_no_cusip_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_no_cusip_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_no_cusip_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Extended Security Message: Fractional extended security attribute information for OTC
-- Markets securities.

otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_message = {}

-- Calculate size of: Fractional Extended Security Message
otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_message.size = function(buffer, offset)
  local index = 0

  index = index + otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.symbol.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.last_update_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_action.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_desc.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.short_name.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.asset_class.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_type.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.primary_market.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_id.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.tier.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.reporting_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.disclosure_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.par_value.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.coupon.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.adr_ratio.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.adr_level.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_detail.size(buffer, offset + index)

  index = index + otcmarkets_linkats_multicast_link_v4_13.issuer.size(buffer, offset + index)

  index = index + otcmarkets_linkats_multicast_link_v4_13.cusip.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.min_notional_value.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.min_quote_size.size

  return index
end

-- Display: Fractional Extended Security Message
otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Extended Security Message
otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Symbol: UTF-8
  index, symbol = otcmarkets_linkats_multicast_link_v4_13.symbol.dissect(buffer, index, packet, parent)

  -- Last Update Milli: Unsigned Integer
  index, last_update_milli = otcmarkets_linkats_multicast_link_v4_13.last_update_milli.dissect(buffer, index, packet, parent)

  -- Security Action: Unsigned Integer
  index, security_action = otcmarkets_linkats_multicast_link_v4_13.security_action.dissect(buffer, index, packet, parent)

  -- Otc Issuer Id: Unsigned Integer
  index, otc_issuer_id = otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.dissect(buffer, index, packet, parent)

  -- Security Desc: UTF-8
  index, security_desc = otcmarkets_linkats_multicast_link_v4_13.security_desc.dissect(buffer, index, packet, parent)

  -- Short Name: UTF-8
  index, short_name = otcmarkets_linkats_multicast_link_v4_13.short_name.dissect(buffer, index, packet, parent)

  -- Asset Class: Unsigned Integer
  index, asset_class = otcmarkets_linkats_multicast_link_v4_13.asset_class.dissect(buffer, index, packet, parent)

  -- Security Type: UTF-8
  index, security_type = otcmarkets_linkats_multicast_link_v4_13.security_type.dissect(buffer, index, packet, parent)

  -- Primary Market: UTF-8
  index, primary_market = otcmarkets_linkats_multicast_link_v4_13.primary_market.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Extended Security Flags: Struct of 15 fields
  index, extended_security_flags = otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.dissect(buffer, index, packet, parent)

  -- Tier: Unsigned Integer
  index, tier = otcmarkets_linkats_multicast_link_v4_13.tier.dissect(buffer, index, packet, parent)

  -- Reporting Status: UTF-8
  index, reporting_status = otcmarkets_linkats_multicast_link_v4_13.reporting_status.dissect(buffer, index, packet, parent)

  -- Disclosure Status: Unsigned Integer
  index, disclosure_status = otcmarkets_linkats_multicast_link_v4_13.disclosure_status.dissect(buffer, index, packet, parent)

  -- Security Status: UTF-8
  index, security_status = otcmarkets_linkats_multicast_link_v4_13.security_status.dissect(buffer, index, packet, parent)

  -- Par Value: Unsigned Integer
  index, par_value = otcmarkets_linkats_multicast_link_v4_13.par_value.dissect(buffer, index, packet, parent)

  -- Coupon: Unsigned Integer
  index, coupon = otcmarkets_linkats_multicast_link_v4_13.coupon.dissect(buffer, index, packet, parent)

  -- Maturity Date Milli: Unsigned Integer
  index, maturity_date_milli = otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.dissect(buffer, index, packet, parent)

  -- Callable Date Milli: Unsigned Integer
  index, callable_date_milli = otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.dissect(buffer, index, packet, parent)

  -- Adr Ratio: Unsigned Integer
  index, adr_ratio = otcmarkets_linkats_multicast_link_v4_13.adr_ratio.dissect(buffer, index, packet, parent)

  -- Adr Level: UTF-8
  index, adr_level = otcmarkets_linkats_multicast_link_v4_13.adr_level.dissect(buffer, index, packet, parent)

  -- Security Detail: Struct of 2 fields
  index, security_detail = otcmarkets_linkats_multicast_link_v4_13.security_detail.dissect(buffer, index, packet, parent)

  -- Issuer: Struct of 2 fields
  index, issuer = otcmarkets_linkats_multicast_link_v4_13.issuer.dissect(buffer, index, packet, parent)

  -- Cusip: UTF-8
  index, cusip = otcmarkets_linkats_multicast_link_v4_13.cusip.dissect(buffer, index, packet, parent)

  -- Min Notional Value: Unsigned Integer
  index, min_notional_value = otcmarkets_linkats_multicast_link_v4_13.min_notional_value.dissect(buffer, index, packet, parent)

  -- Min Quote Size: Unsigned Integer
  index, min_quote_size = otcmarkets_linkats_multicast_link_v4_13.min_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Extended Security Message
otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_extended_security_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Flags: Notes security level attributes

otcmarkets_linkats_multicast_link_v4_13.security_flags = {}

-- Size: Security Flags
otcmarkets_linkats_multicast_link_v4_13.security_flags.size = 1

-- Parse: Security Flags
otcmarkets_linkats_multicast_link_v4_13.security_flags.parse = TvbRange.le_uint

-- Display: Security Flags
otcmarkets_linkats_multicast_link_v4_13.security_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Proprietary Quote Eligible flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Proprietary Quote Eligible"
  end
  -- Is Caveat Emptor Warning flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Caveat Emptor Warning"
  end
  -- Is Qualified Institutional Buyers Only flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Qualified Institutional Buyers Only"
  end
  -- Is Unsolicited Only flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Unsolicited Only"
  end
  -- Is Multiplier Flag flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Multiplier Flag"
  end
  -- Is Otc Link Ecn Eligible flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Otc Link Ecn Eligible"
  end
  -- Is Otc Link Messaging Disabled flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Otc Link Messaging Disabled"
  end
  -- Is Saturation Eligible flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Saturation Eligible"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Flags
otcmarkets_linkats_multicast_link_v4_13.security_flags.bits = function(range, value, packet, parent)

  -- Proprietary Quote Eligible: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.proprietary_quote_eligible, range, value)

  -- Caveat Emptor Warning: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.caveat_emptor_warning, range, value)

  -- Qualified Institutional Buyers Only: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.qualified_institutional_buyers_only, range, value)

  -- Unsolicited Only: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.unsolicited_only, range, value)

  -- Multiplier Flag: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.multiplier_flag, range, value)

  -- Otc Link Ecn Eligible: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.otc_link_ecn_eligible, range, value)

  -- Otc Link Messaging Disabled: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.otc_link_messaging_disabled, range, value)

  -- Saturation Eligible: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.saturation_eligible, range, value)
end

-- Dissect: Security Flags
otcmarkets_linkats_multicast_link_v4_13.security_flags.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_linkats_multicast_link_v4_13.security_flags.size
  local range = buffer(offset, size)
  local value = otcmarkets_linkats_multicast_link_v4_13.security_flags.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.security_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_flags, range, display)

  if show.structs then
    otcmarkets_linkats_multicast_link_v4_13.security_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Fractional Security Message: The Security Message is included in all the quote channels and
-- provides basic security attribute information.

otcmarkets_linkats_multicast_link_v4_13.fractional_security_message = {}

-- Size: Fractional Security Message
otcmarkets_linkats_multicast_link_v4_13.fractional_security_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.symbol.size + 
  otcmarkets_linkats_multicast_link_v4_13.last_update_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_action.size + 
  otcmarkets_linkats_multicast_link_v4_13.asset_class.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.tier.size + 
  otcmarkets_linkats_multicast_link_v4_13.reporting_status.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_status.size + 
  otcmarkets_linkats_multicast_link_v4_13.min_notional_value.size + 
  otcmarkets_linkats_multicast_link_v4_13.min_quote_size.size

-- Display: Fractional Security Message
otcmarkets_linkats_multicast_link_v4_13.fractional_security_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Security Message
otcmarkets_linkats_multicast_link_v4_13.fractional_security_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Symbol: UTF-8
  index, symbol = otcmarkets_linkats_multicast_link_v4_13.symbol.dissect(buffer, index, packet, parent)

  -- Last Update Milli: Unsigned Integer
  index, last_update_milli = otcmarkets_linkats_multicast_link_v4_13.last_update_milli.dissect(buffer, index, packet, parent)

  -- Security Action: Unsigned Integer
  index, security_action = otcmarkets_linkats_multicast_link_v4_13.security_action.dissect(buffer, index, packet, parent)

  -- Asset Class: Unsigned Integer
  index, asset_class = otcmarkets_linkats_multicast_link_v4_13.asset_class.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Security Flags: Struct of 8 fields
  index, security_flags = otcmarkets_linkats_multicast_link_v4_13.security_flags.dissect(buffer, index, packet, parent)

  -- Tier: Unsigned Integer
  index, tier = otcmarkets_linkats_multicast_link_v4_13.tier.dissect(buffer, index, packet, parent)

  -- Reporting Status: UTF-8
  index, reporting_status = otcmarkets_linkats_multicast_link_v4_13.reporting_status.dissect(buffer, index, packet, parent)

  -- Security Status: UTF-8
  index, security_status = otcmarkets_linkats_multicast_link_v4_13.security_status.dissect(buffer, index, packet, parent)

  -- Min Notional Value: Unsigned Integer
  index, min_notional_value = otcmarkets_linkats_multicast_link_v4_13.min_notional_value.dissect(buffer, index, packet, parent)

  -- Min Quote Size: Unsigned Integer
  index, min_quote_size = otcmarkets_linkats_multicast_link_v4_13.min_quote_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Security Message
otcmarkets_linkats_multicast_link_v4_13.fractional_security_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_security_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.fractional_security_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.fractional_security_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.fractional_security_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Flags: Quote Information

otcmarkets_linkats_multicast_link_v4_13.quote_flags = {}

-- Size: Quote Flags
otcmarkets_linkats_multicast_link_v4_13.quote_flags.size = 1

-- Parse: Quote Flags
otcmarkets_linkats_multicast_link_v4_13.quote_flags.parse = TvbRange.le_uint

-- Display: Quote Flags
otcmarkets_linkats_multicast_link_v4_13.quote_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Update Side flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Update Side"
  end
  -- Is State flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "State"
  end
  -- Is Ask Unsolicited flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Ask Unsolicited"
  end
  -- Is Ask Priced flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Ask Priced"
  end
  -- Is Ask Bid Wanted flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Ask Bid Wanted"
  end
  -- Is Bid Unsolicited flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Bid Unsolicited"
  end
  -- Is Bid Priced flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Bid Priced"
  end
  -- Is Bid Ask Wanted flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Bid Ask Wanted"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Quote Flags
otcmarkets_linkats_multicast_link_v4_13.quote_flags.bits = function(range, value, packet, parent)

  -- Update Side: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.update_side, range, value)

  -- State: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.state, range, value)

  -- Ask Unsolicited: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_unsolicited, range, value)

  -- Ask Priced: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_priced, range, value)

  -- Ask Bid Wanted: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.ask_bid_wanted, range, value)

  -- Bid Unsolicited: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_unsolicited, range, value)

  -- Bid Priced: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_priced, range, value)

  -- Bid Ask Wanted: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_ask_wanted, range, value)
end

-- Dissect: Quote Flags
otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_linkats_multicast_link_v4_13.quote_flags.size
  local range = buffer(offset, size)
  local value = otcmarkets_linkats_multicast_link_v4_13.quote_flags.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.quote_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_flags, range, display)

  if show.structs then
    otcmarkets_linkats_multicast_link_v4_13.quote_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Fractional Inside Update Message: Quote update information for the Quote Inside channel and the
-- Quote Inside with Global OTC data channel.

otcmarkets_linkats_multicast_link_v4_13.fractional_inside_update_message = {}

-- Size: Fractional Inside Update Message
otcmarkets_linkats_multicast_link_v4_13.fractional_inside_update_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.inside_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.fractional_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.size + 
  otcmarkets_linkats_multicast_link_v4_13.inside_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.size

-- Display: Fractional Inside Update Message
otcmarkets_linkats_multicast_link_v4_13.fractional_inside_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Inside Update Message
otcmarkets_linkats_multicast_link_v4_13.fractional_inside_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Inside Id: Unsigned Integer
  index, inside_id = otcmarkets_linkats_multicast_link_v4_13.inside_id.dissect(buffer, index, packet, parent)

  -- Quote Flags: Struct of 8 fields
  index, quote_flags = otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect(buffer, index, packet, parent)

  -- Fractional Price: Unsigned Integer
  index, fractional_price = otcmarkets_linkats_multicast_link_v4_13.fractional_price.dissect(buffer, index, packet, parent)

  -- Size Unsigned Integer 8: Unsigned Integer
  index, size_unsigned_integer_8 = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.dissect(buffer, index, packet, parent)

  -- Inside Time Milli: Unsigned Integer
  index, inside_time_milli = otcmarkets_linkats_multicast_link_v4_13.inside_time_milli.dissect(buffer, index, packet, parent)

  -- Num Priced Mp: Unsigned Integer
  index, num_priced_mp = otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Inside Update Message
otcmarkets_linkats_multicast_link_v4_13.fractional_inside_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_inside_update_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.fractional_inside_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.fractional_inside_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.fractional_inside_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Inside Message: This message is sent on the Quote Inside Channel and the Quote Inside
-- with Global OTC data channel.

otcmarkets_linkats_multicast_link_v4_13.fractional_inside_message = {}

-- Size: Fractional Inside Message
otcmarkets_linkats_multicast_link_v4_13.fractional_inside_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.inside_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.inside_action.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.size

-- Display: Fractional Inside Message
otcmarkets_linkats_multicast_link_v4_13.fractional_inside_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Inside Message
otcmarkets_linkats_multicast_link_v4_13.fractional_inside_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Inside Id: Unsigned Integer
  index, inside_id = otcmarkets_linkats_multicast_link_v4_13.inside_id.dissect(buffer, index, packet, parent)

  -- Inside Action: Unsigned Integer
  index, inside_action = otcmarkets_linkats_multicast_link_v4_13.inside_action.dissect(buffer, index, packet, parent)

  -- Quote Flags: Struct of 8 fields
  index, quote_flags = otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Fractional Ask Price: Unsigned Integer
  index, fractional_ask_price = otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size Unsigned Integer 8: Unsigned Integer
  index, ask_size_unsigned_integer_8 = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.dissect(buffer, index, packet, parent)

  -- Ask Time Milli: Unsigned Integer
  index, ask_time_milli = otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.dissect(buffer, index, packet, parent)

  -- Fractional Bid Price: Unsigned Integer
  index, fractional_bid_price = otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size Unsigned Integer 8: Unsigned Integer
  index, bid_size_unsigned_integer_8 = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.dissect(buffer, index, packet, parent)

  -- Bid Time Milli: Unsigned Integer
  index, bid_time_milli = otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.dissect(buffer, index, packet, parent)

  -- Ask Num Priced Mp: Unsigned Integer
  index, ask_num_priced_mp = otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.dissect(buffer, index, packet, parent)

  -- Bid Num Priced Mp: Unsigned Integer
  index, bid_num_priced_mp = otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Inside Message
otcmarkets_linkats_multicast_link_v4_13.fractional_inside_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_inside_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.fractional_inside_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.fractional_inside_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.fractional_inside_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Extended Quote Flags: Extended Quote Information

otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags = {}

-- Size: Extended Quote Flags
otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.size = 1

-- Parse: Extended Quote Flags
otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.parse = TvbRange.le_uint

-- Display: Extended Quote Flags
otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Quote Saturated flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Quote Saturated"
  end
  -- Is Bid Auto Ex flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Bid Auto Ex"
  end
  -- Is Offer Auto Ex flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Offer Auto Ex"
  end
  -- Is Nms Conditional Quote flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Nms Conditional Quote"
  end
  -- Is Accepts Fractional Trade Messages Flag flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Accepts Fractional Trade Messages Flag"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Extended Quote Flags
otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.bits = function(range, value, packet, parent)

  -- Quote Saturated: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_saturated, range, value)

  -- Bid Auto Ex: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.bid_auto_ex, range, value)

  -- Offer Auto Ex: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.offer_auto_ex, range, value)

  -- Nms Conditional Quote: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.nms_conditional_quote, range, value)

  -- Accepts Fractional Trade Messages Flag: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.accepts_fractional_trade_messages_flag, range, value)

  -- Reserved 3: 3 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.reserved_3, range, value)
end

-- Dissect: Extended Quote Flags
otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.size
  local range = buffer(offset, size)
  local value = otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_quote_flags, range, display)

  if show.structs then
    otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Fractional Quote Update Message: Quote update information for the Quote Book channel and the
-- Quote Book with Global OTC data channel.

otcmarkets_linkats_multicast_link_v4_13.fractional_quote_update_message = {}

-- Size: Fractional Quote Update Message
otcmarkets_linkats_multicast_link_v4_13.fractional_quote_update_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.fractional_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.size + 
  otcmarkets_linkats_multicast_link_v4_13.qap.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.size

-- Display: Fractional Quote Update Message
otcmarkets_linkats_multicast_link_v4_13.fractional_quote_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Quote Update Message
otcmarkets_linkats_multicast_link_v4_13.fractional_quote_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Quote Id: Unsigned Integer
  index, quote_id = otcmarkets_linkats_multicast_link_v4_13.quote_id.dissect(buffer, index, packet, parent)

  -- Quote Flags: Struct of 8 fields
  index, quote_flags = otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect(buffer, index, packet, parent)

  -- Fractional Price: Unsigned Integer
  index, fractional_price = otcmarkets_linkats_multicast_link_v4_13.fractional_price.dissect(buffer, index, packet, parent)

  -- Size Unsigned Integer 8: Unsigned Integer
  index, size_unsigned_integer_8 = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_8.dissect(buffer, index, packet, parent)

  -- Qap: Integer
  index, qap = otcmarkets_linkats_multicast_link_v4_13.qap.dissect(buffer, index, packet, parent)

  -- Quote Time Milli: Unsigned Integer
  index, quote_time_milli = otcmarkets_linkats_multicast_link_v4_13.quote_time_milli.dissect(buffer, index, packet, parent)

  -- Quote Reference Id: Unsigned Integer
  index, quote_reference_id = otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.dissect(buffer, index, packet, parent)

  -- Extended Quote Flags: Struct of 6 fields
  index, extended_quote_flags = otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Quote Update Message
otcmarkets_linkats_multicast_link_v4_13.fractional_quote_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_quote_update_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.fractional_quote_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.fractional_quote_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.fractional_quote_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fractional Quote Message: This message is sent on the Quote Book channel and the Quote Book with
-- Global OTC data channel.

otcmarkets_linkats_multicast_link_v4_13.fractional_quote_message = {}

-- Size: Fractional Quote Message
otcmarkets_linkats_multicast_link_v4_13.fractional_quote_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_action.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.mpid.size + 
  otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_qap.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_qap.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.size

-- Display: Fractional Quote Message
otcmarkets_linkats_multicast_link_v4_13.fractional_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fractional Quote Message
otcmarkets_linkats_multicast_link_v4_13.fractional_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Quote Id: Unsigned Integer
  index, quote_id = otcmarkets_linkats_multicast_link_v4_13.quote_id.dissect(buffer, index, packet, parent)

  -- Quote Action: Unsigned Integer
  index, quote_action = otcmarkets_linkats_multicast_link_v4_13.quote_action.dissect(buffer, index, packet, parent)

  -- Quote Flags: Struct of 8 fields
  index, quote_flags = otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Mpid: UTF-8
  index, mpid = otcmarkets_linkats_multicast_link_v4_13.mpid.dissect(buffer, index, packet, parent)

  -- Fractional Ask Price: Unsigned Integer
  index, fractional_ask_price = otcmarkets_linkats_multicast_link_v4_13.fractional_ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size Unsigned Integer 8: Unsigned Integer
  index, ask_size_unsigned_integer_8 = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_8.dissect(buffer, index, packet, parent)

  -- Ask Qap: Integer
  index, ask_qap = otcmarkets_linkats_multicast_link_v4_13.ask_qap.dissect(buffer, index, packet, parent)

  -- Ask Time Milli: Unsigned Integer
  index, ask_time_milli = otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.dissect(buffer, index, packet, parent)

  -- Fractional Bid Price: Unsigned Integer
  index, fractional_bid_price = otcmarkets_linkats_multicast_link_v4_13.fractional_bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size Unsigned Integer 8: Unsigned Integer
  index, bid_size_unsigned_integer_8 = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_8.dissect(buffer, index, packet, parent)

  -- Bid Qap: Integer
  index, bid_qap = otcmarkets_linkats_multicast_link_v4_13.bid_qap.dissect(buffer, index, packet, parent)

  -- Bid Time Milli: Unsigned Integer
  index, bid_time_milli = otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.dissect(buffer, index, packet, parent)

  -- Quote Reference Id: Unsigned Integer
  index, quote_reference_id = otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.dissect(buffer, index, packet, parent)

  -- Extended Quote Flags: Struct of 6 fields
  index, extended_quote_flags = otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fractional Quote Message
otcmarkets_linkats_multicast_link_v4_13.fractional_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.fractional_quote_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.fractional_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.fractional_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.fractional_quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Status: Trade Status Information

otcmarkets_linkats_multicast_link_v4_13.trade_status = {}

-- Size: Trade Status
otcmarkets_linkats_multicast_link_v4_13.trade_status.size = 1

-- Parse: Trade Status
otcmarkets_linkats_multicast_link_v4_13.trade_status.parse = TvbRange.le_uint

-- Display: Trade Status
otcmarkets_linkats_multicast_link_v4_13.trade_status.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Irregular flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Irregular"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Trade Status
otcmarkets_linkats_multicast_link_v4_13.trade_status.bits = function(range, value, packet, parent)

  -- Irregular: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.irregular, range, value)

  -- Reserved 7: 7 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.reserved_7, range, value)
end

-- Dissect: Trade Status
otcmarkets_linkats_multicast_link_v4_13.trade_status.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_linkats_multicast_link_v4_13.trade_status.size
  local range = buffer(offset, size)
  local value = otcmarkets_linkats_multicast_link_v4_13.trade_status.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.trade_status.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_status, range, display)

  if show.structs then
    otcmarkets_linkats_multicast_link_v4_13.trade_status.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Extended Trade Message: Extended Trade Channel message. Created for every trade that occurs on
-- OTC Markets OTC Link ATS, OTC Link ECN, and OTC Link NQB platforms. Differs from Trade in that
-- TradeID is 8 bytes, and TradeSize and TradePrice are 8 bytes with 8 decimal places assumed for
-- fractional shares.

otcmarkets_linkats_multicast_link_v4_13.extended_trade_message = {}

-- Size: Extended Trade Message
otcmarkets_linkats_multicast_link_v4_13.extended_trade_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_8.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_action.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_status.size + 
  otcmarkets_linkats_multicast_link_v4_13.venue.size + 
  otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.size + 
  otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_time_milli.size

-- Display: Extended Trade Message
otcmarkets_linkats_multicast_link_v4_13.extended_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Trade Message
otcmarkets_linkats_multicast_link_v4_13.extended_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id Unsigned Integer 8: Unsigned Integer
  index, trade_id_unsigned_integer_8 = otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_8.dissect(buffer, index, packet, parent)

  -- Trade Action: Unsigned Integer
  index, trade_action = otcmarkets_linkats_multicast_link_v4_13.trade_action.dissect(buffer, index, packet, parent)

  -- Trade Flags: Unsigned Integer
  index, trade_flags = otcmarkets_linkats_multicast_link_v4_13.trade_flags.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Trade Status: Struct of 2 fields
  index, trade_status = otcmarkets_linkats_multicast_link_v4_13.trade_status.dissect(buffer, index, packet, parent)

  -- Venue: UTF-8
  index, venue = otcmarkets_linkats_multicast_link_v4_13.venue.dissect(buffer, index, packet, parent)

  -- Deprecated Utf 85: UTF-8
  index, deprecated_utf_85 = otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.dissect(buffer, index, packet, parent)

  -- Extended Trade Price: Unsigned Integer
  index, extended_trade_price = otcmarkets_linkats_multicast_link_v4_13.extended_trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size Unsigned Integer 8: Unsigned Integer
  index, trade_size_unsigned_integer_8 = otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_8.dissect(buffer, index, packet, parent)

  -- Trade Time Milli: Unsigned Integer
  index, trade_time_milli = otcmarkets_linkats_multicast_link_v4_13.trade_time_milli.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Extended Trade Message
otcmarkets_linkats_multicast_link_v4_13.extended_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_trade_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.extended_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.extended_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.extended_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Message: A Trade Message is created for every trade that occurs on OTC Markets OTC Link
-- ATS.

otcmarkets_linkats_multicast_link_v4_13.trade_message = {}

-- Size: Trade Message
otcmarkets_linkats_multicast_link_v4_13.trade_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_action.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_status.size + 
  otcmarkets_linkats_multicast_link_v4_13.venue.size + 
  otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.trade_time_milli.size

-- Display: Trade Message
otcmarkets_linkats_multicast_link_v4_13.trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Message
otcmarkets_linkats_multicast_link_v4_13.trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Trade Id Unsigned Integer 4: Unsigned Integer
  index, trade_id_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.trade_id_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Trade Action: Unsigned Integer
  index, trade_action = otcmarkets_linkats_multicast_link_v4_13.trade_action.dissect(buffer, index, packet, parent)

  -- Trade Flags: Unsigned Integer
  index, trade_flags = otcmarkets_linkats_multicast_link_v4_13.trade_flags.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Trade Status: Struct of 2 fields
  index, trade_status = otcmarkets_linkats_multicast_link_v4_13.trade_status.dissect(buffer, index, packet, parent)

  -- Venue: UTF-8
  index, venue = otcmarkets_linkats_multicast_link_v4_13.venue.dissect(buffer, index, packet, parent)

  -- Deprecated Utf 85: UTF-8
  index, deprecated_utf_85 = otcmarkets_linkats_multicast_link_v4_13.deprecated_utf_85.dissect(buffer, index, packet, parent)

  -- Trade Price: Unsigned Integer
  index, trade_price = otcmarkets_linkats_multicast_link_v4_13.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Size Unsigned Integer 4: Unsigned Integer
  index, trade_size_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.trade_size_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Trade Time Milli: Unsigned Integer
  index, trade_time_milli = otcmarkets_linkats_multicast_link_v4_13.trade_time_milli.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Message
otcmarkets_linkats_multicast_link_v4_13.trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.trade_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Extended Security No Cusip Message: This message is sent out at 6 AM on all channels. The message
-- can also be sent mid-day if a technical outage caused a temporary closure of the market.

otcmarkets_linkats_multicast_link_v4_13.extended_security_no_cusip_message = {}

-- Calculate size of: Extended Security No Cusip Message
otcmarkets_linkats_multicast_link_v4_13.extended_security_no_cusip_message.size = function(buffer, offset)
  local index = 0

  index = index + otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.symbol.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.last_update_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_action.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_desc.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.short_name.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.asset_class.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_type.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.primary_market.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_id.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.tier.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.reporting_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.disclosure_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.par_value.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.coupon.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.adr_ratio.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.adr_level.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_detail.size(buffer, offset + index)

  index = index + otcmarkets_linkats_multicast_link_v4_13.issuer.size(buffer, offset + index)

  return index
end

-- Display: Extended Security No Cusip Message
otcmarkets_linkats_multicast_link_v4_13.extended_security_no_cusip_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Security No Cusip Message
otcmarkets_linkats_multicast_link_v4_13.extended_security_no_cusip_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Symbol: UTF-8
  index, symbol = otcmarkets_linkats_multicast_link_v4_13.symbol.dissect(buffer, index, packet, parent)

  -- Last Update Milli: Unsigned Integer
  index, last_update_milli = otcmarkets_linkats_multicast_link_v4_13.last_update_milli.dissect(buffer, index, packet, parent)

  -- Security Action: Unsigned Integer
  index, security_action = otcmarkets_linkats_multicast_link_v4_13.security_action.dissect(buffer, index, packet, parent)

  -- Otc Issuer Id: Unsigned Integer
  index, otc_issuer_id = otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.dissect(buffer, index, packet, parent)

  -- Security Desc: UTF-8
  index, security_desc = otcmarkets_linkats_multicast_link_v4_13.security_desc.dissect(buffer, index, packet, parent)

  -- Short Name: UTF-8
  index, short_name = otcmarkets_linkats_multicast_link_v4_13.short_name.dissect(buffer, index, packet, parent)

  -- Asset Class: Unsigned Integer
  index, asset_class = otcmarkets_linkats_multicast_link_v4_13.asset_class.dissect(buffer, index, packet, parent)

  -- Security Type: UTF-8
  index, security_type = otcmarkets_linkats_multicast_link_v4_13.security_type.dissect(buffer, index, packet, parent)

  -- Primary Market: UTF-8
  index, primary_market = otcmarkets_linkats_multicast_link_v4_13.primary_market.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Extended Security Flags: Struct of 15 fields
  index, extended_security_flags = otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.dissect(buffer, index, packet, parent)

  -- Tier: Unsigned Integer
  index, tier = otcmarkets_linkats_multicast_link_v4_13.tier.dissect(buffer, index, packet, parent)

  -- Reporting Status: UTF-8
  index, reporting_status = otcmarkets_linkats_multicast_link_v4_13.reporting_status.dissect(buffer, index, packet, parent)

  -- Disclosure Status: Unsigned Integer
  index, disclosure_status = otcmarkets_linkats_multicast_link_v4_13.disclosure_status.dissect(buffer, index, packet, parent)

  -- Security Status: UTF-8
  index, security_status = otcmarkets_linkats_multicast_link_v4_13.security_status.dissect(buffer, index, packet, parent)

  -- Par Value: Unsigned Integer
  index, par_value = otcmarkets_linkats_multicast_link_v4_13.par_value.dissect(buffer, index, packet, parent)

  -- Coupon: Unsigned Integer
  index, coupon = otcmarkets_linkats_multicast_link_v4_13.coupon.dissect(buffer, index, packet, parent)

  -- Maturity Date Milli: Unsigned Integer
  index, maturity_date_milli = otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.dissect(buffer, index, packet, parent)

  -- Callable Date Milli: Unsigned Integer
  index, callable_date_milli = otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.dissect(buffer, index, packet, parent)

  -- Adr Ratio: Unsigned Integer
  index, adr_ratio = otcmarkets_linkats_multicast_link_v4_13.adr_ratio.dissect(buffer, index, packet, parent)

  -- Adr Level: UTF-8
  index, adr_level = otcmarkets_linkats_multicast_link_v4_13.adr_level.dissect(buffer, index, packet, parent)

  -- Security Detail: Struct of 2 fields
  index, security_detail = otcmarkets_linkats_multicast_link_v4_13.security_detail.dissect(buffer, index, packet, parent)

  -- Issuer: Struct of 2 fields
  index, issuer = otcmarkets_linkats_multicast_link_v4_13.issuer.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Extended Security No Cusip Message
otcmarkets_linkats_multicast_link_v4_13.extended_security_no_cusip_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_security_no_cusip_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.extended_security_no_cusip_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.extended_security_no_cusip_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.extended_security_no_cusip_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Extended Security Message: Extended security attribute information for OTC Markets securities.

otcmarkets_linkats_multicast_link_v4_13.extended_security_message = {}

-- Calculate size of: Extended Security Message
otcmarkets_linkats_multicast_link_v4_13.extended_security_message.size = function(buffer, offset)
  local index = 0

  index = index + otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.symbol.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.last_update_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_action.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_desc.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.short_name.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.asset_class.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_type.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.primary_market.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_id.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.tier.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.reporting_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.disclosure_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_status.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.par_value.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.coupon.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.adr_ratio.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.adr_level.size

  index = index + otcmarkets_linkats_multicast_link_v4_13.security_detail.size(buffer, offset + index)

  index = index + otcmarkets_linkats_multicast_link_v4_13.issuer.size(buffer, offset + index)

  index = index + otcmarkets_linkats_multicast_link_v4_13.cusip.size

  return index
end

-- Display: Extended Security Message
otcmarkets_linkats_multicast_link_v4_13.extended_security_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Security Message
otcmarkets_linkats_multicast_link_v4_13.extended_security_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Symbol: UTF-8
  index, symbol = otcmarkets_linkats_multicast_link_v4_13.symbol.dissect(buffer, index, packet, parent)

  -- Last Update Milli: Unsigned Integer
  index, last_update_milli = otcmarkets_linkats_multicast_link_v4_13.last_update_milli.dissect(buffer, index, packet, parent)

  -- Security Action: Unsigned Integer
  index, security_action = otcmarkets_linkats_multicast_link_v4_13.security_action.dissect(buffer, index, packet, parent)

  -- Otc Issuer Id: Unsigned Integer
  index, otc_issuer_id = otcmarkets_linkats_multicast_link_v4_13.otc_issuer_id.dissect(buffer, index, packet, parent)

  -- Security Desc: UTF-8
  index, security_desc = otcmarkets_linkats_multicast_link_v4_13.security_desc.dissect(buffer, index, packet, parent)

  -- Short Name: UTF-8
  index, short_name = otcmarkets_linkats_multicast_link_v4_13.short_name.dissect(buffer, index, packet, parent)

  -- Asset Class: Unsigned Integer
  index, asset_class = otcmarkets_linkats_multicast_link_v4_13.asset_class.dissect(buffer, index, packet, parent)

  -- Security Type: UTF-8
  index, security_type = otcmarkets_linkats_multicast_link_v4_13.security_type.dissect(buffer, index, packet, parent)

  -- Primary Market: UTF-8
  index, primary_market = otcmarkets_linkats_multicast_link_v4_13.primary_market.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Extended Security Flags: Struct of 15 fields
  index, extended_security_flags = otcmarkets_linkats_multicast_link_v4_13.extended_security_flags.dissect(buffer, index, packet, parent)

  -- Tier: Unsigned Integer
  index, tier = otcmarkets_linkats_multicast_link_v4_13.tier.dissect(buffer, index, packet, parent)

  -- Reporting Status: UTF-8
  index, reporting_status = otcmarkets_linkats_multicast_link_v4_13.reporting_status.dissect(buffer, index, packet, parent)

  -- Disclosure Status: Unsigned Integer
  index, disclosure_status = otcmarkets_linkats_multicast_link_v4_13.disclosure_status.dissect(buffer, index, packet, parent)

  -- Security Status: UTF-8
  index, security_status = otcmarkets_linkats_multicast_link_v4_13.security_status.dissect(buffer, index, packet, parent)

  -- Par Value: Unsigned Integer
  index, par_value = otcmarkets_linkats_multicast_link_v4_13.par_value.dissect(buffer, index, packet, parent)

  -- Coupon: Unsigned Integer
  index, coupon = otcmarkets_linkats_multicast_link_v4_13.coupon.dissect(buffer, index, packet, parent)

  -- Maturity Date Milli: Unsigned Integer
  index, maturity_date_milli = otcmarkets_linkats_multicast_link_v4_13.maturity_date_milli.dissect(buffer, index, packet, parent)

  -- Callable Date Milli: Unsigned Integer
  index, callable_date_milli = otcmarkets_linkats_multicast_link_v4_13.callable_date_milli.dissect(buffer, index, packet, parent)

  -- Adr Ratio: Unsigned Integer
  index, adr_ratio = otcmarkets_linkats_multicast_link_v4_13.adr_ratio.dissect(buffer, index, packet, parent)

  -- Adr Level: UTF-8
  index, adr_level = otcmarkets_linkats_multicast_link_v4_13.adr_level.dissect(buffer, index, packet, parent)

  -- Security Detail: Struct of 2 fields
  index, security_detail = otcmarkets_linkats_multicast_link_v4_13.security_detail.dissect(buffer, index, packet, parent)

  -- Issuer: Struct of 2 fields
  index, issuer = otcmarkets_linkats_multicast_link_v4_13.issuer.dissect(buffer, index, packet, parent)

  -- Cusip: UTF-8
  index, cusip = otcmarkets_linkats_multicast_link_v4_13.cusip.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Extended Security Message
otcmarkets_linkats_multicast_link_v4_13.extended_security_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.extended_security_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.extended_security_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.extended_security_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.extended_security_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reference Price Update Message: Quote update information for the Reference Price channel.

otcmarkets_linkats_multicast_link_v4_13.reference_price_update_message = {}

-- Size: Reference Price Update Message
otcmarkets_linkats_multicast_link_v4_13.reference_price_update_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.reference_price_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.price.size + 
  otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.time_milli.size

-- Display: Reference Price Update Message
otcmarkets_linkats_multicast_link_v4_13.reference_price_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reference Price Update Message
otcmarkets_linkats_multicast_link_v4_13.reference_price_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Reference Price Id: Unsigned Integer
  index, reference_price_id = otcmarkets_linkats_multicast_link_v4_13.reference_price_id.dissect(buffer, index, packet, parent)

  -- Quote Flags: Struct of 8 fields
  index, quote_flags = otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect(buffer, index, packet, parent)

  -- Price: Unsigned Integer
  index, price = otcmarkets_linkats_multicast_link_v4_13.price.dissect(buffer, index, packet, parent)

  -- Size Unsigned Integer 4: Unsigned Integer
  index, size_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Time Milli: Unsigned Integer
  index, time_milli = otcmarkets_linkats_multicast_link_v4_13.time_milli.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reference Price Update Message
otcmarkets_linkats_multicast_link_v4_13.reference_price_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.reference_price_update_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.reference_price_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.reference_price_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.reference_price_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reference Price Message: This message is sent on the Reference Prices Channel. Size fields will
-- always be set to 1.

otcmarkets_linkats_multicast_link_v4_13.reference_price_message = {}

-- Size: Reference Price Message
otcmarkets_linkats_multicast_link_v4_13.reference_price_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.reference_price_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.reference_price_action.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.size

-- Display: Reference Price Message
otcmarkets_linkats_multicast_link_v4_13.reference_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reference Price Message
otcmarkets_linkats_multicast_link_v4_13.reference_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Reference Price Id: Unsigned Integer
  index, reference_price_id = otcmarkets_linkats_multicast_link_v4_13.reference_price_id.dissect(buffer, index, packet, parent)

  -- Reference Price Action: Unsigned Integer
  index, reference_price_action = otcmarkets_linkats_multicast_link_v4_13.reference_price_action.dissect(buffer, index, packet, parent)

  -- Quote Flags: Struct of 8 fields
  index, quote_flags = otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Ask Price: Unsigned Integer
  index, ask_price = otcmarkets_linkats_multicast_link_v4_13.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size Unsigned Integer 4: Unsigned Integer
  index, ask_size_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Ask Time Milli: Unsigned Integer
  index, ask_time_milli = otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.dissect(buffer, index, packet, parent)

  -- Bid Price: Unsigned Integer
  index, bid_price = otcmarkets_linkats_multicast_link_v4_13.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size Unsigned Integer 4: Unsigned Integer
  index, bid_size_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Bid Time Milli: Unsigned Integer
  index, bid_time_milli = otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reference Price Message
otcmarkets_linkats_multicast_link_v4_13.reference_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.reference_price_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.reference_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.reference_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.reference_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Inside Update Message: Quote update information for the Quote Inside channel and the Quote Inside
-- with Global OTC data channel.

otcmarkets_linkats_multicast_link_v4_13.inside_update_message = {}

-- Size: Inside Update Message
otcmarkets_linkats_multicast_link_v4_13.inside_update_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.inside_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.price.size + 
  otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.inside_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.size

-- Display: Inside Update Message
otcmarkets_linkats_multicast_link_v4_13.inside_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inside Update Message
otcmarkets_linkats_multicast_link_v4_13.inside_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Inside Id: Unsigned Integer
  index, inside_id = otcmarkets_linkats_multicast_link_v4_13.inside_id.dissect(buffer, index, packet, parent)

  -- Quote Flags: Struct of 8 fields
  index, quote_flags = otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect(buffer, index, packet, parent)

  -- Price: Unsigned Integer
  index, price = otcmarkets_linkats_multicast_link_v4_13.price.dissect(buffer, index, packet, parent)

  -- Size Unsigned Integer 4: Unsigned Integer
  index, size_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Inside Time Milli: Unsigned Integer
  index, inside_time_milli = otcmarkets_linkats_multicast_link_v4_13.inside_time_milli.dissect(buffer, index, packet, parent)

  -- Num Priced Mp: Unsigned Integer
  index, num_priced_mp = otcmarkets_linkats_multicast_link_v4_13.num_priced_mp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inside Update Message
otcmarkets_linkats_multicast_link_v4_13.inside_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_update_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.inside_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.inside_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.inside_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Inside Message: This message is sent on the Quote Inside Channel and the Quote Inside with Global
-- OTC data channel.

otcmarkets_linkats_multicast_link_v4_13.inside_message = {}

-- Size: Inside Message
otcmarkets_linkats_multicast_link_v4_13.inside_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.inside_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.inside_action.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.size

-- Display: Inside Message
otcmarkets_linkats_multicast_link_v4_13.inside_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inside Message
otcmarkets_linkats_multicast_link_v4_13.inside_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Inside Id: Unsigned Integer
  index, inside_id = otcmarkets_linkats_multicast_link_v4_13.inside_id.dissect(buffer, index, packet, parent)

  -- Inside Action: Unsigned Integer
  index, inside_action = otcmarkets_linkats_multicast_link_v4_13.inside_action.dissect(buffer, index, packet, parent)

  -- Quote Flags: Struct of 8 fields
  index, quote_flags = otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Ask Price: Unsigned Integer
  index, ask_price = otcmarkets_linkats_multicast_link_v4_13.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size Unsigned Integer 4: Unsigned Integer
  index, ask_size_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Ask Time Milli: Unsigned Integer
  index, ask_time_milli = otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.dissect(buffer, index, packet, parent)

  -- Bid Price: Unsigned Integer
  index, bid_price = otcmarkets_linkats_multicast_link_v4_13.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size Unsigned Integer 4: Unsigned Integer
  index, bid_size_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Bid Time Milli: Unsigned Integer
  index, bid_time_milli = otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.dissect(buffer, index, packet, parent)

  -- Ask Num Priced Mp: Unsigned Integer
  index, ask_num_priced_mp = otcmarkets_linkats_multicast_link_v4_13.ask_num_priced_mp.dissect(buffer, index, packet, parent)

  -- Bid Num Priced Mp: Unsigned Integer
  index, bid_num_priced_mp = otcmarkets_linkats_multicast_link_v4_13.bid_num_priced_mp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inside Message
otcmarkets_linkats_multicast_link_v4_13.inside_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.inside_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.inside_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.inside_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.inside_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Update Message: Quote update information for the Quote Book channel and the Quote Book with
-- Global OTC data channel.

otcmarkets_linkats_multicast_link_v4_13.quote_update_message = {}

-- Size: Quote Update Message
otcmarkets_linkats_multicast_link_v4_13.quote_update_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.price.size + 
  otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.qap.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.size

-- Display: Quote Update Message
otcmarkets_linkats_multicast_link_v4_13.quote_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Update Message
otcmarkets_linkats_multicast_link_v4_13.quote_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Quote Id: Unsigned Integer
  index, quote_id = otcmarkets_linkats_multicast_link_v4_13.quote_id.dissect(buffer, index, packet, parent)

  -- Quote Flags: Struct of 8 fields
  index, quote_flags = otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect(buffer, index, packet, parent)

  -- Price: Unsigned Integer
  index, price = otcmarkets_linkats_multicast_link_v4_13.price.dissect(buffer, index, packet, parent)

  -- Size Unsigned Integer 4: Unsigned Integer
  index, size_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.size_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Qap: Integer
  index, qap = otcmarkets_linkats_multicast_link_v4_13.qap.dissect(buffer, index, packet, parent)

  -- Quote Time Milli: Unsigned Integer
  index, quote_time_milli = otcmarkets_linkats_multicast_link_v4_13.quote_time_milli.dissect(buffer, index, packet, parent)

  -- Quote Reference Id: Unsigned Integer
  index, quote_reference_id = otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.dissect(buffer, index, packet, parent)

  -- Extended Quote Flags: Struct of 6 fields
  index, extended_quote_flags = otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Update Message
otcmarkets_linkats_multicast_link_v4_13.quote_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_update_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.quote_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.quote_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.quote_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Message: This message is sent on the Quote Book channel and the Quote Book with Global OTC
-- data channel.

otcmarkets_linkats_multicast_link_v4_13.quote_message = {}

-- Size: Quote Message
otcmarkets_linkats_multicast_link_v4_13.quote_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_action.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.mpid.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_qap.size + 
  otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_price.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_qap.size + 
  otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.size

-- Display: Quote Message
otcmarkets_linkats_multicast_link_v4_13.quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Message
otcmarkets_linkats_multicast_link_v4_13.quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Quote Id: Unsigned Integer
  index, quote_id = otcmarkets_linkats_multicast_link_v4_13.quote_id.dissect(buffer, index, packet, parent)

  -- Quote Action: Unsigned Integer
  index, quote_action = otcmarkets_linkats_multicast_link_v4_13.quote_action.dissect(buffer, index, packet, parent)

  -- Quote Flags: Struct of 8 fields
  index, quote_flags = otcmarkets_linkats_multicast_link_v4_13.quote_flags.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Mpid: UTF-8
  index, mpid = otcmarkets_linkats_multicast_link_v4_13.mpid.dissect(buffer, index, packet, parent)

  -- Ask Price: Unsigned Integer
  index, ask_price = otcmarkets_linkats_multicast_link_v4_13.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size Unsigned Integer 4: Unsigned Integer
  index, ask_size_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.ask_size_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Ask Qap: Integer
  index, ask_qap = otcmarkets_linkats_multicast_link_v4_13.ask_qap.dissect(buffer, index, packet, parent)

  -- Ask Time Milli: Unsigned Integer
  index, ask_time_milli = otcmarkets_linkats_multicast_link_v4_13.ask_time_milli.dissect(buffer, index, packet, parent)

  -- Bid Price: Unsigned Integer
  index, bid_price = otcmarkets_linkats_multicast_link_v4_13.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size Unsigned Integer 4: Unsigned Integer
  index, bid_size_unsigned_integer_4 = otcmarkets_linkats_multicast_link_v4_13.bid_size_unsigned_integer_4.dissect(buffer, index, packet, parent)

  -- Bid Qap: Integer
  index, bid_qap = otcmarkets_linkats_multicast_link_v4_13.bid_qap.dissect(buffer, index, packet, parent)

  -- Bid Time Milli: Unsigned Integer
  index, bid_time_milli = otcmarkets_linkats_multicast_link_v4_13.bid_time_milli.dissect(buffer, index, packet, parent)

  -- Quote Reference Id: Unsigned Integer
  index, quote_reference_id = otcmarkets_linkats_multicast_link_v4_13.quote_reference_id.dissect(buffer, index, packet, parent)

  -- Extended Quote Flags: Struct of 6 fields
  index, extended_quote_flags = otcmarkets_linkats_multicast_link_v4_13.extended_quote_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Message
otcmarkets_linkats_multicast_link_v4_13.quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.quote_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.quote_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Message: The Security Message is included in all quote channels and provides basic
-- security attribute information.

otcmarkets_linkats_multicast_link_v4_13.security_message = {}

-- Size: Security Message
otcmarkets_linkats_multicast_link_v4_13.security_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.symbol.size + 
  otcmarkets_linkats_multicast_link_v4_13.last_update_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_action.size + 
  otcmarkets_linkats_multicast_link_v4_13.asset_class.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_id.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_flags.size + 
  otcmarkets_linkats_multicast_link_v4_13.tier.size + 
  otcmarkets_linkats_multicast_link_v4_13.reporting_status.size + 
  otcmarkets_linkats_multicast_link_v4_13.security_status.size

-- Display: Security Message
otcmarkets_linkats_multicast_link_v4_13.security_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Message
otcmarkets_linkats_multicast_link_v4_13.security_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Symbol: UTF-8
  index, symbol = otcmarkets_linkats_multicast_link_v4_13.symbol.dissect(buffer, index, packet, parent)

  -- Last Update Milli: Unsigned Integer
  index, last_update_milli = otcmarkets_linkats_multicast_link_v4_13.last_update_milli.dissect(buffer, index, packet, parent)

  -- Security Action: Unsigned Integer
  index, security_action = otcmarkets_linkats_multicast_link_v4_13.security_action.dissect(buffer, index, packet, parent)

  -- Asset Class: Unsigned Integer
  index, asset_class = otcmarkets_linkats_multicast_link_v4_13.asset_class.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_multicast_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Security Flags: Struct of 8 fields
  index, security_flags = otcmarkets_linkats_multicast_link_v4_13.security_flags.dissect(buffer, index, packet, parent)

  -- Tier: Unsigned Integer
  index, tier = otcmarkets_linkats_multicast_link_v4_13.tier.dissect(buffer, index, packet, parent)

  -- Reporting Status: UTF-8
  index, reporting_status = otcmarkets_linkats_multicast_link_v4_13.reporting_status.dissect(buffer, index, packet, parent)

  -- Security Status: UTF-8
  index, security_status = otcmarkets_linkats_multicast_link_v4_13.security_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Message
otcmarkets_linkats_multicast_link_v4_13.security_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.security_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.security_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.security_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.security_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Close Message: This message is sent out at 5 PM on all channels. The message can also be
-- sent mid-day if a technical outage causes a temporary closure of the market.

otcmarkets_linkats_multicast_link_v4_13.market_close_message = {}

-- Size: Market Close Message
otcmarkets_linkats_multicast_link_v4_13.market_close_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.market_close_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.market_msg_ct.size

-- Display: Market Close Message
otcmarkets_linkats_multicast_link_v4_13.market_close_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Close Message
otcmarkets_linkats_multicast_link_v4_13.market_close_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Market Close Time Milli: Unsigned Integer
  index, market_close_time_milli = otcmarkets_linkats_multicast_link_v4_13.market_close_time_milli.dissect(buffer, index, packet, parent)

  -- Market Msg Ct: Unsigned Integer
  index, market_msg_ct = otcmarkets_linkats_multicast_link_v4_13.market_msg_ct.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Close Message
otcmarkets_linkats_multicast_link_v4_13.market_close_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_close_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.market_close_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.market_close_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.market_close_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Open Message: This message is sent out at 6 AM on all channels. The message can also be
-- sent mid-day if a technical outage caused a temporary closure of the market.

otcmarkets_linkats_multicast_link_v4_13.market_open_message = {}

-- Size: Market Open Message
otcmarkets_linkats_multicast_link_v4_13.market_open_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.market_open.size + 
  otcmarkets_linkats_multicast_link_v4_13.market_close.size

-- Display: Market Open Message
otcmarkets_linkats_multicast_link_v4_13.market_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Open Message
otcmarkets_linkats_multicast_link_v4_13.market_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Market Open: Unsigned Integer
  index, market_open = otcmarkets_linkats_multicast_link_v4_13.market_open.dissect(buffer, index, packet, parent)

  -- Market Close: Unsigned Integer
  index, market_close = otcmarkets_linkats_multicast_link_v4_13.market_close.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Open Message
otcmarkets_linkats_multicast_link_v4_13.market_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.market_open_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.market_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.market_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.market_open_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Spin Message: This message appears on all quote channels and indicates the end of a spin
-- message cycle.

otcmarkets_linkats_multicast_link_v4_13.end_of_spin_message = {}

-- Size: End Of Spin Message
otcmarkets_linkats_multicast_link_v4_13.end_of_spin_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.spin_type.size + 
  otcmarkets_linkats_multicast_link_v4_13.spin_msg_ct.size + 
  otcmarkets_linkats_multicast_link_v4_13.spin_end_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.size

-- Display: End Of Spin Message
otcmarkets_linkats_multicast_link_v4_13.end_of_spin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Spin Message
otcmarkets_linkats_multicast_link_v4_13.end_of_spin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Spin Type: Unsigned Byte
  index, spin_type = otcmarkets_linkats_multicast_link_v4_13.spin_type.dissect(buffer, index, packet, parent)

  -- Spin Msg Ct: Unsigned Integer
  index, spin_msg_ct = otcmarkets_linkats_multicast_link_v4_13.spin_msg_ct.dissect(buffer, index, packet, parent)

  -- Spin End Time Milli: Unsigned Integer
  index, spin_end_time_milli = otcmarkets_linkats_multicast_link_v4_13.spin_end_time_milli.dissect(buffer, index, packet, parent)

  -- Spin Last Seq Num: Unsigned Integer
  index, spin_last_seq_num = otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Spin Message
otcmarkets_linkats_multicast_link_v4_13.end_of_spin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.end_of_spin_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.end_of_spin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.end_of_spin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.end_of_spin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Spin Message: This message appears on all quote channels and indicates the beginning of
-- a spin message cycle.

otcmarkets_linkats_multicast_link_v4_13.start_of_spin_message = {}

-- Size: Start Of Spin Message
otcmarkets_linkats_multicast_link_v4_13.start_of_spin_message.size =
  otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.spin_type.size + 
  otcmarkets_linkats_multicast_link_v4_13.spin_start_time_milli.size + 
  otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.size

-- Display: Start Of Spin Message
otcmarkets_linkats_multicast_link_v4_13.start_of_spin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Spin Message
otcmarkets_linkats_multicast_link_v4_13.start_of_spin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_multicast_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Spin Type: Unsigned Byte
  index, spin_type = otcmarkets_linkats_multicast_link_v4_13.spin_type.dissect(buffer, index, packet, parent)

  -- Spin Start Time Milli: Unsigned Integer
  index, spin_start_time_milli = otcmarkets_linkats_multicast_link_v4_13.spin_start_time_milli.dissect(buffer, index, packet, parent)

  -- Spin Last Seq Num: Unsigned Integer
  index, spin_last_seq_num = otcmarkets_linkats_multicast_link_v4_13.spin_last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Spin Message
otcmarkets_linkats_multicast_link_v4_13.start_of_spin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.start_of_spin_message, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.start_of_spin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.start_of_spin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.start_of_spin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

otcmarkets_linkats_multicast_link_v4_13.payload = {}

-- Dispatch: Payload
otcmarkets_linkats_multicast_link_v4_13.payload.dispatch = {
  [11] = otcmarkets_linkats_multicast_link_v4_13.start_of_spin_message.dissect,
  [12] = otcmarkets_linkats_multicast_link_v4_13.end_of_spin_message.dissect,
  [13] = otcmarkets_linkats_multicast_link_v4_13.market_open_message.dissect,
  [14] = otcmarkets_linkats_multicast_link_v4_13.market_close_message.dissect,
  [9] = otcmarkets_linkats_multicast_link_v4_13.security_message.dissect,
  [1] = otcmarkets_linkats_multicast_link_v4_13.quote_message.dissect,
  [2] = otcmarkets_linkats_multicast_link_v4_13.quote_update_message.dissect,
  [3] = otcmarkets_linkats_multicast_link_v4_13.inside_message.dissect,
  [4] = otcmarkets_linkats_multicast_link_v4_13.inside_update_message.dissect,
  [7] = otcmarkets_linkats_multicast_link_v4_13.reference_price_message.dissect,
  [8] = otcmarkets_linkats_multicast_link_v4_13.reference_price_update_message.dissect,
  [15] = otcmarkets_linkats_multicast_link_v4_13.extended_security_message.dissect,
  [16] = otcmarkets_linkats_multicast_link_v4_13.extended_security_no_cusip_message.dissect,
  [17] = otcmarkets_linkats_multicast_link_v4_13.trade_message.dissect,
  [18] = otcmarkets_linkats_multicast_link_v4_13.extended_trade_message.dissect,
  [19] = otcmarkets_linkats_multicast_link_v4_13.fractional_quote_message.dissect,
  [20] = otcmarkets_linkats_multicast_link_v4_13.fractional_quote_update_message.dissect,
  [21] = otcmarkets_linkats_multicast_link_v4_13.fractional_inside_message.dissect,
  [22] = otcmarkets_linkats_multicast_link_v4_13.fractional_inside_update_message.dissect,
  [23] = otcmarkets_linkats_multicast_link_v4_13.fractional_security_message.dissect,
  [24] = otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_message.dissect,
  [25] = otcmarkets_linkats_multicast_link_v4_13.fractional_extended_security_no_cusip_message.dissect,
}

-- Dissect: Payload
otcmarkets_linkats_multicast_link_v4_13.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = otcmarkets_linkats_multicast_link_v4_13.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Otc Udp Message Header

otcmarkets_linkats_multicast_link_v4_13.message_header = {}

-- Size: Message Header
otcmarkets_linkats_multicast_link_v4_13.message_header.size =
  otcmarkets_linkats_multicast_link_v4_13.message_size.size + 
  otcmarkets_linkats_multicast_link_v4_13.message_type.size

-- Display: Message Header
otcmarkets_linkats_multicast_link_v4_13.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
otcmarkets_linkats_multicast_link_v4_13.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = otcmarkets_linkats_multicast_link_v4_13.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 22 values
  index, message_type = otcmarkets_linkats_multicast_link_v4_13.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
otcmarkets_linkats_multicast_link_v4_13.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_header, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

otcmarkets_linkats_multicast_link_v4_13.message = {}

-- Read runtime size of: Message
otcmarkets_linkats_multicast_link_v4_13.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Size
  local message_size = buffer(offset, 2):uint()

  return message_size
end

-- Display: Message
otcmarkets_linkats_multicast_link_v4_13.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
otcmarkets_linkats_multicast_link_v4_13.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and otcmarkets_linkats_multicast_link_v4_13.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.message_sequence_number, UInt64.new(otcmarkets_linkats_multicast_link_v4_13.packet_sequence))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = otcmarkets_linkats_multicast_link_v4_13.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 22 branches
  index = otcmarkets_linkats_multicast_link_v4_13.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
otcmarkets_linkats_multicast_link_v4_13.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = otcmarkets_linkats_multicast_link_v4_13.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.message, buffer(offset, 0))
    local current = otcmarkets_linkats_multicast_link_v4_13.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = otcmarkets_linkats_multicast_link_v4_13.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    otcmarkets_linkats_multicast_link_v4_13.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat Packet: Otc Markets heartbeat, a packet header with no messages behind it

otcmarkets_linkats_multicast_link_v4_13.heartbeat_packet = {}

-- Display: Heartbeat Packet
otcmarkets_linkats_multicast_link_v4_13.heartbeat_packet.display = function(packet, parent, length)
  return "Heartbeat Packet"
end


-- Dissect: Heartbeat Packet
otcmarkets_linkats_multicast_link_v4_13.heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = otcmarkets_linkats_multicast_link_v4_13.heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Message Block: Branch

otcmarkets_linkats_multicast_link_v4_13.message_block = {}

-- Dispatch: Message Block
otcmarkets_linkats_multicast_link_v4_13.message_block.dispatch = {
  [1] = otcmarkets_linkats_multicast_link_v4_13.heartbeat_packet.dissect,
}

-- Dissect: Message Block
otcmarkets_linkats_multicast_link_v4_13.message_block.dissect = function(buffer, offset, packet, parent, packet_flag)
  local dissect = otcmarkets_linkats_multicast_link_v4_13.message_block.dispatch[bit.band(packet_flag, 0x01)]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Size
    local message_size = buffer(offset, 2):uint()

    -- Message: Struct of 2 fields
    offset = otcmarkets_linkats_multicast_link_v4_13.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Flag: Packet Flags

otcmarkets_linkats_multicast_link_v4_13.packet_flag = {}

-- Size: Packet Flag
otcmarkets_linkats_multicast_link_v4_13.packet_flag.size = 1

-- Parse: Packet Flag
otcmarkets_linkats_multicast_link_v4_13.packet_flag.parse = TvbRange.le_uint

-- Display: Packet Flag
otcmarkets_linkats_multicast_link_v4_13.packet_flag.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Heartbeat flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Heartbeat"
  end
  -- Is Seq Num Reset flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Seq Num Reset"
  end
  -- Is Replay flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Replay"
  end
  -- Is Test flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Test"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Packet Flag
otcmarkets_linkats_multicast_link_v4_13.packet_flag.bits = function(range, value, packet, parent)

  -- Heartbeat: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.heartbeat, range, value)

  -- Seq Num Reset: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.seq_num_reset, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.reserved_4, range, value)

  -- Replay: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.replay, range, value)

  -- Test: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.test, range, value)
end

-- Dissect: Packet Flag
otcmarkets_linkats_multicast_link_v4_13.packet_flag.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_linkats_multicast_link_v4_13.packet_flag.size
  local range = buffer(offset, size)
  local value = otcmarkets_linkats_multicast_link_v4_13.packet_flag.parse(range)
  local display = otcmarkets_linkats_multicast_link_v4_13.packet_flag.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.packet_flag, range, display)

  if show.structs then
    otcmarkets_linkats_multicast_link_v4_13.packet_flag.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Packet Header

otcmarkets_linkats_multicast_link_v4_13.packet_header = {}

-- Size: Packet Header
otcmarkets_linkats_multicast_link_v4_13.packet_header.size =
  otcmarkets_linkats_multicast_link_v4_13.packet_size.size + 
  otcmarkets_linkats_multicast_link_v4_13.seq_num.size + 
  otcmarkets_linkats_multicast_link_v4_13.packet_flag.size + 
  otcmarkets_linkats_multicast_link_v4_13.message_count.size + 
  otcmarkets_linkats_multicast_link_v4_13.packet_milli.size

-- Display: Packet Header
otcmarkets_linkats_multicast_link_v4_13.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
otcmarkets_linkats_multicast_link_v4_13.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = otcmarkets_linkats_multicast_link_v4_13.packet_size.dissect(buffer, index, packet, parent)

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = otcmarkets_linkats_multicast_link_v4_13.seq_num.dissect(buffer, index, packet, parent)

  -- Packet Flag: Struct of 5 fields
  index, packet_flag = otcmarkets_linkats_multicast_link_v4_13.packet_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = otcmarkets_linkats_multicast_link_v4_13.message_count.dissect(buffer, index, packet, parent)

  -- Packet Milli: 4 Byte Unsigned Fixed Width Integer
  index, packet_milli = otcmarkets_linkats_multicast_link_v4_13.packet_milli.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  otcmarkets_linkats_multicast_link_v4_13.packet_sequence = seq_num

  return index
end

-- Dissect: Packet Header
otcmarkets_linkats_multicast_link_v4_13.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13.fields.packet_header, buffer(offset, 0))
    local index = otcmarkets_linkats_multicast_link_v4_13.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_multicast_link_v4_13.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_multicast_link_v4_13.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Otc Udp Packet

otcmarkets_linkats_multicast_link_v4_13.packet = {}

-- Verify required size of Udp packet
otcmarkets_linkats_multicast_link_v4_13.packet.requiredsize = function(buffer)
  return buffer:len() >= otcmarkets_linkats_multicast_link_v4_13.packet_header.size
end

-- Dissect Packet
otcmarkets_linkats_multicast_link_v4_13.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = otcmarkets_linkats_multicast_link_v4_13.packet_header.dissect(buffer, index, packet, parent)

  -- Message Block: Runtime Type with 2 branches
  index = otcmarkets_linkats_multicast_link_v4_13.message_block.dissect(buffer, index, packet, parent, packet_flag)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_otcmarkets_linkats_multicast_link_v4_13.init()
end

-- Dissector for OtcMarkets LinkAts Multicast Link 4.13
function omi_otcmarkets_linkats_multicast_link_v4_13.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_otcmarkets_linkats_multicast_link_v4_13.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_otcmarkets_linkats_multicast_link_v4_13, buffer(), omi_otcmarkets_linkats_multicast_link_v4_13.description, "("..buffer:len().." Bytes)")
  return otcmarkets_linkats_multicast_link_v4_13.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for OtcMarkets LinkAts Multicast Link 4.13 (Udp)
local function omi_otcmarkets_linkats_multicast_link_v4_13_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not otcmarkets_linkats_multicast_link_v4_13.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_otcmarkets_linkats_multicast_link_v4_13
  omi_otcmarkets_linkats_multicast_link_v4_13.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for OtcMarkets LinkAts Multicast Link 4.13
omi_otcmarkets_linkats_multicast_link_v4_13:register_heuristic("udp", omi_otcmarkets_linkats_multicast_link_v4_13_udp_heuristic)

-- Register OtcMarkets LinkAts Multicast Link 4.13 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_otcmarkets_linkats_multicast_link_v4_13)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: OTC Markets Group
--   Version: 4.13
--   Date: Tuesday, September 22, 2026
--   Specification: OTC Markets Multicast Data Feeds v4.13.pdf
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
