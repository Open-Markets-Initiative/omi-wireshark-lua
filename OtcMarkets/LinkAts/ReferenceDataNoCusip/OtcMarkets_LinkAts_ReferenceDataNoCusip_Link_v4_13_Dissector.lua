-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13 Protocol
local omi_otcmarkets_linkats_referencedatanocusip_link_v4_13 = Proto("Omi.OtcMarkets.LinkAts.ReferenceDataNoCusip.Link.v4.13", "OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13")

-- Protocol table
local otcmarkets_linkats_referencedatanocusip_link_v4_13 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13 Fields
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.adr_level = ProtoField.new("Adr Level", "otcmarkets.linkats.referencedatanocusip.link.v4.13.adrlevel", ftypes.STRING, nil, nil, nil, "ADR level. Equity ADR/GDR only.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.adr_ratio = ProtoField.new("Adr Ratio", "otcmarkets.linkats.referencedatanocusip.link.v4.13.adrratio", ftypes.DOUBLE, nil, nil, nil, "ADR ratio with 6 decimal places assumed. Equity ADR/GDR only.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.asset_class = ProtoField.new("Asset Class", "otcmarkets.linkats.referencedatanocusip.link.v4.13.assetclass", ftypes.UINT8, nil, nil, nil, "Asset class of the security.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.callable = ProtoField.new("Callable", "otcmarkets.linkats.referencedatanocusip.link.v4.13.callable", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Indicates if the security is callable")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.callable_date_milli_utc = ProtoField.new("Callable Date Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.callabledatemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Callable date in milliseconds since UTC epoch. Fixed income only.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.callable_date_milli = ProtoField.new("Callable Date Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.callabledatemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Callable date in milliseconds since UTC epoch. Fixed income only.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.caveat_emptor_warning = ProtoField.new("Caveat Emptor Warning", "otcmarkets.linkats.referencedatanocusip.link.v4.13.caveatemptorwarning", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Caveat Emptor warning applied")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.channel_seq_num = ProtoField.new("Channel Seq Num", "otcmarkets.linkats.referencedatanocusip.link.v4.13.channelseqnum", ftypes.UINT32, nil, nil, nil, "Monotonically increasing message sequence number at the channel level.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.coupon = ProtoField.new("Coupon", "otcmarkets.linkats.referencedatanocusip.link.v4.13.coupon", ftypes.DOUBLE, nil, nil, nil, "Coupon rate with 6 decimal places assumed. Fixed income only.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.disclosure_status = ProtoField.new("Disclosure Status", "otcmarkets.linkats.referencedatanocusip.link.v4.13.disclosurestatus", ftypes.UINT8, nil, nil, nil, "Current disclosure status of the issuer.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.extended_security_flags = ProtoField.new("Extended Security Flags", "otcmarkets.linkats.referencedatanocusip.link.v4.13.extendedsecurityflags", ftypes.STRING, nil, nil, nil, "notes security level attributes")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.heartbeat = ProtoField.new("Heartbeat", "otcmarkets.linkats.referencedatanocusip.link.v4.13.heartbeat", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "A Heartbeat is sent if no business level message has been published for more than a second")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.investment_grade = ProtoField.new("Investment Grade", "otcmarkets.linkats.referencedatanocusip.link.v4.13.investmentgrade", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Indicates if the security is investment grade")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.issuer = ProtoField.new("Issuer", "otcmarkets.linkats.referencedatanocusip.link.v4.13.issuer", ftypes.STRING)
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.issuer_name = ProtoField.new("Issuer Name", "otcmarkets.linkats.referencedatanocusip.link.v4.13.issuername", ftypes.STRING)
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.issuer_size = ProtoField.new("Issuer Size", "otcmarkets.linkats.referencedatanocusip.link.v4.13.issuersize", ftypes.UINT8, nil, nil, nil, "Size of the IssuerName field. If zero, IssuerName is not present.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.last_update_milli_utc = ProtoField.new("Last Update Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.lastupdatemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.last_update_milli = ProtoField.new("Last Update Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.lastupdatemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_close_utc = ProtoField.new("Market Close", "otcmarkets.linkats.referencedatanocusip.link.v4.13.marketclose.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Anticipated market close time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_close = ProtoField.new("Market Close", "otcmarkets.linkats.referencedatanocusip.link.v4.13.marketclose", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Anticipated market close time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_close_time_milli_utc = ProtoField.new("Market Close Time Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.marketclosetimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Market close time in milliseconds since UTC epoch midnight.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_close_time_milli = ProtoField.new("Market Close Time Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.marketclosetimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Market close time in milliseconds since UTC epoch midnight.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_msg_ct = ProtoField.new("Market Msg Ct", "otcmarkets.linkats.referencedatanocusip.link.v4.13.marketmsgct", ftypes.UINT32, nil, nil, nil, "Total day message count.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_open_utc = ProtoField.new("Market Open", "otcmarkets.linkats.referencedatanocusip.link.v4.13.marketopen.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Market open time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_open = ProtoField.new("Market Open", "otcmarkets.linkats.referencedatanocusip.link.v4.13.marketopen", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Market open time in milliseconds since UTC epoch.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.maturity_date_milli_utc = ProtoField.new("Maturity Date Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.maturitydatemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Maturity date in milliseconds since UTC epoch. Fixed income only.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.maturity_date_milli = ProtoField.new("Maturity Date Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.maturitydatemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Maturity date in milliseconds since UTC epoch. Fixed income only.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_count = ProtoField.new("Message Count", "otcmarkets.linkats.referencedatanocusip.link.v4.13.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages in packet")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_size = ProtoField.new("Message Size", "otcmarkets.linkats.referencedatanocusip.link.v4.13.messagesize", ftypes.UINT16, nil, nil, nil, "Size of message in bytes")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_type = ProtoField.new("Message Type", "otcmarkets.linkats.referencedatanocusip.link.v4.13.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.multiplier_flag = ProtoField.new("Multiplier Flag", "otcmarkets.linkats.referencedatanocusip.link.v4.13.multiplierflag", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Indicates if multiplier applies to security quote.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.otc_issuer_id = ProtoField.new("Otc Issuer Id", "otcmarkets.linkats.referencedatanocusip.link.v4.13.otcissuerid", ftypes.UINT32, nil, nil, nil, "Unique OTC issuer identifier.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.otc_link_ecn_eligible = ProtoField.new("Otc Link Ecn Eligible", "otcmarkets.linkats.referencedatanocusip.link.v4.13.otclinkecneligible", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020)
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.otc_link_messaging_disabled = ProtoField.new("Otc Link Messaging Disabled", "otcmarkets.linkats.referencedatanocusip.link.v4.13.otclinkmessagingdisabled", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040)
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.packet_flag = ProtoField.new("Packet Flag", "otcmarkets.linkats.referencedatanocusip.link.v4.13.packetflag", ftypes.STRING, nil, nil, nil, "Packet Flags")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.packet_milli = ProtoField.new("Packet Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.packetmilli", ftypes.UINT32, nil, nil, nil, "Milliseconds since local time midnight (EST/EDT)")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.packet_size = ProtoField.new("Packet Size", "otcmarkets.linkats.referencedatanocusip.link.v4.13.packetsize", ftypes.UINT16, nil, nil, nil, "Size of packet in bytes")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.par_value = ProtoField.new("Par Value", "otcmarkets.linkats.referencedatanocusip.link.v4.13.parvalue", ftypes.DOUBLE, nil, nil, nil, "Par value with 6 decimal places assumed. Zero indicates not available.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.primary_market = ProtoField.new("Primary Market", "otcmarkets.linkats.referencedatanocusip.link.v4.13.primarymarket", ftypes.STRING, nil, nil, nil, "Primary market or exchange where the security trades.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.proprietary_quote_eligible = ProtoField.new("Proprietary Quote Eligible", "otcmarkets.linkats.referencedatanocusip.link.v4.13.proprietaryquoteeligible", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Security is eligible for proprietary quoting under SEC Rule 15c-211.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.qualified_institutional_buyers_only = ProtoField.new("Qualified Institutional Buyers Only", "otcmarkets.linkats.referencedatanocusip.link.v4.13.qualifiedinstitutionalbuyersonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004)
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.replay = ProtoField.new("Replay", "otcmarkets.linkats.referencedatanocusip.link.v4.13.replay", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Packet contains replay messages")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.reporting_status = ProtoField.new("Reporting Status", "otcmarkets.linkats.referencedatanocusip.link.v4.13.reportingstatus", ftypes.STRING, nil, nil, nil, "Reporting status of the issuer.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.reserved_2 = ProtoField.new("Reserved 2", "otcmarkets.linkats.referencedatanocusip.link.v4.13.reserved2", ftypes.UINT16, nil, base.DEC, 0xC000, "Reserved")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.reserved_4 = ProtoField.new("Reserved 4", "otcmarkets.linkats.referencedatanocusip.link.v4.13.reserved4", ftypes.UINT8, nil, base.DEC, 0x3C)
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.saturation_eligible = ProtoField.new("Saturation Eligible", "otcmarkets.linkats.referencedatanocusip.link.v4.13.saturationeligible", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Indicates if a security is eligible to have their quotes saturated")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_action = ProtoField.new("Security Action", "otcmarkets.linkats.referencedatanocusip.link.v4.13.securityaction", ftypes.UINT8, nil, nil, nil, "Security action indicator.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_desc = ProtoField.new("Security Desc", "otcmarkets.linkats.referencedatanocusip.link.v4.13.securitydesc", ftypes.STRING, nil, nil, nil, "Security description.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_detail = ProtoField.new("Security Detail", "otcmarkets.linkats.referencedatanocusip.link.v4.13.securitydetail", ftypes.STRING, nil, nil, nil, "SecurityDetail")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_detail_name = ProtoField.new("Security Detail Name", "otcmarkets.linkats.referencedatanocusip.link.v4.13.securitydetailname", ftypes.STRING)
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_detail_size = ProtoField.new("Security Detail Size", "otcmarkets.linkats.referencedatanocusip.link.v4.13.securitydetailsize", ftypes.UINT8, nil, nil, nil, "Size of the SecurityDetail field. If zero, SecurityDetail is not present.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_id = ProtoField.new("Security Id", "otcmarkets.linkats.referencedatanocusip.link.v4.13.securityid", ftypes.UINT32, nil, nil, nil, "Unique security ID issued by OTC Markets.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_status = ProtoField.new("Security Status", "otcmarkets.linkats.referencedatanocusip.link.v4.13.securitystatus", ftypes.STRING, nil, nil, nil, "Current security status.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_type = ProtoField.new("Security Type", "otcmarkets.linkats.referencedatanocusip.link.v4.13.securitytype", ftypes.STRING, nil, nil, nil, "Indicates the type of security.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.seq_num = ProtoField.new("Seq Num", "otcmarkets.linkats.referencedatanocusip.link.v4.13.seqnum", ftypes.UINT32, nil, nil, nil, "Channel specific Sequence number of packet")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.seq_num_reset = ProtoField.new("Seq Num Reset", "otcmarkets.linkats.referencedatanocusip.link.v4.13.seqnumreset", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "indicates that the channel sequence numbers are being reset to 1")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.short_name = ProtoField.new("Short Name", "otcmarkets.linkats.referencedatanocusip.link.v4.13.shortname", ftypes.STRING, nil, nil, nil, "Short name of the security.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_end_time_milli_utc = ProtoField.new("Spin End Time Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.spinendtimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_end_time_milli = ProtoField.new("Spin End Time Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.spinendtimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_last_seq_num = ProtoField.new("Spin Last Seq Num", "otcmarkets.linkats.referencedatanocusip.link.v4.13.spinlastseqnum", ftypes.UINT32, nil, nil, nil, "Last sequence number applied to this spin.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_msg_ct = ProtoField.new("Spin Msg Ct", "otcmarkets.linkats.referencedatanocusip.link.v4.13.spinmsgct", ftypes.UINT32, nil, nil, nil, "Total number of messages in the spin.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_start_time_milli_utc = ProtoField.new("Spin Start Time Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.spinstarttimemilli.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_start_time_milli = ProtoField.new("Spin Start Time Milli", "otcmarkets.linkats.referencedatanocusip.link.v4.13.spinstarttimemilli", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Milliseconds since UTC epoch.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_type = ProtoField.new("Spin Type", "otcmarkets.linkats.referencedatanocusip.link.v4.13.spintype", ftypes.UINT8)
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.symbol = ProtoField.new("Symbol", "otcmarkets.linkats.referencedatanocusip.link.v4.13.symbol", ftypes.STRING, nil, nil, nil, "Ticker symbol.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.test = ProtoField.new("Test", "otcmarkets.linkats.referencedatanocusip.link.v4.13.test", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Packet contains test messages")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.tier = ProtoField.new("Tier", "otcmarkets.linkats.referencedatanocusip.link.v4.13.tier", ftypes.UINT8, nil, nil, nil, "Market tier assigned by OTC Markets Group.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.tokenized_security = ProtoField.new("Tokenized Security", "otcmarkets.linkats.referencedatanocusip.link.v4.13.tokenizedsecurity", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Indicates security is enabled for tokenization.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.tokenized_security_orf_reportable = ProtoField.new("Tokenized Security Orf Reportable", "otcmarkets.linkats.referencedatanocusip.link.v4.13.tokenizedsecurityorfreportable", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Indicates tokenized security is ORF reportable.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.trades_in_fractions = ProtoField.new("Trades In Fractions", "otcmarkets.linkats.referencedatanocusip.link.v4.13.tradesinfractions", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Indicates security is enabled to quote and trade fractional shares.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.trading_flat = ProtoField.new("Trading Flat", "otcmarkets.linkats.referencedatanocusip.link.v4.13.tradingflat", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Indicates if the security is trading flat (no coupon)")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.unsolicited_only = ProtoField.new("Unsolicited Only", "otcmarkets.linkats.referencedatanocusip.link.v4.13.unsolicitedonly", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Unsolicited quotes only")

-- OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13 Framing
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message = ProtoField.new("Message", "otcmarkets.linkats.referencedatanocusip.link.v4.13.message", ftypes.STRING)
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_header = ProtoField.new("Message Header", "otcmarkets.linkats.referencedatanocusip.link.v4.13.messageheader", ftypes.STRING, nil, nil, nil, "Otc Udp Message Header")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.packet = ProtoField.new("Packet", "otcmarkets.linkats.referencedatanocusip.link.v4.13.packet", ftypes.STRING, nil, nil, nil, "Otc Udp Packet")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.packet_header = ProtoField.new("Packet Header", "otcmarkets.linkats.referencedatanocusip.link.v4.13.packetheader", ftypes.STRING)

-- OtcMarkets LinkAts ReferenceDataNoCusip 4.13 Application Messages
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.end_of_spin_message = ProtoField.new("End Of Spin Message", "otcmarkets.linkats.referencedatanocusip.link.v4.13.endofspinmessage", ftypes.STRING, nil, nil, nil, "This message appears on all channels and indicates the end of a spin message cycle.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.extended_security_no_cusip_message = ProtoField.new("Extended Security No Cusip Message", "otcmarkets.linkats.referencedatanocusip.link.v4.13.extendedsecuritynocusipmessage", ftypes.STRING, nil, nil, nil, "Extended security attribute information for OTC Markets securities. Sent on the Reference Data channel without CUSIP.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_close_message = ProtoField.new("Market Close Message", "otcmarkets.linkats.referencedatanocusip.link.v4.13.marketclosemessage", ftypes.STRING, nil, nil, nil, "This message is sent out at 5 PM on all channels. The message can also be sent mid-day if a technical outage causes a temporary closure of the market.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_open_message = ProtoField.new("Market Open Message", "otcmarkets.linkats.referencedatanocusip.link.v4.13.marketopenmessage", ftypes.STRING, nil, nil, nil, "This message is sent out at 6 AM on all channels. The message can also be sent mid-day if a technical outage caused a temporary closure of the market.")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.start_of_spin_message = ProtoField.new("Start Of Spin Message", "otcmarkets.linkats.referencedatanocusip.link.v4.13.startofspinmessage", ftypes.STRING, nil, nil, nil, "This message appears on all channels and indicates the beginning of a spin message cycle.")

-- OtcMarkets LinkAts ReferenceDataNoCusip 4.13 Session Messages
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.heartbeat_packet = ProtoField.new("Heartbeat Packet", "otcmarkets.linkats.referencedatanocusip.link.v4.13.heartbeatpacket", ftypes.BYTES, nil, nil, nil, "Otc Markets heartbeat, a packet header with no messages behind it")

-- OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13 Generated Fields
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_index = ProtoField.new("Message Index", "otcmarkets.linkats.referencedatanocusip.link.v4.13.messageindex", ftypes.UINT16)
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "otcmarkets.linkats.referencedatanocusip.link.v4.13.messagesequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13 Formatting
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
otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13 Show Options
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_application_messages then
    show.application_messages = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_application_messages
  end
  if show.headers ~= omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_headers then
    show.headers = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_headers
  end
  if show.structs ~= omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_structs then
    show.structs = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_structs
  end
  if show.indexes ~= omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_indexes then
    show.indexes = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_indexes
  end
  if show.sequences ~= omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_sequences then
    show.sequences = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.show_sequences
  end
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format ~= omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.timestamp_format then
    otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.prefs.timestamp_format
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
-- OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Adr Level: ADR level. Equity ADR/GDR only.

otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_level = {}

-- Size: Adr Level
otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_level.size = 15

-- Parse: Adr Level
otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_level.parse = TvbRange.string

-- Display: Adr Level
otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_level.display = function(value)
  return "Adr Level: "..value
end

-- Dissect: Adr Level
otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_level.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_level.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_level.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.adr_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Adr Ratio: ADR ratio with 6 decimal places assumed. Equity ADR/GDR only.

otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio = {}

-- Size: Adr Ratio
otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.size = 8

-- Parse: Adr Ratio
otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.parse = TvbRange.uint64

-- Display: Adr Ratio
otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Adr Ratio: No Value"
  end

  return "Adr Ratio: "..value
end

-- Translate: Adr Ratio
otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Adr Ratio
otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.parse(range)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.translate(raw)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.adr_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Asset Class: Asset class of the security.

otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class = {}

-- Size: Asset Class
otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.size = 1

-- Parse: Asset Class
otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.parse = TvbRange.uint

-- Display: Asset Class
otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.labels = {
  [1] = "Asset Class: Equity (1)",
  [2] = "Asset Class: Fixed Income (2)",
}

otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.display = function(value)
  return otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.labels[value] or "Asset Class: Unknown("..value..")"
end

-- Dissect: Asset Class
otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.asset_class, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Callable Date Milli: Callable date in milliseconds since UTC epoch. Fixed income only.

otcmarkets_linkats_referencedatanocusip_link_v4_13.callable_date_milli = {}

-- Size: Callable Date Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.callable_date_milli.size = 8

-- Parse: Callable Date Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.callable_date_milli.parse = TvbRange.uint64

-- Dissect: Callable Date Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.callable_date_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.callable_date_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.callable_date_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.callable_date_milli
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.callable_date_milli_utc end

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

otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num = {}

-- Size: Channel Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.size = 4

-- Parse: Channel Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.parse = TvbRange.uint

-- Display: Channel Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.display = function(value)
  return "Channel Seq Num: "..value
end

-- Dissect: Channel Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.channel_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Coupon: Coupon rate with 6 decimal places assumed. Fixed income only.

otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon = {}

-- Size: Coupon
otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.size = 8

-- Parse: Coupon
otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.parse = TvbRange.uint64

-- Display: Coupon
otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Coupon: No Value"
  end

  return "Coupon: "..value
end

-- Translate: Coupon
otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Coupon
otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.parse(range)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.translate(raw)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.coupon, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Disclosure Status: Current disclosure status of the issuer.

otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status = {}

-- Size: Disclosure Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.size = 1

-- Parse: Disclosure Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.parse = TvbRange.uint

-- Display: Disclosure Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.labels = {
  [0] = "Disclosure Status: No Disclosure (0)",
  [2] = "Disclosure Status: Current Information (2)",
  [3] = "Disclosure Status: Limited Information (3)",
  [4] = "Disclosure Status: No Information (4)",
}

otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.display = function(value)
  return otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.labels[value] or "Disclosure Status: Unknown("..value..")"
end

-- Dissect: Disclosure Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.disclosure_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issuer Name

otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_name = {}

-- Display: Issuer Name
otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_name.display = function(value)
  return "Issuer Name: "..value
end

-- Dissect runtime sized field: Issuer Name
otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_name.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_name.display(value, packet, parent, size)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.issuer_name, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Issuer Size: Size of the IssuerName field. If zero, IssuerName is not present.

otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_size = {}

-- Size: Issuer Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_size.size = 1

-- Parse: Issuer Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_size.parse = TvbRange.uint

-- Display: Issuer Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_size.display = function(value)
  return "Issuer Size: "..value
end

-- Dissect: Issuer Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_size.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.issuer_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Update Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_referencedatanocusip_link_v4_13.last_update_milli = {}

-- Size: Last Update Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.last_update_milli.size = 8

-- Parse: Last Update Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.last_update_milli.parse = TvbRange.uint64

-- Dissect: Last Update Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.last_update_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.last_update_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.last_update_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.last_update_milli
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.last_update_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Market Close: Anticipated market close time in milliseconds since UTC epoch.

otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close = {}

-- Size: Market Close
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close.size = 8

-- Parse: Market Close
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close.parse = TvbRange.uint64

-- Dissect: Market Close
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_close
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_close_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Market Close Time Milli: Market close time in milliseconds since UTC epoch midnight.

otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_time_milli = {}

-- Size: Market Close Time Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_time_milli.size = 8

-- Parse: Market Close Time Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_time_milli.parse = TvbRange.uint64

-- Dissect: Market Close Time Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_close_time_milli
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_close_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Market Msg Ct: Total day message count.

otcmarkets_linkats_referencedatanocusip_link_v4_13.market_msg_ct = {}

-- Size: Market Msg Ct
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_msg_ct.size = 4

-- Parse: Market Msg Ct
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_msg_ct.parse = TvbRange.uint

-- Display: Market Msg Ct
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_msg_ct.display = function(value)
  return "Market Msg Ct: "..value
end

-- Dissect: Market Msg Ct
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_msg_ct.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_msg_ct.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_msg_ct.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_msg_ct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_msg_ct, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Open: Market open time in milliseconds since UTC epoch.

otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open = {}

-- Size: Market Open
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open.size = 8

-- Parse: Market Open
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open.parse = TvbRange.uint64

-- Dissect: Market Open
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_open
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_open_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date Milli: Maturity date in milliseconds since UTC epoch. Fixed income only.

otcmarkets_linkats_referencedatanocusip_link_v4_13.maturity_date_milli = {}

-- Size: Maturity Date Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.maturity_date_milli.size = 8

-- Parse: Maturity Date Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.maturity_date_milli.parse = TvbRange.uint64

-- Dissect: Maturity Date Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.maturity_date_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.maturity_date_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.maturity_date_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.maturity_date_milli
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.maturity_date_milli_utc end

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

otcmarkets_linkats_referencedatanocusip_link_v4_13.message_count = {}

-- Size: Message Count
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_count.size = 1

-- Parse: Message Count
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_count.parse = TvbRange.uint

-- Display: Message Count
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_count.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_count.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_count.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Size: Size of message in bytes

otcmarkets_linkats_referencedatanocusip_link_v4_13.message_size = {}

-- Size: Message Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_size.size = 2

-- Parse: Message Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_size.parse = TvbRange.uint

-- Display: Message Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_size.display = function(value)
  return "Message Size: "..value
end

-- Dissect: Message Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_size.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type = {}

-- Size: Message Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.size = 1

-- Parse: Message Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.parse = TvbRange.uint

-- Display: Message Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.labels = {
  [11] = "Message Type: Start Of Spin Message (11)",
  [12] = "Message Type: End Of Spin Message (12)",
  [13] = "Message Type: Market Open Message (13)",
  [14] = "Message Type: Market Close Message (14)",
  [16] = "Message Type: Extended Security No Cusip Message (16)",
}

otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.display = function(value)
  return otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Otc Issuer Id: Unique OTC issuer identifier.

otcmarkets_linkats_referencedatanocusip_link_v4_13.otc_issuer_id = {}

-- Size: Otc Issuer Id
otcmarkets_linkats_referencedatanocusip_link_v4_13.otc_issuer_id.size = 4

-- Parse: Otc Issuer Id
otcmarkets_linkats_referencedatanocusip_link_v4_13.otc_issuer_id.parse = TvbRange.uint

-- Display: Otc Issuer Id
otcmarkets_linkats_referencedatanocusip_link_v4_13.otc_issuer_id.display = function(value)
  return "Otc Issuer Id: "..value
end

-- Dissect: Otc Issuer Id
otcmarkets_linkats_referencedatanocusip_link_v4_13.otc_issuer_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.otc_issuer_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.otc_issuer_id.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.otc_issuer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.otc_issuer_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Milli: Milliseconds since local time midnight (EST/EDT)

otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_milli = {}

-- Size: Packet Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_milli.size = 4

-- Parse: Packet Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_milli.parse = TvbRange.uint

-- Display: Packet Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_milli.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 0 then
    return "Packet Milli: "..value
  end

  -- Parse milliseconds since midnight
  local seconds = math.floor(value / 1000)
  local milliseconds = value % 1000

  -- Full datetime mode (the day the frame that carried it settled on)
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Packet Milli: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%03d", milliseconds).." America/New York"
      end

      local format = otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Packet Milli: "..os.date(format, settled + seconds)..string.format("%03d", milliseconds)
    end
  end

  -- Time of day mode
  return "Packet Milli: "..os.date("!%H:%M:%S.", seconds)..string.format("%03d", milliseconds)
end

-- Dissect: Packet Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_milli.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_milli.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.packet_milli, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Size: Size of packet in bytes

otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_size = {}

-- Size: Packet Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_size.size = 2

-- Parse: Packet Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_size.parse = TvbRange.uint

-- Display: Packet Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_size.display = function(value)
  return "Packet Size: "..value
end

-- Dissect: Packet Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_size.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.packet_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Par Value: Par value with 6 decimal places assumed. Zero indicates not available.

otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value = {}

-- Size: Par Value
otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.size = 8

-- Parse: Par Value
otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.parse = TvbRange.uint64

-- Display: Par Value
otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.display = function(raw, value)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return "Par Value: No Value"
  end

  return "Par Value: "..value
end

-- Translate: Par Value
otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.translate = function(raw)
  -- Check null sentinel value
  if raw == UInt64(0x00000000, 0x00000000) then
    return 0/0
  end

  return raw:tonumber()/1000000
end

-- Dissect: Par Value
otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.size
  local range = buffer(offset, length)
  local raw = otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.parse(range)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.translate(raw)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.display(raw, value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.par_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Primary Market: Primary market or exchange where the security trades.

otcmarkets_linkats_referencedatanocusip_link_v4_13.primary_market = {}

-- Size: Primary Market
otcmarkets_linkats_referencedatanocusip_link_v4_13.primary_market.size = 3

-- Parse: Primary Market
otcmarkets_linkats_referencedatanocusip_link_v4_13.primary_market.parse = TvbRange.string

-- Display: Primary Market
otcmarkets_linkats_referencedatanocusip_link_v4_13.primary_market.display = function(value)
  return "Primary Market: "..value
end

-- Dissect: Primary Market
otcmarkets_linkats_referencedatanocusip_link_v4_13.primary_market.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.primary_market.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.primary_market.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.primary_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.primary_market, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reporting Status: Reporting status of the issuer.

otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status = {}

-- Size: Reporting Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.size = 1

-- Parse: Reporting Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.parse = TvbRange.string

-- Display: Reporting Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.labels = {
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

otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.display = function(value)
  return otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.labels[value] or "Reporting Status: Unknown("..value..")"
end

-- Dissect: Reporting Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.reporting_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Action: Security action indicator.

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action = {}

-- Size: Security Action
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.size = 1

-- Parse: Security Action
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.parse = TvbRange.uint

-- Display: Security Action
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.labels = {
  [1] = "Security Action: Update (1)",
  [2] = "Security Action: Add (2)",
  [3] = "Security Action: Delete (3)",
  [4] = "Security Action: Spin (4)",
}

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.display = function(value)
  return otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.labels[value] or "Security Action: Unknown("..value..")"
end

-- Dissect: Security Action
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Desc: Security description.

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_desc = {}

-- Size: Security Desc
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_desc.size = 25

-- Parse: Security Desc
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_desc.parse = TvbRange.string

-- Display: Security Desc
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_desc.display = function(value)
  return "Security Desc: "..value
end

-- Dissect: Security Desc
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_desc.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_desc.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_desc.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_desc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_desc, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Detail Name

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_name = {}

-- Display: Security Detail Name
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_name.display = function(value)
  return "Security Detail Name: "..value
end

-- Dissect runtime sized field: Security Detail Name
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_name.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string(ENC_UTF_8)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_name.display(value, packet, parent, size)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_detail_name, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Security Detail Size: Size of the SecurityDetail field. If zero, SecurityDetail is not present.

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_size = {}

-- Size: Security Detail Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_size.size = 1

-- Parse: Security Detail Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_size.parse = TvbRange.uint

-- Display: Security Detail Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_size.display = function(value)
  return "Security Detail Size: "..value
end

-- Dissect: Security Detail Size
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_size.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_size.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_size.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_detail_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id: Unique security ID issued by OTC Markets.

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_id = {}

-- Size: Security Id
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_id.size = 4

-- Parse: Security Id
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_id.parse = TvbRange.uint

-- Display: Security Id
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_id.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_id.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_id.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Status: Current security status.

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status = {}

-- Size: Security Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.size = 1

-- Parse: Security Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.parse = TvbRange.string

-- Display: Security Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.labels = {
  ["A"] = "Security Status: Active (A)",
  ["Q"] = "Security Status: Quote Only (Q)",
  ["S"] = "Security Status: Suspended (S)",
  ["H"] = "Security Status: Halted (H)",
  ["I"] = "Security Status: Internal Halt (I)",
  ["R"] = "Security Status: Revoked (R)",
  ["D"] = "Security Status: Deleted (D)",
}

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.display = function(value)
  return otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.labels[value] or "Security Status: Unknown("..value..")"
end

-- Dissect: Security Status
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type: Indicates the type of security.

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type = {}

-- Size: Security Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.size = 5

-- Parse: Security Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.parse = TvbRange.string

-- Display: Security Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.labels = {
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

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.display = function(value)
  return otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.labels[value] or "Security Type: Unknown("..value..")"
end

-- Dissect: Security Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Seq Num: Channel specific Sequence number of packet

otcmarkets_linkats_referencedatanocusip_link_v4_13.seq_num = {}

-- Size: Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.seq_num.size = 4

-- Parse: Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.seq_num.parse = TvbRange.uint

-- Display: Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.seq_num.display = function(value)
  return "Seq Num: "..value
end

-- Dissect: Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.seq_num.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Name: Short name of the security.

otcmarkets_linkats_referencedatanocusip_link_v4_13.short_name = {}

-- Size: Short Name
otcmarkets_linkats_referencedatanocusip_link_v4_13.short_name.size = 25

-- Parse: Short Name
otcmarkets_linkats_referencedatanocusip_link_v4_13.short_name.parse = TvbRange.string

-- Display: Short Name
otcmarkets_linkats_referencedatanocusip_link_v4_13.short_name.display = function(value)
  return "Short Name: "..value
end

-- Dissect: Short Name
otcmarkets_linkats_referencedatanocusip_link_v4_13.short_name.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.short_name.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.short_name.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.short_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.short_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin End Time Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_end_time_milli = {}

-- Size: Spin End Time Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_end_time_milli.size = 8

-- Parse: Spin End Time Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_end_time_milli.parse = TvbRange.uint64

-- Dissect: Spin End Time Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_end_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_end_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_end_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_end_time_milli
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_end_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Spin Last Seq Num: Last sequence number applied to this spin.

otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num = {}

-- Size: Spin Last Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.size = 4

-- Parse: Spin Last Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.parse = TvbRange.uint

-- Display: Spin Last Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.display = function(value)
  return "Spin Last Seq Num: "..value
end

-- Dissect: Spin Last Seq Num
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_last_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Msg Ct: Total number of messages in the spin.

otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_msg_ct = {}

-- Size: Spin Msg Ct
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_msg_ct.size = 4

-- Parse: Spin Msg Ct
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_msg_ct.parse = TvbRange.uint

-- Display: Spin Msg Ct
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_msg_ct.display = function(value)
  return "Spin Msg Ct: "..value
end

-- Dissect: Spin Msg Ct
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_msg_ct.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_msg_ct.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_msg_ct.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_msg_ct.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_msg_ct, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spin Start Time Milli: Milliseconds since UTC epoch.

otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_start_time_milli = {}

-- Size: Spin Start Time Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_start_time_milli.size = 8

-- Parse: Spin Start Time Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_start_time_milli.parse = TvbRange.uint64

-- Dissect: Spin Start Time Milli
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_start_time_milli.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_start_time_milli.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_start_time_milli.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_start_time_milli
  if otcmarkets_linkats_referencedatanocusip_link_v4_13.timestamp_format == 3 then field = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_start_time_milli_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Spin Type

otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type = {}

-- Size: Spin Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.size = 1

-- Parse: Spin Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.parse = TvbRange.uint

-- Display: Spin Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.labels = {
  [1] = "Spin Type: Reference (1)",
  [2] = "Spin Type: Market Data (2)",
  [3] = "Spin Type: Opening (3)",
}

otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.display = function(value)
  return otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.labels[value] or "Spin Type: Unknown("..value..")"
end

-- Dissect: Spin Type
otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.spin_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Ticker symbol.

otcmarkets_linkats_referencedatanocusip_link_v4_13.symbol = {}

-- Size: Symbol
otcmarkets_linkats_referencedatanocusip_link_v4_13.symbol.size = 10

-- Parse: Symbol
otcmarkets_linkats_referencedatanocusip_link_v4_13.symbol.parse = TvbRange.string

-- Display: Symbol
otcmarkets_linkats_referencedatanocusip_link_v4_13.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
otcmarkets_linkats_referencedatanocusip_link_v4_13.symbol.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.symbol.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.symbol.parse(range, ENC_UTF_8)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tier: Market tier assigned by OTC Markets Group.

otcmarkets_linkats_referencedatanocusip_link_v4_13.tier = {}

-- Size: Tier
otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.size = 1

-- Parse: Tier
otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.parse = TvbRange.uint

-- Display: Tier
otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.labels = {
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

otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.display = function(value)
  return otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.labels[value] or "Tier: Unknown("..value..")"
end

-- Dissect: Tier
otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.dissect = function(buffer, offset, packet, parent)
  local length = otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.size
  local range = buffer(offset, length)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.tier, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13
-----------------------------------------------------------------------

-- ***********************************************************************
-- Issuer

otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer = {}

-- Calculate size of: Issuer
otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer.size = function(buffer, offset)
  local index = 0

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_size.size

  local issuer_size = buffer(offset + 0, 1):uint()

  if issuer_size > 0 then
    -- Parse runtime size of: Issuer Name
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Issuer
otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Issuer
otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Issuer Size: Unsigned Integer
  index, issuer_size = otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_size.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Issuer Name
  local issuer_name = nil

  local issuer_name_exists = issuer_size > 0

  if issuer_name_exists then

    -- Runtime Size Of: Issuer Name
    index, issuer_name = otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer_name.dissect(buffer, index, packet, parent, issuer_size)
  end

  return index
end

-- Dissect: Issuer
otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.issuer, buffer(offset, 0))
    local index = otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Detail

otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail = {}

-- Calculate size of: Security Detail
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail.size = function(buffer, offset)
  local index = 0

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_size.size

  local security_detail_size = buffer(offset + 0, 1):uint()

  if security_detail_size > 0 then
    -- Parse runtime size of: Security Detail Name
    index = index + buffer(offset + index - 1, 1):uint()

  end

  return index
end

-- Display: Security Detail
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Detail
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Detail Size: Unsigned Integer
  index, security_detail_size = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_size.dissect(buffer, index, packet, parent)

  -- Runtime optional field: Security Detail Name
  local security_detail_name = nil

  local security_detail_name_exists = security_detail_size > 0

  if security_detail_name_exists then

    -- Runtime Size Of: Security Detail Name
    index, security_detail_name = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail_name.dissect(buffer, index, packet, parent, security_detail_size)
  end

  return index
end

-- Dissect: Security Detail
otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.security_detail, buffer(offset, 0))
    local index = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Extended Security Flags: notes security level attributes

otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags = {}

-- Size: Extended Security Flags
otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.size = 2

-- Parse: Extended Security Flags
otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.parse = TvbRange.uint

-- Display: Extended Security Flags
otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.display = function(range, value, packet, parent)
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
otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.bits = function(range, value, packet, parent)

  -- Proprietary Quote Eligible: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.proprietary_quote_eligible, range, value)

  -- Caveat Emptor Warning: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.caveat_emptor_warning, range, value)

  -- Qualified Institutional Buyers Only: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.qualified_institutional_buyers_only, range, value)

  -- Unsolicited Only: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.unsolicited_only, range, value)

  -- Multiplier Flag: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.multiplier_flag, range, value)

  -- Otc Link Ecn Eligible: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.otc_link_ecn_eligible, range, value)

  -- Otc Link Messaging Disabled: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.otc_link_messaging_disabled, range, value)

  -- Saturation Eligible: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.saturation_eligible, range, value)

  -- Investment Grade: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.investment_grade, range, value)

  -- Trading Flat: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.trading_flat, range, value)

  -- Callable: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.callable, range, value)

  -- Trades In Fractions: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.trades_in_fractions, range, value)

  -- Tokenized Security: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.tokenized_security, range, value)

  -- Tokenized Security Orf Reportable: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.tokenized_security_orf_reportable, range, value)

  -- Reserved 2: 2 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.reserved_2, range, value)
end

-- Dissect: Extended Security Flags
otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.size
  local range = buffer(offset, size)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.extended_security_flags, range, display)

  if show.structs then
    otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Extended Security No Cusip Message: Extended security attribute information for OTC Markets
-- securities. Sent on the Reference Data channel without CUSIP.

otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_no_cusip_message = {}

-- Calculate size of: Extended Security No Cusip Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_no_cusip_message.size = function(buffer, offset)
  local index = 0

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.symbol.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.last_update_milli.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.otc_issuer_id.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.security_desc.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.short_name.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.primary_market.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.security_id.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.maturity_date_milli.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.callable_date_milli.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_level.size

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail.size(buffer, offset + index)

  index = index + otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer.size(buffer, offset + index)

  return index
end

-- Display: Extended Security No Cusip Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_no_cusip_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Security No Cusip Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_no_cusip_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Symbol: UTF-8
  index, symbol = otcmarkets_linkats_referencedatanocusip_link_v4_13.symbol.dissect(buffer, index, packet, parent)

  -- Last Update Milli: Unsigned Integer
  index, last_update_milli = otcmarkets_linkats_referencedatanocusip_link_v4_13.last_update_milli.dissect(buffer, index, packet, parent)

  -- Security Action: Unsigned Integer
  index, security_action = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_action.dissect(buffer, index, packet, parent)

  -- Otc Issuer Id: Unsigned Integer
  index, otc_issuer_id = otcmarkets_linkats_referencedatanocusip_link_v4_13.otc_issuer_id.dissect(buffer, index, packet, parent)

  -- Security Desc: UTF-8
  index, security_desc = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_desc.dissect(buffer, index, packet, parent)

  -- Short Name: UTF-8
  index, short_name = otcmarkets_linkats_referencedatanocusip_link_v4_13.short_name.dissect(buffer, index, packet, parent)

  -- Asset Class: Unsigned Integer
  index, asset_class = otcmarkets_linkats_referencedatanocusip_link_v4_13.asset_class.dissect(buffer, index, packet, parent)

  -- Security Type: UTF-8
  index, security_type = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_type.dissect(buffer, index, packet, parent)

  -- Primary Market: UTF-8
  index, primary_market = otcmarkets_linkats_referencedatanocusip_link_v4_13.primary_market.dissect(buffer, index, packet, parent)

  -- Security Id: Unsigned Integer
  index, security_id = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_id.dissect(buffer, index, packet, parent)

  -- Extended Security Flags: Struct of 15 fields
  index, extended_security_flags = otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_flags.dissect(buffer, index, packet, parent)

  -- Tier: Unsigned Integer
  index, tier = otcmarkets_linkats_referencedatanocusip_link_v4_13.tier.dissect(buffer, index, packet, parent)

  -- Reporting Status: UTF-8
  index, reporting_status = otcmarkets_linkats_referencedatanocusip_link_v4_13.reporting_status.dissect(buffer, index, packet, parent)

  -- Disclosure Status: Unsigned Integer
  index, disclosure_status = otcmarkets_linkats_referencedatanocusip_link_v4_13.disclosure_status.dissect(buffer, index, packet, parent)

  -- Security Status: UTF-8
  index, security_status = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_status.dissect(buffer, index, packet, parent)

  -- Par Value: Unsigned Integer
  index, par_value = otcmarkets_linkats_referencedatanocusip_link_v4_13.par_value.dissect(buffer, index, packet, parent)

  -- Coupon: Unsigned Integer
  index, coupon = otcmarkets_linkats_referencedatanocusip_link_v4_13.coupon.dissect(buffer, index, packet, parent)

  -- Maturity Date Milli: Unsigned Integer
  index, maturity_date_milli = otcmarkets_linkats_referencedatanocusip_link_v4_13.maturity_date_milli.dissect(buffer, index, packet, parent)

  -- Callable Date Milli: Unsigned Integer
  index, callable_date_milli = otcmarkets_linkats_referencedatanocusip_link_v4_13.callable_date_milli.dissect(buffer, index, packet, parent)

  -- Adr Ratio: Unsigned Integer
  index, adr_ratio = otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_ratio.dissect(buffer, index, packet, parent)

  -- Adr Level: UTF-8
  index, adr_level = otcmarkets_linkats_referencedatanocusip_link_v4_13.adr_level.dissect(buffer, index, packet, parent)

  -- Security Detail: Struct of 2 fields
  index, security_detail = otcmarkets_linkats_referencedatanocusip_link_v4_13.security_detail.dissect(buffer, index, packet, parent)

  -- Issuer: Struct of 2 fields
  index, issuer = otcmarkets_linkats_referencedatanocusip_link_v4_13.issuer.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Extended Security No Cusip Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_no_cusip_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.extended_security_no_cusip_message, buffer(offset, 0))
    local index = otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_no_cusip_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_no_cusip_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_no_cusip_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Close Message: This message is sent out at 5 PM on all channels. The message can also be
-- sent mid-day if a technical outage causes a temporary closure of the market.

otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_message = {}

-- Size: Market Close Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_message.size =
  otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_time_milli.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.market_msg_ct.size

-- Display: Market Close Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Close Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Market Close Time Milli: Unsigned Integer
  index, market_close_time_milli = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_time_milli.dissect(buffer, index, packet, parent)

  -- Market Msg Ct: Unsigned Integer
  index, market_msg_ct = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_msg_ct.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Close Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_close_message, buffer(offset, 0))
    local index = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Market Open Message: This message is sent out at 6 AM on all channels. The message can also be
-- sent mid-day if a technical outage caused a temporary closure of the market.

otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open_message = {}

-- Size: Market Open Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open_message.size =
  otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close.size

-- Display: Market Open Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Open Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Market Open: Unsigned Integer
  index, market_open = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open.dissect(buffer, index, packet, parent)

  -- Market Close: Unsigned Integer
  index, market_close = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Open Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.market_open_message, buffer(offset, 0))
    local index = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Spin Message: This message appears on all channels and indicates the end of a spin message
-- cycle.

otcmarkets_linkats_referencedatanocusip_link_v4_13.end_of_spin_message = {}

-- Size: End Of Spin Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.end_of_spin_message.size =
  otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_msg_ct.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_end_time_milli.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.size

-- Display: End Of Spin Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.end_of_spin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Spin Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.end_of_spin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Spin Type: Unsigned Byte
  index, spin_type = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.dissect(buffer, index, packet, parent)

  -- Spin Msg Ct: Unsigned Integer
  index, spin_msg_ct = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_msg_ct.dissect(buffer, index, packet, parent)

  -- Spin End Time Milli: Unsigned Integer
  index, spin_end_time_milli = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_end_time_milli.dissect(buffer, index, packet, parent)

  -- Spin Last Seq Num: Unsigned Integer
  index, spin_last_seq_num = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Spin Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.end_of_spin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.end_of_spin_message, buffer(offset, 0))
    local index = otcmarkets_linkats_referencedatanocusip_link_v4_13.end_of_spin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.end_of_spin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_referencedatanocusip_link_v4_13.end_of_spin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Start Of Spin Message: This message appears on all channels and indicates the beginning of a spin
-- message cycle.

otcmarkets_linkats_referencedatanocusip_link_v4_13.start_of_spin_message = {}

-- Size: Start Of Spin Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.start_of_spin_message.size =
  otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_start_time_milli.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.size

-- Display: Start Of Spin Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.start_of_spin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Start Of Spin Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.start_of_spin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Channel Seq Num: Unsigned Integer
  index, channel_seq_num = otcmarkets_linkats_referencedatanocusip_link_v4_13.channel_seq_num.dissect(buffer, index, packet, parent)

  -- Spin Type: Unsigned Byte
  index, spin_type = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_type.dissect(buffer, index, packet, parent)

  -- Spin Start Time Milli: Unsigned Integer
  index, spin_start_time_milli = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_start_time_milli.dissect(buffer, index, packet, parent)

  -- Spin Last Seq Num: Unsigned Integer
  index, spin_last_seq_num = otcmarkets_linkats_referencedatanocusip_link_v4_13.spin_last_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Start Of Spin Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.start_of_spin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.start_of_spin_message, buffer(offset, 0))
    local index = otcmarkets_linkats_referencedatanocusip_link_v4_13.start_of_spin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.start_of_spin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_referencedatanocusip_link_v4_13.start_of_spin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

otcmarkets_linkats_referencedatanocusip_link_v4_13.payload = {}

-- Dispatch: Payload
otcmarkets_linkats_referencedatanocusip_link_v4_13.payload.dispatch = {
  [11] = otcmarkets_linkats_referencedatanocusip_link_v4_13.start_of_spin_message.dissect,
  [12] = otcmarkets_linkats_referencedatanocusip_link_v4_13.end_of_spin_message.dissect,
  [13] = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_open_message.dissect,
  [14] = otcmarkets_linkats_referencedatanocusip_link_v4_13.market_close_message.dissect,
  [16] = otcmarkets_linkats_referencedatanocusip_link_v4_13.extended_security_no_cusip_message.dissect,
}

-- Dissect: Payload
otcmarkets_linkats_referencedatanocusip_link_v4_13.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = otcmarkets_linkats_referencedatanocusip_link_v4_13.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Otc Udp Message Header

otcmarkets_linkats_referencedatanocusip_link_v4_13.message_header = {}

-- Size: Message Header
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_header.size =
  otcmarkets_linkats_referencedatanocusip_link_v4_13.message_size.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.size

-- Display: Message Header
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Size: 2 Byte Unsigned Fixed Width Integer
  index, message_size = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_size.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 5 values
  index, message_type = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_header, buffer(offset, 0))
    local index = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_referencedatanocusip_link_v4_13.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

otcmarkets_linkats_referencedatanocusip_link_v4_13.message = {}

-- Read runtime size of: Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Size
  local message_size = buffer(offset, 2):uint()

  return message_size
end

-- Display: Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message_sequence_number, UInt64.new(otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_sequence))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 5 branches
  index = otcmarkets_linkats_referencedatanocusip_link_v4_13.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
otcmarkets_linkats_referencedatanocusip_link_v4_13.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = otcmarkets_linkats_referencedatanocusip_link_v4_13.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.message, buffer(offset, 0))
    local current = otcmarkets_linkats_referencedatanocusip_link_v4_13.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    otcmarkets_linkats_referencedatanocusip_link_v4_13.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat Packet: Otc Markets heartbeat, a packet header with no messages behind it

otcmarkets_linkats_referencedatanocusip_link_v4_13.heartbeat_packet = {}

-- Display: Heartbeat Packet
otcmarkets_linkats_referencedatanocusip_link_v4_13.heartbeat_packet.display = function(packet, parent, length)
  return "Heartbeat Packet"
end


-- Dissect: Heartbeat Packet
otcmarkets_linkats_referencedatanocusip_link_v4_13.heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Message Block: Branch

otcmarkets_linkats_referencedatanocusip_link_v4_13.message_block = {}

-- Dispatch: Message Block
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_block.dispatch = {
  [1] = otcmarkets_linkats_referencedatanocusip_link_v4_13.heartbeat_packet.dissect,
}

-- Dissect: Message Block
otcmarkets_linkats_referencedatanocusip_link_v4_13.message_block.dissect = function(buffer, offset, packet, parent, packet_flag)
  local dissect = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_block.dispatch[bit.band(packet_flag, 0x01)]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Size
    local message_size = buffer(offset, 2):uint()

    -- Message: Struct of 2 fields
    offset = otcmarkets_linkats_referencedatanocusip_link_v4_13.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Flag: Packet Flags

otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag = {}

-- Size: Packet Flag
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.size = 1

-- Parse: Packet Flag
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.parse = TvbRange.le_uint

-- Display: Packet Flag
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.display = function(range, value, packet, parent)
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
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.bits = function(range, value, packet, parent)

  -- Heartbeat: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.heartbeat, range, value)

  -- Seq Num Reset: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.seq_num_reset, range, value)

  -- Reserved 4: 4 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.reserved_4, range, value)

  -- Replay: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.replay, range, value)

  -- Test: 1 Bit
  tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.test, range, value)
end

-- Dissect: Packet Flag
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.dissect = function(buffer, offset, packet, parent)
  local size = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.size
  local range = buffer(offset, size)
  local value = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.parse(range)
  local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.display(range, value, packet, parent)
  local element = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.packet_flag, range, display)

  if show.structs then
    otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Packet Header

otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_header = {}

-- Size: Packet Header
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_header.size =
  otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_size.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.seq_num.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.message_count.size + 
  otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_milli.size

-- Display: Packet Header
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Size: 2 Byte Unsigned Fixed Width Integer
  index, packet_size = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_size.dissect(buffer, index, packet, parent)

  -- Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, seq_num = otcmarkets_linkats_referencedatanocusip_link_v4_13.seq_num.dissect(buffer, index, packet, parent)

  -- Packet Flag: Struct of 5 fields
  index, packet_flag = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_flag.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_count.dissect(buffer, index, packet, parent)

  -- Packet Milli: 4 Byte Unsigned Fixed Width Integer
  index, packet_milli = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_milli.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_sequence = seq_num

  return index
end

-- Dissect: Packet Header
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.fields.packet_header, buffer(offset, 0))
    local index = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Otc Udp Packet

otcmarkets_linkats_referencedatanocusip_link_v4_13.packet = {}

-- Verify required size of Udp packet
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet.requiredsize = function(buffer)
  return buffer:len() >= otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_header.size
end

-- Dissect Packet
otcmarkets_linkats_referencedatanocusip_link_v4_13.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = otcmarkets_linkats_referencedatanocusip_link_v4_13.packet_header.dissect(buffer, index, packet, parent)

  -- Message Block: Runtime Type with 2 branches
  index = otcmarkets_linkats_referencedatanocusip_link_v4_13.message_block.dissect(buffer, index, packet, parent, packet_flag)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.init()
end

-- Dissector for OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13
function omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_otcmarkets_linkats_referencedatanocusip_link_v4_13, buffer(), omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.description, "("..buffer:len().." Bytes)")
  return otcmarkets_linkats_referencedatanocusip_link_v4_13.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13 (Udp)
local function omi_otcmarkets_linkats_referencedatanocusip_link_v4_13_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not otcmarkets_linkats_referencedatanocusip_link_v4_13.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_otcmarkets_linkats_referencedatanocusip_link_v4_13
  omi_otcmarkets_linkats_referencedatanocusip_link_v4_13.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13
omi_otcmarkets_linkats_referencedatanocusip_link_v4_13:register_heuristic("udp", omi_otcmarkets_linkats_referencedatanocusip_link_v4_13_udp_heuristic)

-- Register OtcMarkets LinkAts ReferenceDataNoCusip Link 4.13 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_otcmarkets_linkats_referencedatanocusip_link_v4_13)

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
