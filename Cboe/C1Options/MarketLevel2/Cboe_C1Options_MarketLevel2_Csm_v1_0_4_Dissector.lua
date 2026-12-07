-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe C1Options MarketLevel2 Csm 1.0.4 Protocol
local omi_cboe_c1options_marketlevel2_csm_v1_0_4 = Proto("Omi.Cboe.C1Options.MarketLevel2.Csm.v1.0.4", "Cboe C1Options MarketLevel2 Csm 1.0.4")

-- Protocol table
local cboe_c1options_marketlevel2_csm_v1_0_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe C1Options MarketLevel2 Csm 1.0.4 Fields
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.class_key = ProtoField.new("Class Key", "cboe.c1options.marketlevel2.csm.v1.0.4.classkey", ftypes.UINT32, nil, nil, nil, "Product Class key")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.contract_size = ProtoField.new("Contract Size", "cboe.c1options.marketlevel2.csm.v1.0.4.contractsize", ftypes.UINT32, nil, nil, nil, "The number of contracts per unit of size")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.currency_code = ProtoField.new("Currency Code", "cboe.c1options.marketlevel2.csm.v1.0.4.currencycode", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.currency_code_length = ProtoField.new("Currency Code Length", "cboe.c1options.marketlevel2.csm.v1.0.4.currencycodelength", ftypes.UINT8, nil, nil, nil, "Not used")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.currency_code_text = ProtoField.new("Currency Code Text", "cboe.c1options.marketlevel2.csm.v1.0.4.currencycodetext", ftypes.STRING, nil, nil, nil, "Not used")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.exercise_style = ProtoField.new("Exercise Style", "cboe.c1options.marketlevel2.csm.v1.0.4.exercisestyle", ftypes.UINT8)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.first_msg_seq_num = ProtoField.new("First Msg Seq Num", "cboe.c1options.marketlevel2.csm.v1.0.4.firstmsgseqnum", ftypes.UINT32, nil, nil, nil, "The sequence number on the first message in this packet")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.incremental_refresh_md_entry = ProtoField.new("Incremental Refresh Md Entry", "cboe.c1options.marketlevel2.csm.v1.0.4.incrementalrefreshmdentry", ftypes.STRING, nil, nil, nil, "Incremental Refresh MDEntry")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.leg_ratio_qty = ProtoField.new("Leg Ratio Qty", "cboe.c1options.marketlevel2.csm.v1.0.4.legratioqty", ftypes.UINT32, nil, nil, nil, "Leg ratio")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.leg_security_id = ProtoField.new("Leg Security Id", "cboe.c1options.marketlevel2.csm.v1.0.4.legsecurityid", ftypes.UINT32, nil, nil, nil, "SecurityID of the leg")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.leg_side = ProtoField.new("Leg Side", "cboe.c1options.marketlevel2.csm.v1.0.4.legside", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.maturity_date = ProtoField.new("Maturity Date", "cboe.c1options.marketlevel2.csm.v1.0.4.maturitydate", ftypes.UINT64, nil, nil, nil, "Expiration date. Format is “YYYYMMDD”")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.max_strike_price = ProtoField.new("Max Strike Price", "cboe.c1options.marketlevel2.csm.v1.0.4.maxstrikeprice", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.max_strike_price_exponent = ProtoField.new("Max Strike Price Exponent", "cboe.c1options.marketlevel2.csm.v1.0.4.maxstrikepriceexponent", ftypes.INT8, nil, nil, nil, "The maximum allowable strike price.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.max_strike_price_mantissa = ProtoField.new("Max Strike Price Mantissa", "cboe.c1options.marketlevel2.csm.v1.0.4.maxstrikepricemantissa", ftypes.INT32, nil, nil, nil, "The maximum allowable strike price.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_entry_px = ProtoField.new("Md Entry Px", "cboe.c1options.marketlevel2.csm.v1.0.4.mdentrypx", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_entry_px_exponent = ProtoField.new("Md Entry Px Exponent", "cboe.c1options.marketlevel2.csm.v1.0.4.mdentrypxexponent", ftypes.INT8, nil, nil, nil, "Price at this level and side of book.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_entry_px_mantissa = ProtoField.new("Md Entry Px Mantissa", "cboe.c1options.marketlevel2.csm.v1.0.4.mdentrypxmantissa", ftypes.INT32, nil, nil, nil, "Price at this level and side of book.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_entry_size = ProtoField.new("Md Entry Size", "cboe.c1options.marketlevel2.csm.v1.0.4.mdentrysize", ftypes.UINT32, nil, nil, nil, "Quantity for this type of volume.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_entry_type = ProtoField.new("Md Entry Type", "cboe.c1options.marketlevel2.csm.v1.0.4.mdentrytype", ftypes.STRING, nil, nil, nil, "Side of book for this entry.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_price_level = ProtoField.new("Md Price Level", "cboe.c1options.marketlevel2.csm.v1.0.4.mdpricelevel", ftypes.UINT8, nil, nil, nil, "Level number of book for this MDEntry.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_update_action = ProtoField.new("Md Update Action", "cboe.c1options.marketlevel2.csm.v1.0.4.mdupdateaction", ftypes.UINT8, nil, nil, nil, "Indicates how book structure changed. See table: 24 – MD UpdateActions")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_volume_entry = ProtoField.new("Md Volume Entry", "cboe.c1options.marketlevel2.csm.v1.0.4.mdvolumeentry", ftypes.STRING, nil, nil, nil, "Volume Entry for this price level.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_volume_type = ProtoField.new("Md Volume Type", "cboe.c1options.marketlevel2.csm.v1.0.4.mdvolumetype", ftypes.UINT8)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message_count = ProtoField.new("Message Count", "cboe.c1options.marketlevel2.csm.v1.0.4.messagecount", ftypes.UINT8, nil, nil, nil, "The number of messages in this packet")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message_length = ProtoField.new("Message Length", "cboe.c1options.marketlevel2.csm.v1.0.4.messagelength", ftypes.UINT16, nil, nil, nil, "Length of the message in bytes")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message_type = ProtoField.new("Message Type", "cboe.c1options.marketlevel2.csm.v1.0.4.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_above_premium_fraction = ProtoField.new("Minimum Above Premium Fraction", "cboe.c1options.marketlevel2.csm.v1.0.4.minimumabovepremiumfraction", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_above_premium_fraction_exponent = ProtoField.new("Minimum Above Premium Fraction Exponent", "cboe.c1options.marketlevel2.csm.v1.0.4.minimumabovepremiumfractionexponent", ftypes.INT8, nil, nil, nil, "The multiple that premium can be when above the break point.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_above_premium_fraction_mantissa = ProtoField.new("Minimum Above Premium Fraction Mantissa", "cboe.c1options.marketlevel2.csm.v1.0.4.minimumabovepremiumfractionmantissa", ftypes.INT32, nil, nil, nil, "The multiple that premium can be when above the break point.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_below_premium_fraction = ProtoField.new("Minimum Below Premium Fraction", "cboe.c1options.marketlevel2.csm.v1.0.4.minimumbelowpremiumfraction", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_below_premium_fraction_exponent = ProtoField.new("Minimum Below Premium Fraction Exponent", "cboe.c1options.marketlevel2.csm.v1.0.4.minimumbelowpremiumfractionexponent", ftypes.INT8, nil, nil, nil, "The multiple that premium can be when below the break point.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_below_premium_fraction_mantissa = ProtoField.new("Minimum Below Premium Fraction Mantissa", "cboe.c1options.marketlevel2.csm.v1.0.4.minimumbelowpremiumfractionmantissa", ftypes.INT32, nil, nil, nil, "The multiple that premium can be when below the break point.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_strike_price_fraction = ProtoField.new("Minimum Strike Price Fraction", "cboe.c1options.marketlevel2.csm.v1.0.4.minimumstrikepricefraction", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_strike_price_fraction_exponent = ProtoField.new("Minimum Strike Price Fraction Exponent", "cboe.c1options.marketlevel2.csm.v1.0.4.minimumstrikepricefractionexponent", ftypes.INT8, nil, nil, nil, "The minimum interval between strike prices.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_strike_price_fraction_mantissa = ProtoField.new("Minimum Strike Price Fraction Mantissa", "cboe.c1options.marketlevel2.csm.v1.0.4.minimumstrikepricefractionmantissa", ftypes.INT32, nil, nil, nil, "The minimum interval between strike prices.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.msg_seq_num = ProtoField.new("Msg Seq Num", "cboe.c1options.marketlevel2.csm.v1.0.4.msgseqnum", ftypes.UINT32, nil, nil, nil, "Message Sequence Number")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.no_entries = ProtoField.new("No Entries", "cboe.c1options.marketlevel2.csm.v1.0.4.noentries", ftypes.UINT8, nil, nil, nil, "Number of MDEntries in this message. The length of the sequence will not be more than 255")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.no_legs = ProtoField.new("No Legs", "cboe.c1options.marketlevel2.csm.v1.0.4.nolegs", ftypes.UINT8, nil, nil, nil, "Num. of Legs in a strategy product.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.packet_length = ProtoField.new("Packet Length", "cboe.c1options.marketlevel2.csm.v1.0.4.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the packet including this length field and the version")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.premium_break_point = ProtoField.new("Premium Break Point", "cboe.c1options.marketlevel2.csm.v1.0.4.premiumbreakpoint", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.premium_break_point_exponent = ProtoField.new("Premium Break Point Exponent", "cboe.c1options.marketlevel2.csm.v1.0.4.premiumbreakpointexponent", ftypes.INT8, nil, nil, nil, "The premium price where above and below fractions take effect.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.premium_break_point_mantissa = ProtoField.new("Premium Break Point Mantissa", "cboe.c1options.marketlevel2.csm.v1.0.4.premiumbreakpointmantissa", ftypes.INT32, nil, nil, nil, "The premium price where above and below fractions take effect.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.price_type = ProtoField.new("Price Type", "cboe.c1options.marketlevel2.csm.v1.0.4.pricetype", ftypes.UINT8, nil, nil, nil, "Specifies how to interpret the value in the StrikePrice field.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.put_or_call = ProtoField.new("Put Or Call", "cboe.c1options.marketlevel2.csm.v1.0.4.putorcall", ftypes.UINT8, nil, nil, nil, "This field is required for options.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.refresh_indicator = ProtoField.new("Refresh Indicator", "cboe.c1options.marketlevel2.csm.v1.0.4.refreshindicator", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.rpt_seq = ProtoField.new("Rpt Seq", "cboe.c1options.marketlevel2.csm.v1.0.4.rptseq", ftypes.UINT32, nil, nil, nil, "Per-product seq number.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_definition_leg = ProtoField.new("Security Definition Leg", "cboe.c1options.marketlevel2.csm.v1.0.4.securitydefinitionleg", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_exchange = ProtoField.new("Security Exchange", "cboe.c1options.marketlevel2.csm.v1.0.4.securityexchange", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_id = ProtoField.new("Security Id", "cboe.c1options.marketlevel2.csm.v1.0.4.securityid", ftypes.UINT32, nil, nil, nil, "Product key")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_trading_status = ProtoField.new("Security Trading Status", "cboe.c1options.marketlevel2.csm.v1.0.4.securitytradingstatus", ftypes.UINT8)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_type = ProtoField.new("Security Type", "cboe.c1options.marketlevel2.csm.v1.0.4.securitytype", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_type_length = ProtoField.new("Security Type Length", "cboe.c1options.marketlevel2.csm.v1.0.4.securitytypelength", ftypes.UINT8)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_type_text = ProtoField.new("Security Type Text", "cboe.c1options.marketlevel2.csm.v1.0.4.securitytypetext", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.sending_time_utc = ProtoField.new("Sending Time", "cboe.c1options.marketlevel2.csm.v1.0.4.sendingtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "The time that this packet was sent. It applies to all messages in this packet.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.sending_time = ProtoField.new("Sending Time", "cboe.c1options.marketlevel2.csm.v1.0.4.sendingtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "The time that this packet was sent. It applies to all messages in this packet.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.snapshot_full_refresh_md_entry = ProtoField.new("Snapshot Full Refresh Md Entry", "cboe.c1options.marketlevel2.csm.v1.0.4.snapshotfullrefreshmdentry", ftypes.STRING, nil, nil, nil, "MDEntry indicating price, side, level, and volume of the book.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.strike_price = ProtoField.new("Strike Price", "cboe.c1options.marketlevel2.csm.v1.0.4.strikeprice", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.strike_price_exponent = ProtoField.new("Strike Price Exponent", "cboe.c1options.marketlevel2.csm.v1.0.4.strikepriceexponent", ftypes.INT8, nil, nil, nil, "First byte represents the exponent and the last 4 bytes represent the mantissa")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.strike_price_mantissa = ProtoField.new("Strike Price Mantissa", "cboe.c1options.marketlevel2.csm.v1.0.4.strikepricemantissa", ftypes.INT32, nil, nil, nil, "First byte represents the exponent and the last 4 bytes represent the mantissa")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.symbol = ProtoField.new("Symbol", "cboe.c1options.marketlevel2.csm.v1.0.4.symbol", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.symbol_length = ProtoField.new("Symbol Length", "cboe.c1options.marketlevel2.csm.v1.0.4.symbollength", ftypes.UINT8, nil, nil, nil, "Symbol of the class")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.symbol_text = ProtoField.new("Symbol Text", "cboe.c1options.marketlevel2.csm.v1.0.4.symboltext", ftypes.STRING, nil, nil, nil, "Symbol of the class")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.target_location_id = ProtoField.new("Target Location Id", "cboe.c1options.marketlevel2.csm.v1.0.4.targetlocationid", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.target_location_id_length = ProtoField.new("Target Location Id Length", "cboe.c1options.marketlevel2.csm.v1.0.4.targetlocationidlength", ftypes.UINT8)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.target_location_id_text = ProtoField.new("Target Location Id Text", "cboe.c1options.marketlevel2.csm.v1.0.4.targetlocationidtext", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.template_id = ProtoField.new("Template Id", "cboe.c1options.marketlevel2.csm.v1.0.4.templateid", ftypes.UINT8, nil, nil, nil, "The Template ID is for decoding the message.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "cboe.c1options.marketlevel2.csm.v1.0.4.underlyingsymbol", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_symbol_length = ProtoField.new("Underlying Symbol Length", "cboe.c1options.marketlevel2.csm.v1.0.4.underlyingsymbollength", ftypes.UINT8, nil, nil, nil, "The underlying symbol")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_symbol_text = ProtoField.new("Underlying Symbol Text", "cboe.c1options.marketlevel2.csm.v1.0.4.underlyingsymboltext", ftypes.STRING, nil, nil, nil, "The underlying symbol")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_type = ProtoField.new("Underlying Type", "cboe.c1options.marketlevel2.csm.v1.0.4.underlyingtype", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_type_length = ProtoField.new("Underlying Type Length", "cboe.c1options.marketlevel2.csm.v1.0.4.underlyingtypelength", ftypes.UINT8)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_type_text = ProtoField.new("Underlying Type Text", "cboe.c1options.marketlevel2.csm.v1.0.4.underlyingtypetext", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.version = ProtoField.new("Version", "cboe.c1options.marketlevel2.csm.v1.0.4.version", ftypes.UINT8, nil, nil, nil, "The version associated with the contents and format of this header. Currently, this will be a constant value of 1.")

-- Cboe C1Options MarketLevel2 Csm 1.0.4 Framing
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message = ProtoField.new("Message", "cboe.c1options.marketlevel2.csm.v1.0.4.message", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message_header = ProtoField.new("Message Header", "cboe.c1options.marketlevel2.csm.v1.0.4.messageheader", ftypes.STRING)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.packet = ProtoField.new("Packet", "cboe.c1options.marketlevel2.csm.v1.0.4.packet", ftypes.STRING, nil, nil, nil, "Csm Udp Packet")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.packet_header = ProtoField.new("Packet Header", "cboe.c1options.marketlevel2.csm.v1.0.4.packetheader", ftypes.STRING)

-- Cboe C1Options MarketLevel2 1.0.4 Application Messages
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "cboe.c1options.marketlevel2.csm.v1.0.4.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "This message contains only a standard header. The heartbeat will repeat at a regular interval")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.incremental_refresh_message = ProtoField.new("Incremental Refresh Message", "cboe.c1options.marketlevel2.csm.v1.0.4.incrementalrefreshmessage", ftypes.STRING, nil, nil, nil, "IncRefresh messages contain the current SecurityTradingStatus for a product and one or more instructions that indicate how the book structure has incrementally changed since the last book update.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_definition_message = ProtoField.new("Security Definition Message", "cboe.c1options.marketlevel2.csm.v1.0.4.securitydefinitionmessage", ftypes.STRING, nil, nil, nil, "Security definitions describe an exchange’s products by name and trading parameters and associates those products with a product security ID.")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_status_message = ProtoField.new("Security Status Message", "cboe.c1options.marketlevel2.csm.v1.0.4.securitystatusmessage", ftypes.STRING, nil, nil, nil, "Security Status messages contain the SecurityTradingStatus for a product")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.snapshot_full_refresh_message = ProtoField.new("Snapshot Full Refresh Message", "cboe.c1options.marketlevel2.csm.v1.0.4.snapshotfullrefreshmessage", ftypes.STRING, nil, nil, nil, "Snapshot messages contain the current SecurityTradingStatus for a product and the complete state of the top N levels of the book")

-- Cboe C1Options MarketLevel2 Csm 1.0.4 Generated Fields
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.incremental_refresh_md_entry_index = ProtoField.new("Incremental Refresh Md Entry Index", "cboe.c1options.marketlevel2.csm.v1.0.4.incrementalrefreshmdentryindex", ftypes.UINT16)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_volume_entry_index = ProtoField.new("Md Volume Entry Index", "cboe.c1options.marketlevel2.csm.v1.0.4.mdvolumeentryindex", ftypes.UINT16)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message_index = ProtoField.new("Message Index", "cboe.c1options.marketlevel2.csm.v1.0.4.messageindex", ftypes.UINT16)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_definition_leg_index = ProtoField.new("Security Definition Leg Index", "cboe.c1options.marketlevel2.csm.v1.0.4.securitydefinitionlegindex", ftypes.UINT16)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.snapshot_full_refresh_md_entry_index = ProtoField.new("Snapshot Full Refresh Md Entry Index", "cboe.c1options.marketlevel2.csm.v1.0.4.snapshotfullrefreshmdentryindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_cboe_c1options_marketlevel2_csm_v1_0_4.experts.undecoded = ProtoExpert.new("cboe.c1options.marketlevel2.csm.v1.0.4.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_cboe_c1options_marketlevel2_csm_v1_0_4.experts.trailing_bytes = ProtoExpert.new("cboe.c1options.marketlevel2.csm.v1.0.4.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Cboe C1Options MarketLevel2 Csm 1.0.4 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_c1options_marketlevel2_csm_v1_0_4.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe C1Options MarketLevel2 Csm 1.0.4 Element Dissection Options
show.structs = true
show.repeating_groups = true
show.application_messages = true
show.headers = true
show.indexes = true

-- Register Cboe C1Options MarketLevel2 Csm 1.0.4 Show Options
omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_application_messages then
    show.application_messages = omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_headers then
    show.headers = omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_headers
  end
  if show.repeating_groups ~= omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_repeating_groups then
    show.repeating_groups = omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_structs then
    show.structs = omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_indexes then
    show.indexes = omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.show_indexes
  end
  if cboe_c1options_marketlevel2_csm_v1_0_4.timestamp_format ~= omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.timestamp_format then
    cboe_c1options_marketlevel2_csm_v1_0_4.timestamp_format = omi_cboe_c1options_marketlevel2_csm_v1_0_4.prefs.timestamp_format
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
-- Cboe C1Options MarketLevel2 Csm 1.0.4 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Class Key: Product Class key

cboe_c1options_marketlevel2_csm_v1_0_4.class_key = {}

-- Size: Class Key
cboe_c1options_marketlevel2_csm_v1_0_4.class_key.size = 4

-- Parse: Class Key
cboe_c1options_marketlevel2_csm_v1_0_4.class_key.parse = TvbRange.uint

-- Display: Class Key
cboe_c1options_marketlevel2_csm_v1_0_4.class_key.display = function(value)
  return "Class Key: "..value
end

-- Dissect: Class Key
cboe_c1options_marketlevel2_csm_v1_0_4.class_key.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.class_key.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.class_key.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.class_key.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.class_key, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Size: The number of contracts per unit of size

cboe_c1options_marketlevel2_csm_v1_0_4.contract_size = {}

-- Size: Contract Size
cboe_c1options_marketlevel2_csm_v1_0_4.contract_size.size = 4

-- Parse: Contract Size
cboe_c1options_marketlevel2_csm_v1_0_4.contract_size.parse = TvbRange.uint

-- Display: Contract Size
cboe_c1options_marketlevel2_csm_v1_0_4.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
cboe_c1options_marketlevel2_csm_v1_0_4.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.contract_size.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.contract_size.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency Code Length: Not used

cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_length = {}

-- Size: Currency Code Length
cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_length.size = 1

-- Parse: Currency Code Length
cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_length.parse = TvbRange.uint

-- Display: Currency Code Length
cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_length.display = function(value)
  return "Currency Code Length: "..value
end

-- Dissect: Currency Code Length
cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_length.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.currency_code_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency Code Text: Not used

cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_text = {}

-- Display: Currency Code Text
cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_text.display = function(value)
  return "Currency Code Text: "..value
end

-- Dissect runtime sized field: Currency Code Text
cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_text.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.currency_code_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Exercise Style

cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style = {}

-- Size: Exercise Style
cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.size = 1

-- Parse: Exercise Style
cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.parse = TvbRange.uint

-- Display: Exercise Style
cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.labels = {
  [0] = "Exercise Style: American (0)",
  [1] = "Exercise Style: European (1)",
}

cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.display = function(value)
  return cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.labels[value] or "Exercise Style: Unknown("..value..")"
end

-- Dissect: Exercise Style
cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.exercise_style, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- First Msg Seq Num: The sequence number on the first message in this packet

cboe_c1options_marketlevel2_csm_v1_0_4.first_msg_seq_num = {}

-- Size: First Msg Seq Num
cboe_c1options_marketlevel2_csm_v1_0_4.first_msg_seq_num.size = 4

-- Parse: First Msg Seq Num
cboe_c1options_marketlevel2_csm_v1_0_4.first_msg_seq_num.parse = TvbRange.uint

-- Display: First Msg Seq Num
cboe_c1options_marketlevel2_csm_v1_0_4.first_msg_seq_num.display = function(value)
  return "First Msg Seq Num: "..value
end

-- Dissect: First Msg Seq Num
cboe_c1options_marketlevel2_csm_v1_0_4.first_msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.first_msg_seq_num.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.first_msg_seq_num.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.first_msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.first_msg_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio Qty: Leg ratio

cboe_c1options_marketlevel2_csm_v1_0_4.leg_ratio_qty = {}

-- Size: Leg Ratio Qty
cboe_c1options_marketlevel2_csm_v1_0_4.leg_ratio_qty.size = 4

-- Parse: Leg Ratio Qty
cboe_c1options_marketlevel2_csm_v1_0_4.leg_ratio_qty.parse = TvbRange.uint

-- Display: Leg Ratio Qty
cboe_c1options_marketlevel2_csm_v1_0_4.leg_ratio_qty.display = function(value)
  return "Leg Ratio Qty: "..value
end

-- Dissect: Leg Ratio Qty
cboe_c1options_marketlevel2_csm_v1_0_4.leg_ratio_qty.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.leg_ratio_qty.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.leg_ratio_qty.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.leg_ratio_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.leg_ratio_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Security Id: SecurityID of the leg

cboe_c1options_marketlevel2_csm_v1_0_4.leg_security_id = {}

-- Size: Leg Security Id
cboe_c1options_marketlevel2_csm_v1_0_4.leg_security_id.size = 4

-- Parse: Leg Security Id
cboe_c1options_marketlevel2_csm_v1_0_4.leg_security_id.parse = TvbRange.uint

-- Display: Leg Security Id
cboe_c1options_marketlevel2_csm_v1_0_4.leg_security_id.display = function(value)
  return "Leg Security Id: "..value
end

-- Dissect: Leg Security Id
cboe_c1options_marketlevel2_csm_v1_0_4.leg_security_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.leg_security_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.leg_security_id.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.leg_security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.leg_security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Side

cboe_c1options_marketlevel2_csm_v1_0_4.leg_side = {}

-- Size: Leg Side
cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.size = 1

-- Parse: Leg Side
cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.parse = TvbRange.string

-- Display: Leg Side
cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.labels = {
  ["B"] = "Leg Side: Buy Bid (B)",
  ["S"] = "Leg Side: Sell Ask (S)",
}

cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.display = function(value)
  return cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.labels[value] or "Leg Side: Unknown("..value..")"
end

-- Dissect: Leg Side
cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.leg_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maturity Date: Expiration date. Format is “YYYYMMDD”

cboe_c1options_marketlevel2_csm_v1_0_4.maturity_date = {}

-- Size: Maturity Date
cboe_c1options_marketlevel2_csm_v1_0_4.maturity_date.size = 8

-- Parse: Maturity Date
cboe_c1options_marketlevel2_csm_v1_0_4.maturity_date.parse = TvbRange.uint64

-- Display: Maturity Date
cboe_c1options_marketlevel2_csm_v1_0_4.maturity_date.display = function(value)
  value = value:tonumber()
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Maturity Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Maturity Date
cboe_c1options_marketlevel2_csm_v1_0_4.maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.maturity_date.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.maturity_date.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.maturity_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.maturity_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Strike Price Exponent: The maximum allowable strike price.

cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_exponent = {}

-- Size: Max Strike Price Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_exponent.size = 1

-- Parse: Max Strike Price Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_exponent.parse = TvbRange.int

-- Display: Max Strike Price Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_exponent.display = function(value)
  return "Max Strike Price Exponent: "..value
end

-- Dissect: Max Strike Price Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_exponent.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_exponent.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_exponent.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.max_strike_price_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Max Strike Price Mantissa: The maximum allowable strike price.

cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_mantissa = {}

-- Size: Max Strike Price Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_mantissa.size = 4

-- Parse: Max Strike Price Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_mantissa.parse = TvbRange.int

-- Display: Max Strike Price Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_mantissa.display = function(value)
  return "Max Strike Price Mantissa: "..value
end

-- Dissect: Max Strike Price Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_mantissa.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_mantissa.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.max_strike_price_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px Exponent: Price at this level and side of book.

cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_exponent = {}

-- Size: Md Entry Px Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_exponent.size = 1

-- Parse: Md Entry Px Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_exponent.parse = TvbRange.int

-- Display: Md Entry Px Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_exponent.display = function(value)
  return "Md Entry Px Exponent: "..value
end

-- Dissect: Md Entry Px Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_exponent.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_exponent.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_exponent.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_entry_px_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Px Mantissa: Price at this level and side of book.

cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_mantissa = {}

-- Size: Md Entry Px Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_mantissa.size = 4

-- Parse: Md Entry Px Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_mantissa.parse = TvbRange.int

-- Display: Md Entry Px Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_mantissa.display = function(value)
  return "Md Entry Px Mantissa: "..value
end

-- Dissect: Md Entry Px Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_mantissa.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_mantissa.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_entry_px_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Size: Quantity for this type of volume.

cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_size = {}

-- Size: Md Entry Size
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_size.size = 4

-- Parse: Md Entry Size
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_size.parse = TvbRange.uint

-- Display: Md Entry Size
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_size.display = function(value)
  return "Md Entry Size: "..value
end

-- Dissect: Md Entry Size
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_size.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_size.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_size.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_entry_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Entry Type: Side of book for this entry.

cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type = {}

-- Size: Md Entry Type
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.size = 1

-- Parse: Md Entry Type
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.parse = TvbRange.string

-- Display: Md Entry Type
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.labels = {
  ["0"] = "Md Entry Type: Buy Bid (0)",
  ["1"] = "Md Entry Type: Sell Ask (1)",
}

cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.display = function(value)
  return cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.labels[value] or "Md Entry Type: Unknown("..value..")"
end

-- Dissect: Md Entry Type
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_entry_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Price Level: Level number of book for this MDEntry.

cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level = {}

-- Size: Md Price Level
cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.size = 1

-- Parse: Md Price Level
cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.parse = TvbRange.uint

-- Display: Md Price Level
cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.display = function(value)
  return "Md Price Level: "..value
end

-- Dissect: Md Price Level
cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_price_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Update Action: Indicates how book structure changed. See table: 24 – MD UpdateActions

cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action = {}

-- Size: Md Update Action
cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.size = 1

-- Parse: Md Update Action
cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.parse = TvbRange.uint

-- Display: Md Update Action
cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.labels = {
  [0] = "Md Update Action: Insert (0)",
  [1] = "Md Update Action: Change (1)",
  [2] = "Md Update Action: Delete (2)",
  [5] = "Md Update Action: Overlay (5)",
}

cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.display = function(value)
  return cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.labels[value] or "Md Update Action: Unknown("..value..")"
end

-- Dissect: Md Update Action
cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_update_action, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Md Volume Type

cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type = {}

-- Size: Md Volume Type
cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.size = 1

-- Parse: Md Volume Type
cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.parse = TvbRange.uint

-- Display: Md Volume Type
cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.labels = {
  [0] = "Md Volume Type: Total Limit (0)",
  [1] = "Md Volume Type: Customer Limit (1)",
  [2] = "Md Volume Type: Total Contingency All Or None (2)",
  [3] = "Md Volume Type: Customer Contingency All Or None (3)",
}

cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.display = function(value)
  return cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.labels[value] or "Md Volume Type: Unknown("..value..")"
end

-- Dissect: Md Volume Type
cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_volume_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: The number of messages in this packet

cboe_c1options_marketlevel2_csm_v1_0_4.message_count = {}

-- Size: Message Count
cboe_c1options_marketlevel2_csm_v1_0_4.message_count.size = 1

-- Parse: Message Count
cboe_c1options_marketlevel2_csm_v1_0_4.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_c1options_marketlevel2_csm_v1_0_4.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_c1options_marketlevel2_csm_v1_0_4.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.message_count.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.message_count.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of the message in bytes

cboe_c1options_marketlevel2_csm_v1_0_4.message_length = {}

-- Size: Message Length
cboe_c1options_marketlevel2_csm_v1_0_4.message_length.size = 2

-- Parse: Message Length
cboe_c1options_marketlevel2_csm_v1_0_4.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_c1options_marketlevel2_csm_v1_0_4.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_c1options_marketlevel2_csm_v1_0_4.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.message_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.message_length.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_c1options_marketlevel2_csm_v1_0_4.message_type = {}

-- Size: Message Type
cboe_c1options_marketlevel2_csm_v1_0_4.message_type.size = 1

-- Parse: Message Type
cboe_c1options_marketlevel2_csm_v1_0_4.message_type.parse = TvbRange.string

-- Display: Message Type
cboe_c1options_marketlevel2_csm_v1_0_4.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
cboe_c1options_marketlevel2_csm_v1_0_4.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.message_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.message_type.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Above Premium Fraction Exponent: The multiple that premium can be when above the break
-- point.

cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_exponent = {}

-- Size: Minimum Above Premium Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_exponent.size = 1

-- Parse: Minimum Above Premium Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_exponent.parse = TvbRange.int

-- Display: Minimum Above Premium Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_exponent.display = function(value)
  return "Minimum Above Premium Fraction Exponent: "..value
end

-- Dissect: Minimum Above Premium Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_exponent.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_exponent.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_exponent.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_above_premium_fraction_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Above Premium Fraction Mantissa: The multiple that premium can be when above the break
-- point.

cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_mantissa = {}

-- Size: Minimum Above Premium Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_mantissa.size = 4

-- Parse: Minimum Above Premium Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_mantissa.parse = TvbRange.int

-- Display: Minimum Above Premium Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_mantissa.display = function(value)
  return "Minimum Above Premium Fraction Mantissa: "..value
end

-- Dissect: Minimum Above Premium Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_mantissa.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_mantissa.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_above_premium_fraction_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Below Premium Fraction Exponent: The multiple that premium can be when below the break
-- point.

cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_exponent = {}

-- Size: Minimum Below Premium Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_exponent.size = 1

-- Parse: Minimum Below Premium Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_exponent.parse = TvbRange.int

-- Display: Minimum Below Premium Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_exponent.display = function(value)
  return "Minimum Below Premium Fraction Exponent: "..value
end

-- Dissect: Minimum Below Premium Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_exponent.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_exponent.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_exponent.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_below_premium_fraction_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Below Premium Fraction Mantissa: The multiple that premium can be when below the break
-- point.

cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_mantissa = {}

-- Size: Minimum Below Premium Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_mantissa.size = 4

-- Parse: Minimum Below Premium Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_mantissa.parse = TvbRange.int

-- Display: Minimum Below Premium Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_mantissa.display = function(value)
  return "Minimum Below Premium Fraction Mantissa: "..value
end

-- Dissect: Minimum Below Premium Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_mantissa.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_mantissa.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_below_premium_fraction_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Strike Price Fraction Exponent: The minimum interval between strike prices.

cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_exponent = {}

-- Size: Minimum Strike Price Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_exponent.size = 1

-- Parse: Minimum Strike Price Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_exponent.parse = TvbRange.int

-- Display: Minimum Strike Price Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_exponent.display = function(value)
  return "Minimum Strike Price Fraction Exponent: "..value
end

-- Dissect: Minimum Strike Price Fraction Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_exponent.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_exponent.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_exponent.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_strike_price_fraction_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Minimum Strike Price Fraction Mantissa: The minimum interval between strike prices.

cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_mantissa = {}

-- Size: Minimum Strike Price Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_mantissa.size = 4

-- Parse: Minimum Strike Price Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_mantissa.parse = TvbRange.int

-- Display: Minimum Strike Price Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_mantissa.display = function(value)
  return "Minimum Strike Price Fraction Mantissa: "..value
end

-- Dissect: Minimum Strike Price Fraction Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_mantissa.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_mantissa.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_strike_price_fraction_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Seq Num: Message Sequence Number

cboe_c1options_marketlevel2_csm_v1_0_4.msg_seq_num = {}

-- Size: Msg Seq Num
cboe_c1options_marketlevel2_csm_v1_0_4.msg_seq_num.size = 4

-- Parse: Msg Seq Num
cboe_c1options_marketlevel2_csm_v1_0_4.msg_seq_num.parse = TvbRange.uint

-- Display: Msg Seq Num
cboe_c1options_marketlevel2_csm_v1_0_4.msg_seq_num.display = function(value)
  return "Msg Seq Num: "..value
end

-- Dissect: Msg Seq Num
cboe_c1options_marketlevel2_csm_v1_0_4.msg_seq_num.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.msg_seq_num.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.msg_seq_num.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.msg_seq_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.msg_seq_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Entries: Number of MDEntries in this message. The length of the sequence will not be more than
-- 255

cboe_c1options_marketlevel2_csm_v1_0_4.no_entries = {}

-- Size: No Entries
cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.size = 1

-- Parse: No Entries
cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.parse = TvbRange.uint

-- Display: No Entries
cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.display = function(value)
  return "No Entries: "..value
end

-- Dissect: No Entries
cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.no_entries, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Legs: Num. of Legs in a strategy product.

cboe_c1options_marketlevel2_csm_v1_0_4.no_legs = {}

-- Size: No Legs
cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.size = 1

-- Parse: No Legs
cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.parse = TvbRange.uint

-- Display: No Legs
cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.display = function(value)
  return "No Legs: "..value
end

-- Dissect: No Legs
cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.no_legs, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of the packet including this length field and the version

cboe_c1options_marketlevel2_csm_v1_0_4.packet_length = {}

-- Size: Packet Length
cboe_c1options_marketlevel2_csm_v1_0_4.packet_length.size = 2

-- Parse: Packet Length
cboe_c1options_marketlevel2_csm_v1_0_4.packet_length.parse = TvbRange.uint

-- Display: Packet Length
cboe_c1options_marketlevel2_csm_v1_0_4.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
cboe_c1options_marketlevel2_csm_v1_0_4.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.packet_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.packet_length.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Premium Break Point Exponent: The premium price where above and below fractions take effect.

cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_exponent = {}

-- Size: Premium Break Point Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_exponent.size = 1

-- Parse: Premium Break Point Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_exponent.parse = TvbRange.int

-- Display: Premium Break Point Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_exponent.display = function(value)
  return "Premium Break Point Exponent: "..value
end

-- Dissect: Premium Break Point Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_exponent.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_exponent.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_exponent.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.premium_break_point_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Premium Break Point Mantissa: The premium price where above and below fractions take effect.

cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_mantissa = {}

-- Size: Premium Break Point Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_mantissa.size = 4

-- Parse: Premium Break Point Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_mantissa.parse = TvbRange.int

-- Display: Premium Break Point Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_mantissa.display = function(value)
  return "Premium Break Point Mantissa: "..value
end

-- Dissect: Premium Break Point Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_mantissa.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_mantissa.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.premium_break_point_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Type: Specifies how to interpret the value in the StrikePrice field.

cboe_c1options_marketlevel2_csm_v1_0_4.price_type = {}

-- Size: Price Type
cboe_c1options_marketlevel2_csm_v1_0_4.price_type.size = 1

-- Parse: Price Type
cboe_c1options_marketlevel2_csm_v1_0_4.price_type.parse = TvbRange.uint

-- Display: Price Type
cboe_c1options_marketlevel2_csm_v1_0_4.price_type.display = function(value)
  return "Price Type: "..value
end

-- Dissect: Price Type
cboe_c1options_marketlevel2_csm_v1_0_4.price_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.price_type.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.price_type.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.price_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.price_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Put Or Call: This field is required for options.

cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call = {}

-- Size: Put Or Call
cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.size = 1

-- Parse: Put Or Call
cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.parse = TvbRange.uint

-- Display: Put Or Call
cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.labels = {
  [0] = "Put Or Call: Put (0)",
  [1] = "Put Or Call: Call (1)",
}

cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.display = function(value)
  return cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.labels[value] or "Put Or Call: Unknown("..value..")"
end

-- Dissect: Put Or Call
cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.put_or_call, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Refresh Indicator

cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator = {}

-- Size: Refresh Indicator
cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.size = 1

-- Parse: Refresh Indicator
cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.parse = TvbRange.string

-- Display: Refresh Indicator
cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.labels = {
  ["Y"] = "Refresh Indicator: Mandatory Refresh (Y)",
  ["N"] = "Refresh Indicator: Process If Necessary (N)",
}

cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.display = function(value)
  return cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.labels[value] or "Refresh Indicator: Unknown("..value..")"
end

-- Dissect: Refresh Indicator
cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.refresh_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Rpt Seq: Per-product seq number.

cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq = {}

-- Size: Rpt Seq
cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.size = 4

-- Parse: Rpt Seq
cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.parse = TvbRange.uint

-- Display: Rpt Seq
cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.display = function(value)
  return "Rpt Seq: "..value
end

-- Dissect: Rpt Seq
cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.rpt_seq, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Exchange

cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange = {}

-- Size: Security Exchange
cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.size = 1

-- Parse: Security Exchange
cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.parse = TvbRange.string

-- Display: Security Exchange
cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.labels = {
  ["C"] = "Security Exchange: Cboe (C)",
  ["O"] = "Security Exchange: One Chicago Not Supported (O)",
  ["W"] = "Security Exchange: Cbsx Not Supported (W)",
  ["F"] = "Security Exchange: Cfecof Not Supported (F)",
  ["2"] = "Security Exchange: Cboe 2 Options Not Supported (2)",
}

cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.display = function(value)
  return cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.labels[value] or "Security Exchange: Unknown("..value..")"
end

-- Dissect: Security Exchange
cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_exchange, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Id: Product key

cboe_c1options_marketlevel2_csm_v1_0_4.security_id = {}

-- Size: Security Id
cboe_c1options_marketlevel2_csm_v1_0_4.security_id.size = 4

-- Parse: Security Id
cboe_c1options_marketlevel2_csm_v1_0_4.security_id.parse = TvbRange.uint

-- Display: Security Id
cboe_c1options_marketlevel2_csm_v1_0_4.security_id.display = function(value)
  return "Security Id: "..value
end

-- Dissect: Security Id
cboe_c1options_marketlevel2_csm_v1_0_4.security_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.security_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.security_id.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.security_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Trading Status

cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status = {}

-- Size: Security Trading Status
cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.size = 1

-- Parse: Security Trading Status
cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.parse = TvbRange.uint

-- Display: Security Trading Status
cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.labels = {
  [2] = "Security Trading Status: Halted (2)",
  [17] = "Security Trading Status: Open (17)",
  [18] = "Security Trading Status: Closed (18)",
  [21] = "Security Trading Status: Pre Open (21)",
  [22] = "Security Trading Status: Opening Rotation (22)",
  [23] = "Security Trading Status: Fast Market (23)",
  [24] = "Security Trading Status: Strategy Market In Opening Rotation (24)",
  [25] = "Security Trading Status: Strategy Market Quotes Non Firm (25)",
  [26] = "Security Trading Status: Suspended (26)",
}

cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.display = function(value)
  return cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.labels[value] or "Security Trading Status: Unknown("..value..")"
end

-- Dissect: Security Trading Status
cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type Length

cboe_c1options_marketlevel2_csm_v1_0_4.security_type_length = {}

-- Size: Security Type Length
cboe_c1options_marketlevel2_csm_v1_0_4.security_type_length.size = 1

-- Parse: Security Type Length
cboe_c1options_marketlevel2_csm_v1_0_4.security_type_length.parse = TvbRange.uint

-- Display: Security Type Length
cboe_c1options_marketlevel2_csm_v1_0_4.security_type_length.display = function(value)
  return "Security Type Length: "..value
end

-- Dissect: Security Type Length
cboe_c1options_marketlevel2_csm_v1_0_4.security_type_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.security_type_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.security_type_length.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.security_type_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_type_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Type Text

cboe_c1options_marketlevel2_csm_v1_0_4.security_type_text = {}

-- Display: Security Type Text
cboe_c1options_marketlevel2_csm_v1_0_4.security_type_text.display = function(value)
  return "Security Type Text: "..value
end

-- Dissect runtime sized field: Security Type Text
cboe_c1options_marketlevel2_csm_v1_0_4.security_type_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.security_type_text.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_type_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Sending Time: The time that this packet was sent. It applies to all messages in this packet.

cboe_c1options_marketlevel2_csm_v1_0_4.sending_time = {}

-- Size: Sending Time
cboe_c1options_marketlevel2_csm_v1_0_4.sending_time.size = 8

-- Parse: Sending Time
cboe_c1options_marketlevel2_csm_v1_0_4.sending_time.parse = TvbRange.uint64

-- Dissect: Sending Time
cboe_c1options_marketlevel2_csm_v1_0_4.sending_time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.sending_time.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.sending_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.sending_time
  if cboe_c1options_marketlevel2_csm_v1_0_4.timestamp_format == 3 then field = omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.sending_time_utc end

  local seconds = (value / UInt64(1000)):tonumber()
  local nanos = (value % UInt64(1000)):tonumber() * 1000000
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Exponent: First byte represents the exponent and the last 4 bytes represent the
-- mantissa

cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_exponent = {}

-- Size: Strike Price Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_exponent.size = 1

-- Parse: Strike Price Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_exponent.parse = TvbRange.int

-- Display: Strike Price Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_exponent.display = function(value)
  return "Strike Price Exponent: "..value
end

-- Dissect: Strike Price Exponent
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_exponent.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_exponent.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_exponent.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_exponent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.strike_price_exponent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price Mantissa: First byte represents the exponent and the last 4 bytes represent the
-- mantissa

cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_mantissa = {}

-- Size: Strike Price Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_mantissa.size = 4

-- Parse: Strike Price Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_mantissa.parse = TvbRange.int

-- Display: Strike Price Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_mantissa.display = function(value)
  return "Strike Price Mantissa: "..value
end

-- Dissect: Strike Price Mantissa
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_mantissa.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_mantissa.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_mantissa.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_mantissa.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.strike_price_mantissa, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Length: Symbol of the class

cboe_c1options_marketlevel2_csm_v1_0_4.symbol_length = {}

-- Size: Symbol Length
cboe_c1options_marketlevel2_csm_v1_0_4.symbol_length.size = 1

-- Parse: Symbol Length
cboe_c1options_marketlevel2_csm_v1_0_4.symbol_length.parse = TvbRange.uint

-- Display: Symbol Length
cboe_c1options_marketlevel2_csm_v1_0_4.symbol_length.display = function(value)
  return "Symbol Length: "..value
end

-- Dissect: Symbol Length
cboe_c1options_marketlevel2_csm_v1_0_4.symbol_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.symbol_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.symbol_length.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.symbol_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.symbol_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Text: Symbol of the class

cboe_c1options_marketlevel2_csm_v1_0_4.symbol_text = {}

-- Display: Symbol Text
cboe_c1options_marketlevel2_csm_v1_0_4.symbol_text.display = function(value)
  return "Symbol Text: "..value
end

-- Dissect runtime sized field: Symbol Text
cboe_c1options_marketlevel2_csm_v1_0_4.symbol_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.symbol_text.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.symbol_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Target Location Id Length

cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_length = {}

-- Size: Target Location Id Length
cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_length.size = 1

-- Parse: Target Location Id Length
cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_length.parse = TvbRange.uint

-- Display: Target Location Id Length
cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_length.display = function(value)
  return "Target Location Id Length: "..value
end

-- Dissect: Target Location Id Length
cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_length.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.target_location_id_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Target Location Id Text

cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_text = {}

-- Display: Target Location Id Text
cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_text.display = function(value)
  return "Target Location Id Text: "..value
end

-- Dissect runtime sized field: Target Location Id Text
cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_text.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.target_location_id_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Template Id: The Template ID is for decoding the message.

cboe_c1options_marketlevel2_csm_v1_0_4.template_id = {}

-- Size: Template Id
cboe_c1options_marketlevel2_csm_v1_0_4.template_id.size = 1

-- Parse: Template Id
cboe_c1options_marketlevel2_csm_v1_0_4.template_id.parse = TvbRange.uint

-- Display: Template Id
cboe_c1options_marketlevel2_csm_v1_0_4.template_id.labels = {
  [13] = "Template Id: Security Definition Message (13)",
  [17] = "Template Id: Snapshot Full Refresh Message (17)",
  [18] = "Template Id: Incremental Refresh Message (18)",
  [19] = "Template Id: Security Status Message (19)",
  [16] = "Template Id: Heartbeat Message (16)",
}

cboe_c1options_marketlevel2_csm_v1_0_4.template_id.display = function(value)
  return cboe_c1options_marketlevel2_csm_v1_0_4.template_id.labels[value] or "Template Id: Unknown("..value..")"
end

-- Dissect: Template Id
cboe_c1options_marketlevel2_csm_v1_0_4.template_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.template_id.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.template_id.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.template_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.template_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol Length: The underlying symbol

cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_length = {}

-- Size: Underlying Symbol Length
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_length.size = 1

-- Parse: Underlying Symbol Length
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_length.parse = TvbRange.uint

-- Display: Underlying Symbol Length
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_length.display = function(value)
  return "Underlying Symbol Length: "..value
end

-- Dissect: Underlying Symbol Length
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_length.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_symbol_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol Text: The underlying symbol

cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_text = {}

-- Display: Underlying Symbol Text
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_text.display = function(value)
  return "Underlying Symbol Text: "..value
end

-- Dissect runtime sized field: Underlying Symbol Text
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_text.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_symbol_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Underlying Type Length

cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_length = {}

-- Size: Underlying Type Length
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_length.size = 1

-- Parse: Underlying Type Length
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_length.parse = TvbRange.uint

-- Display: Underlying Type Length
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_length.display = function(value)
  return "Underlying Type Length: "..value
end

-- Dissect: Underlying Type Length
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_length.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_length.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_type_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Type Text

cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_text = {}

-- Display: Underlying Type Text
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_text.display = function(value)
  return "Underlying Type Text: "..value
end

-- Dissect runtime sized field: Underlying Type Text
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_text.display(value, packet, parent, size)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_type_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Version: The version associated with the contents and format of this header. Currently, this will
-- be a constant value of 1.

cboe_c1options_marketlevel2_csm_v1_0_4.version = {}

-- Size: Version
cboe_c1options_marketlevel2_csm_v1_0_4.version.size = 1

-- Parse: Version
cboe_c1options_marketlevel2_csm_v1_0_4.version.parse = TvbRange.uint

-- Display: Version
cboe_c1options_marketlevel2_csm_v1_0_4.version.display = function(value)
  return "Version: "..value
end

-- Dissect: Version
cboe_c1options_marketlevel2_csm_v1_0_4.version.dissect = function(buffer, offset, packet, parent)
  local length = cboe_c1options_marketlevel2_csm_v1_0_4.version.size
  local range = buffer(offset, length)
  local value = cboe_c1options_marketlevel2_csm_v1_0_4.version.parse(range)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.version, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Cboe C1Options MarketLevel2 Csm 1.0.4
-----------------------------------------------------------------------

-- ***********************************************************************
-- Heartbeat Message: This message contains only a standard header. The heartbeat will repeat at a
-- regular interval

cboe_c1options_marketlevel2_csm_v1_0_4.heartbeat_message = {}

-- Display: Heartbeat Message
cboe_c1options_marketlevel2_csm_v1_0_4.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
cboe_c1options_marketlevel2_csm_v1_0_4.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = cboe_c1options_marketlevel2_csm_v1_0_4.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Security Status Message: Security Status messages contain the SecurityTradingStatus for a product

cboe_c1options_marketlevel2_csm_v1_0_4.security_status_message = {}

-- Size: Security Status Message
cboe_c1options_marketlevel2_csm_v1_0_4.security_status_message.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.class_key.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.security_id.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.size

-- Display: Security Status Message
cboe_c1options_marketlevel2_csm_v1_0_4.security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Message
cboe_c1options_marketlevel2_csm_v1_0_4.security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Class Key: uInt32
  index, class_key = cboe_c1options_marketlevel2_csm_v1_0_4.class_key.dissect(buffer, index, packet, parent)

  -- Security Id: uInt32
  index, security_id = cboe_c1options_marketlevel2_csm_v1_0_4.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.dissect(buffer, index, packet, parent)

  -- Security Trading Status: uInt32
  index, security_trading_status = cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Message
cboe_c1options_marketlevel2_csm_v1_0_4.security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_status_message, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.security_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Md Volume Entry: Volume Entry for this price level.

cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_entry = {}

-- Size: Md Volume Entry
cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_entry.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_size.size

-- Display: Md Volume Entry
cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Volume Entry
cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_entry.fields = function(buffer, offset, packet, parent, md_volume_entry_index)
  local index = offset

  -- Implicit Md Volume Entry Index
  if md_volume_entry_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_volume_entry_index, md_volume_entry_index)
    tree.set_generated(iteration)
  end

  -- Md Volume Type: uInt32
  index, md_volume_type = cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_type.dissect(buffer, index, packet, parent)

  -- Md Entry Size: uInt32
  index, md_entry_size = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Volume Entry
cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_entry.dissect = function(buffer, offset, packet, parent, md_volume_entry_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_volume_entry, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_entry.fields(buffer, offset, packet, parent, md_volume_entry_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_entry.fields(buffer, offset, packet, parent, md_volume_entry_index)
  end
end

-- ***********************************************************************
-- Md Entry Px

cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px = {}

-- Size: Md Entry Px
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_exponent.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_mantissa.size

-- Display: Md Entry Px
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Md Entry Px
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Md Entry Px Exponent: 1 Byte Signed Fixed Width Integer
  index, md_entry_px_exponent = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_exponent.dissect(buffer, index, packet, parent)

  -- Md Entry Px Mantissa: 4 Byte Signed Fixed Width Integer
  index, md_entry_px_mantissa = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px_mantissa.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Md Entry Px
cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.md_entry_px, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Incremental Refresh Md Entry

cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_md_entry = {}

-- Calculate size of: Incremental Refresh Md Entry
cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_md_entry.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.size

  -- Calculate field size from count
  local md_volume_entry_count = buffer(offset + index - 1, 1):uint()
  index = index + md_volume_entry_count * 5

  return index
end

-- Display: Incremental Refresh Md Entry
cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_md_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Md Entry
cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_md_entry.fields = function(buffer, offset, packet, parent, incremental_refresh_md_entry_index)
  local index = offset

  -- Implicit Incremental Refresh Md Entry Index
  if incremental_refresh_md_entry_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.incremental_refresh_md_entry_index, incremental_refresh_md_entry_index)
    tree.set_generated(iteration)
  end

  -- Md Update Action: uInt32
  index, md_update_action = cboe_c1options_marketlevel2_csm_v1_0_4.md_update_action.dissect(buffer, index, packet, parent)

  -- Md Entry Type: single byte string
  index, md_entry_type = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.dissect(buffer, index, packet, parent)

  -- Md Price Level: uInt32
  index, md_price_level = cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.dissect(buffer, index, packet, parent)

  -- Md Entry Px: Struct of 2 fields
  index, md_entry_px = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.dissect(buffer, index, packet, parent)

  -- No Legs: length
  index, no_legs = cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Md Volume Entry
  for md_volume_entry_index = 1, no_legs do
    index, md_volume_entry = cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_entry.dissect(buffer, index, packet, parent, md_volume_entry_index)
  end

  return index
end

-- Dissect: Incremental Refresh Md Entry
cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_md_entry.dissect = function(buffer, offset, packet, parent, incremental_refresh_md_entry_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.incremental_refresh_md_entry, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_md_entry.fields(buffer, offset, packet, parent, incremental_refresh_md_entry_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_md_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_md_entry.fields(buffer, offset, packet, parent, incremental_refresh_md_entry_index)
  end
end

-- ***********************************************************************
-- Incremental Refresh Message: IncRefresh messages contain the current SecurityTradingStatus for a
-- product and one or more instructions that indicate how the book structure has incrementally
-- changed since the last book update.

cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_message = {}

-- Calculate size of: Incremental Refresh Message
cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.class_key.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.security_id.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.price_type.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.size

  -- Calculate field size from count
  local incremental_refresh_md_entry_count = buffer(offset + index - 1, 1):uint()
  for i = 1, incremental_refresh_md_entry_count do
    index = index + cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_md_entry.size(buffer, offset + index)
  end
  return index
end

-- Display: Incremental Refresh Message
cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Incremental Refresh Message
cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Class Key: uInt32
  index, class_key = cboe_c1options_marketlevel2_csm_v1_0_4.class_key.dissect(buffer, index, packet, parent)

  -- Security Id: uInt32
  index, security_id = cboe_c1options_marketlevel2_csm_v1_0_4.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.dissect(buffer, index, packet, parent)

  -- Security Trading Status: uInt32
  index, security_trading_status = cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.dissect(buffer, index, packet, parent)

  -- Price Type: uInt32
  index, price_type = cboe_c1options_marketlevel2_csm_v1_0_4.price_type.dissect(buffer, index, packet, parent)

  -- No Entries: length
  index, no_entries = cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Incremental Refresh Md Entry
  for incremental_refresh_md_entry_index = 1, no_entries do
    index, incremental_refresh_md_entry = cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_md_entry.dissect(buffer, index, packet, parent, incremental_refresh_md_entry_index)
  end

  return index
end

-- Dissect: Incremental Refresh Message
cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.incremental_refresh_message, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Md Entry: MDEntry indicating price, side, level, and volume of the book.

cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_md_entry = {}

-- Calculate size of: Snapshot Full Refresh Md Entry
cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_md_entry.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.size

  -- Calculate field size from count
  local md_volume_entry_count = buffer(offset + index - 1, 1):uint()
  index = index + md_volume_entry_count * 5

  return index
end

-- Display: Snapshot Full Refresh Md Entry
cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_md_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Md Entry
cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_md_entry.fields = function(buffer, offset, packet, parent, snapshot_full_refresh_md_entry_index)
  local index = offset

  -- Implicit Snapshot Full Refresh Md Entry Index
  if snapshot_full_refresh_md_entry_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.snapshot_full_refresh_md_entry_index, snapshot_full_refresh_md_entry_index)
    tree.set_generated(iteration)
  end

  -- Md Entry Type: single byte string
  index, md_entry_type = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_type.dissect(buffer, index, packet, parent)

  -- Md Price Level: uInt32
  index, md_price_level = cboe_c1options_marketlevel2_csm_v1_0_4.md_price_level.dissect(buffer, index, packet, parent)

  -- Md Entry Px: Struct of 2 fields
  index, md_entry_px = cboe_c1options_marketlevel2_csm_v1_0_4.md_entry_px.dissect(buffer, index, packet, parent)

  -- No Legs: length
  index, no_legs = cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Md Volume Entry
  for md_volume_entry_index = 1, no_legs do
    index, md_volume_entry = cboe_c1options_marketlevel2_csm_v1_0_4.md_volume_entry.dissect(buffer, index, packet, parent, md_volume_entry_index)
  end

  return index
end

-- Dissect: Snapshot Full Refresh Md Entry
cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_md_entry.dissect = function(buffer, offset, packet, parent, snapshot_full_refresh_md_entry_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.snapshot_full_refresh_md_entry, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_md_entry.fields(buffer, offset, packet, parent, snapshot_full_refresh_md_entry_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_md_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_md_entry.fields(buffer, offset, packet, parent, snapshot_full_refresh_md_entry_index)
  end
end

-- ***********************************************************************
-- Snapshot Full Refresh Message: Snapshot messages contain the current SecurityTradingStatus for a
-- product and the complete state of the top N levels of the book

cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_message = {}

-- Calculate size of: Snapshot Full Refresh Message
cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.class_key.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.security_id.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.price_type.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.size

  -- Calculate field size from count
  local snapshot_full_refresh_md_entry_count = buffer(offset + index - 1, 1):uint()
  for i = 1, snapshot_full_refresh_md_entry_count do
    index = index + cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_md_entry.size(buffer, offset + index)
  end
  return index
end

-- Display: Snapshot Full Refresh Message
cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Snapshot Full Refresh Message
cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Class Key: uInt32
  index, class_key = cboe_c1options_marketlevel2_csm_v1_0_4.class_key.dissect(buffer, index, packet, parent)

  -- Security Id: uInt32
  index, security_id = cboe_c1options_marketlevel2_csm_v1_0_4.security_id.dissect(buffer, index, packet, parent)

  -- Rpt Seq: uInt32
  index, rpt_seq = cboe_c1options_marketlevel2_csm_v1_0_4.rpt_seq.dissect(buffer, index, packet, parent)

  -- Security Trading Status: uInt32
  index, security_trading_status = cboe_c1options_marketlevel2_csm_v1_0_4.security_trading_status.dissect(buffer, index, packet, parent)

  -- Price Type: uInt32
  index, price_type = cboe_c1options_marketlevel2_csm_v1_0_4.price_type.dissect(buffer, index, packet, parent)

  -- Refresh Indicator: single byte string
  index, refresh_indicator = cboe_c1options_marketlevel2_csm_v1_0_4.refresh_indicator.dissect(buffer, index, packet, parent)

  -- No Entries: length
  index, no_entries = cboe_c1options_marketlevel2_csm_v1_0_4.no_entries.dissect(buffer, index, packet, parent)

  -- Repeating: Snapshot Full Refresh Md Entry
  for snapshot_full_refresh_md_entry_index = 1, no_entries do
    index, snapshot_full_refresh_md_entry = cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_md_entry.dissect(buffer, index, packet, parent, snapshot_full_refresh_md_entry_index)
  end

  return index
end

-- Dissect: Snapshot Full Refresh Message
cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.snapshot_full_refresh_message, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Leg

cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_leg = {}

-- Size: Security Definition Leg
cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_leg.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.leg_ratio_qty.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.leg_security_id.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.size

-- Display: Security Definition Leg
cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Leg
cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_leg.fields = function(buffer, offset, packet, parent, security_definition_leg_index)
  local index = offset

  -- Implicit Security Definition Leg Index
  if security_definition_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_definition_leg_index, security_definition_leg_index)
    tree.set_generated(iteration)
  end

  -- Leg Ratio Qty: uInt32
  index, leg_ratio_qty = cboe_c1options_marketlevel2_csm_v1_0_4.leg_ratio_qty.dissect(buffer, index, packet, parent)

  -- Leg Security Id: uInt32
  index, leg_security_id = cboe_c1options_marketlevel2_csm_v1_0_4.leg_security_id.dissect(buffer, index, packet, parent)

  -- Leg Side: string
  index, leg_side = cboe_c1options_marketlevel2_csm_v1_0_4.leg_side.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Definition Leg
cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_leg.dissect = function(buffer, offset, packet, parent, security_definition_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_definition_leg, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_leg.fields(buffer, offset, packet, parent, security_definition_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_leg.fields(buffer, offset, packet, parent, security_definition_leg_index)
  end
end

-- ***********************************************************************
-- Underlying Type

cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type = {}

-- Calculate size of: Underlying Type
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_length.size

  -- Parse runtime size of: Underlying Type Text
  index = index + buffer(offset + index - 1, 1):uint()

  return index
end

-- Display: Underlying Type
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Type
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Underlying Type Length: 1 Byte Unsigned Fixed Width Integer
  index, underlying_type_length = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Underlying Type Text
  index, underlying_type_text = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type_text.dissect(buffer, index, packet, parent, underlying_type_length)

  return index
end

-- Dissect: Underlying Type
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_type, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Underlying Symbol

cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol = {}

-- Calculate size of: Underlying Symbol
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_length.size

  -- Parse runtime size of: Underlying Symbol Text
  index = index + buffer(offset + index - 1, 1):uint()

  return index
end

-- Display: Underlying Symbol
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Underlying Symbol
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Underlying Symbol Length: 1 Byte Unsigned Fixed Width Integer
  index, underlying_symbol_length = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Underlying Symbol Text
  index, underlying_symbol_text = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol_text.dissect(buffer, index, packet, parent, underlying_symbol_length)

  return index
end

-- Dissect: Underlying Symbol
cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.underlying_symbol, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Currency Code

cboe_c1options_marketlevel2_csm_v1_0_4.currency_code = {}

-- Calculate size of: Currency Code
cboe_c1options_marketlevel2_csm_v1_0_4.currency_code.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_length.size

  -- Parse runtime size of: Currency Code Text
  index = index + buffer(offset + index - 1, 1):uint()

  return index
end

-- Display: Currency Code
cboe_c1options_marketlevel2_csm_v1_0_4.currency_code.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Currency Code
cboe_c1options_marketlevel2_csm_v1_0_4.currency_code.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Currency Code Length: 1 Byte Unsigned Fixed Width Integer
  index, currency_code_length = cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Currency Code Text
  index, currency_code_text = cboe_c1options_marketlevel2_csm_v1_0_4.currency_code_text.dissect(buffer, index, packet, parent, currency_code_length)

  return index
end

-- Dissect: Currency Code
cboe_c1options_marketlevel2_csm_v1_0_4.currency_code.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.currency_code, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.currency_code.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.currency_code.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.currency_code.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Minimum Below Premium Fraction

cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction = {}

-- Size: Minimum Below Premium Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_exponent.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_mantissa.size

-- Display: Minimum Below Premium Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Minimum Below Premium Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Minimum Below Premium Fraction Exponent: 1 Byte Signed Fixed Width Integer
  index, minimum_below_premium_fraction_exponent = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_exponent.dissect(buffer, index, packet, parent)

  -- Minimum Below Premium Fraction Mantissa: 4 Byte Signed Fixed Width Integer
  index, minimum_below_premium_fraction_mantissa = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction_mantissa.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Minimum Below Premium Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_below_premium_fraction, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Minimum Above Premium Fraction

cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction = {}

-- Size: Minimum Above Premium Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_exponent.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_mantissa.size

-- Display: Minimum Above Premium Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Minimum Above Premium Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Minimum Above Premium Fraction Exponent: 1 Byte Signed Fixed Width Integer
  index, minimum_above_premium_fraction_exponent = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_exponent.dissect(buffer, index, packet, parent)

  -- Minimum Above Premium Fraction Mantissa: 4 Byte Signed Fixed Width Integer
  index, minimum_above_premium_fraction_mantissa = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction_mantissa.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Minimum Above Premium Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_above_premium_fraction, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Premium Break Point

cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point = {}

-- Size: Premium Break Point
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_exponent.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_mantissa.size

-- Display: Premium Break Point
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Premium Break Point
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Premium Break Point Exponent: 1 Byte Signed Fixed Width Integer
  index, premium_break_point_exponent = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_exponent.dissect(buffer, index, packet, parent)

  -- Premium Break Point Mantissa: 4 Byte Signed Fixed Width Integer
  index, premium_break_point_mantissa = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point_mantissa.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Premium Break Point
cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.premium_break_point, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Max Strike Price

cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price = {}

-- Size: Max Strike Price
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_exponent.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_mantissa.size

-- Display: Max Strike Price
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Max Strike Price
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Max Strike Price Exponent: 1 Byte Signed Fixed Width Integer
  index, max_strike_price_exponent = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_exponent.dissect(buffer, index, packet, parent)

  -- Max Strike Price Mantissa: 4 Byte Signed Fixed Width Integer
  index, max_strike_price_mantissa = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price_mantissa.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Max Strike Price
cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.max_strike_price, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Minimum Strike Price Fraction

cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction = {}

-- Size: Minimum Strike Price Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_exponent.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_mantissa.size

-- Display: Minimum Strike Price Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Minimum Strike Price Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Minimum Strike Price Fraction Exponent: 1 Byte Signed Fixed Width Integer
  index, minimum_strike_price_fraction_exponent = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_exponent.dissect(buffer, index, packet, parent)

  -- Minimum Strike Price Fraction Mantissa: 4 Byte Signed Fixed Width Integer
  index, minimum_strike_price_fraction_mantissa = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction_mantissa.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Minimum Strike Price Fraction
cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.minimum_strike_price_fraction, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Strike Price

cboe_c1options_marketlevel2_csm_v1_0_4.strike_price = {}

-- Size: Strike Price
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_exponent.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_mantissa.size

-- Display: Strike Price
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Strike Price
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Strike Price Exponent: 1 Byte Signed Fixed Width Integer
  index, strike_price_exponent = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_exponent.dissect(buffer, index, packet, parent)

  -- Strike Price Mantissa: 4 Byte Signed Fixed Width Integer
  index, strike_price_mantissa = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price_mantissa.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Strike Price
cboe_c1options_marketlevel2_csm_v1_0_4.strike_price.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.strike_price, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.strike_price.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Target Location Id

cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id = {}

-- Calculate size of: Target Location Id
cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_length.size

  -- Parse runtime size of: Target Location Id Text
  index = index + buffer(offset + index - 1, 1):uint()

  return index
end

-- Display: Target Location Id
cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Target Location Id
cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Target Location Id Length: 1 Byte Unsigned Fixed Width Integer
  index, target_location_id_length = cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Target Location Id Text
  index, target_location_id_text = cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id_text.dissect(buffer, index, packet, parent, target_location_id_length)

  return index
end

-- Dissect: Target Location Id
cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.target_location_id, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Symbol

cboe_c1options_marketlevel2_csm_v1_0_4.symbol = {}

-- Calculate size of: Symbol
cboe_c1options_marketlevel2_csm_v1_0_4.symbol.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.symbol_length.size

  -- Parse runtime size of: Symbol Text
  index = index + buffer(offset + index - 1, 1):uint()

  return index
end

-- Display: Symbol
cboe_c1options_marketlevel2_csm_v1_0_4.symbol.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol
cboe_c1options_marketlevel2_csm_v1_0_4.symbol.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol Length: 1 Byte Unsigned Fixed Width Integer
  index, symbol_length = cboe_c1options_marketlevel2_csm_v1_0_4.symbol_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Symbol Text
  index, symbol_text = cboe_c1options_marketlevel2_csm_v1_0_4.symbol_text.dissect(buffer, index, packet, parent, symbol_length)

  return index
end

-- Dissect: Symbol
cboe_c1options_marketlevel2_csm_v1_0_4.symbol.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.symbol, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.symbol.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.symbol.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.symbol.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Type

cboe_c1options_marketlevel2_csm_v1_0_4.security_type = {}

-- Calculate size of: Security Type
cboe_c1options_marketlevel2_csm_v1_0_4.security_type.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.security_type_length.size

  -- Parse runtime size of: Security Type Text
  index = index + buffer(offset + index - 1, 1):uint()

  return index
end

-- Display: Security Type
cboe_c1options_marketlevel2_csm_v1_0_4.security_type.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Type
cboe_c1options_marketlevel2_csm_v1_0_4.security_type.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Type Length: 1 Byte Unsigned Fixed Width Integer
  index, security_type_length = cboe_c1options_marketlevel2_csm_v1_0_4.security_type_length.dissect(buffer, index, packet, parent)

  -- Runtime Size Of: Security Type Text
  index, security_type_text = cboe_c1options_marketlevel2_csm_v1_0_4.security_type_text.dissect(buffer, index, packet, parent, security_type_length)

  return index
end

-- Dissect: Security Type
cboe_c1options_marketlevel2_csm_v1_0_4.security_type.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_type, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.security_type.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.security_type.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.security_type.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Definition Message: Security definitions describe an exchange’s products by name and
-- trading parameters and associates those products with a product security ID.

cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_message = {}

-- Calculate size of: Security Definition Message
cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.security_type.size(buffer, offset + index)

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.symbol.size(buffer, offset + index)

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id.size(buffer, offset + index)

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.class_key.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.security_id.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.maturity_date.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.price_type.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.strike_price.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.currency_code.size(buffer, offset + index)

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol.size(buffer, offset + index)

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type.size(buffer, offset + index)

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.contract_size.size

  index = index + cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.size

  -- Calculate field size from count
  local security_definition_leg_count = buffer(offset + index - 1, 1):uint()
  index = index + security_definition_leg_count * 9

  return index
end

-- Display: Security Definition Message
cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Definition Message
cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Type: Struct of 2 fields
  index, security_type = cboe_c1options_marketlevel2_csm_v1_0_4.security_type.dissect(buffer, index, packet, parent)

  -- Security Exchange: single byte string
  index, security_exchange = cboe_c1options_marketlevel2_csm_v1_0_4.security_exchange.dissect(buffer, index, packet, parent)

  -- Symbol: Struct of 2 fields
  index, symbol = cboe_c1options_marketlevel2_csm_v1_0_4.symbol.dissect(buffer, index, packet, parent)

  -- Target Location Id: Struct of 2 fields
  index, target_location_id = cboe_c1options_marketlevel2_csm_v1_0_4.target_location_id.dissect(buffer, index, packet, parent)

  -- Class Key: uInt32
  index, class_key = cboe_c1options_marketlevel2_csm_v1_0_4.class_key.dissect(buffer, index, packet, parent)

  -- Security Id: uInt32
  index, security_id = cboe_c1options_marketlevel2_csm_v1_0_4.security_id.dissect(buffer, index, packet, parent)

  -- Maturity Date: uInt64
  index, maturity_date = cboe_c1options_marketlevel2_csm_v1_0_4.maturity_date.dissect(buffer, index, packet, parent)

  -- Price Type: uInt32
  index, price_type = cboe_c1options_marketlevel2_csm_v1_0_4.price_type.dissect(buffer, index, packet, parent)

  -- Strike Price: Struct of 2 fields
  index, strike_price = cboe_c1options_marketlevel2_csm_v1_0_4.strike_price.dissect(buffer, index, packet, parent)

  -- Put Or Call: uInt32
  index, put_or_call = cboe_c1options_marketlevel2_csm_v1_0_4.put_or_call.dissect(buffer, index, packet, parent)

  -- Minimum Strike Price Fraction: Struct of 2 fields
  index, minimum_strike_price_fraction = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_strike_price_fraction.dissect(buffer, index, packet, parent)

  -- Max Strike Price: Struct of 2 fields
  index, max_strike_price = cboe_c1options_marketlevel2_csm_v1_0_4.max_strike_price.dissect(buffer, index, packet, parent)

  -- Premium Break Point: Struct of 2 fields
  index, premium_break_point = cboe_c1options_marketlevel2_csm_v1_0_4.premium_break_point.dissect(buffer, index, packet, parent)

  -- Minimum Above Premium Fraction: Struct of 2 fields
  index, minimum_above_premium_fraction = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_above_premium_fraction.dissect(buffer, index, packet, parent)

  -- Minimum Below Premium Fraction: Struct of 2 fields
  index, minimum_below_premium_fraction = cboe_c1options_marketlevel2_csm_v1_0_4.minimum_below_premium_fraction.dissect(buffer, index, packet, parent)

  -- Exercise Style: uInt32
  index, exercise_style = cboe_c1options_marketlevel2_csm_v1_0_4.exercise_style.dissect(buffer, index, packet, parent)

  -- Currency Code: Struct of 2 fields
  index, currency_code = cboe_c1options_marketlevel2_csm_v1_0_4.currency_code.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Struct of 2 fields
  index, underlying_symbol = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Underlying Type: Struct of 2 fields
  index, underlying_type = cboe_c1options_marketlevel2_csm_v1_0_4.underlying_type.dissect(buffer, index, packet, parent)

  -- Contract Size: uInt32
  index, contract_size = cboe_c1options_marketlevel2_csm_v1_0_4.contract_size.dissect(buffer, index, packet, parent)

  -- No Legs: length
  index, no_legs = cboe_c1options_marketlevel2_csm_v1_0_4.no_legs.dissect(buffer, index, packet, parent)

  -- Repeating: Security Definition Leg
  for security_definition_leg_index = 1, no_legs do
    index, security_definition_leg = cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_leg.dissect(buffer, index, packet, parent, security_definition_leg_index)
  end

  return index
end

-- Dissect: Security Definition Message
cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.security_definition_message, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_c1options_marketlevel2_csm_v1_0_4.payload = {}

-- Dispatch: Payload
cboe_c1options_marketlevel2_csm_v1_0_4.payload.dispatch = {
  [13] = cboe_c1options_marketlevel2_csm_v1_0_4.security_definition_message.dissect,
  [17] = cboe_c1options_marketlevel2_csm_v1_0_4.snapshot_full_refresh_message.dissect,
  [18] = cboe_c1options_marketlevel2_csm_v1_0_4.incremental_refresh_message.dissect,
  [19] = cboe_c1options_marketlevel2_csm_v1_0_4.security_status_message.dissect,
  [16] = cboe_c1options_marketlevel2_csm_v1_0_4.heartbeat_message.dissect,
}

-- Dissect: Payload
cboe_c1options_marketlevel2_csm_v1_0_4.payload.dissect = function(buffer, offset, packet, parent, template_id)
  local dissect = cboe_c1options_marketlevel2_csm_v1_0_4.payload.dispatch[template_id]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_c1options_marketlevel2_csm_v1_0_4.message_header = {}

-- Size: Message Header
cboe_c1options_marketlevel2_csm_v1_0_4.message_header.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.message_length.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.template_id.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.message_type.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.msg_seq_num.size

-- Display: Message Header
cboe_c1options_marketlevel2_csm_v1_0_4.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_c1options_marketlevel2_csm_v1_0_4.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_c1options_marketlevel2_csm_v1_0_4.message_length.dissect(buffer, index, packet, parent)

  -- Template Id: 1 Byte Unsigned Fixed Width Integer Enum with 5 values
  index, template_id = cboe_c1options_marketlevel2_csm_v1_0_4.template_id.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String
  index, message_type = cboe_c1options_marketlevel2_csm_v1_0_4.message_type.dissect(buffer, index, packet, parent)

  -- Msg Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, msg_seq_num = cboe_c1options_marketlevel2_csm_v1_0_4.msg_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_c1options_marketlevel2_csm_v1_0_4.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message_header, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_c1options_marketlevel2_csm_v1_0_4.message = {}

-- Display: Message
cboe_c1options_marketlevel2_csm_v1_0_4.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_c1options_marketlevel2_csm_v1_0_4.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Message Header: Struct of 4 fields
  index, message_header = cboe_c1options_marketlevel2_csm_v1_0_4.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Template Id
  local template_id = buffer(index - 6, 1):uint()

  -- Payload: Runtime Type with 5 branches
  index = cboe_c1options_marketlevel2_csm_v1_0_4.payload.dissect(buffer, index, packet, parent, template_id)

  return index
end

-- Dissect: Message
cboe_c1options_marketlevel2_csm_v1_0_4.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(cboe_c1options_marketlevel2_csm_v1_0_4.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cboe_c1options_marketlevel2_csm_v1_0_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(cboe_c1options_marketlevel2_csm_v1_0_4.message.fields, bounded, offset, packet, parent, size_of_message, message_index)
    if not decoded then
      undecoded(failure, parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_cboe_c1options_marketlevel2_csm_v1_0_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Packet Header

cboe_c1options_marketlevel2_csm_v1_0_4.packet_header = {}

-- Size: Packet Header
cboe_c1options_marketlevel2_csm_v1_0_4.packet_header.size =
  cboe_c1options_marketlevel2_csm_v1_0_4.version.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.packet_length.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.sending_time.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.message_count.size + 
  cboe_c1options_marketlevel2_csm_v1_0_4.first_msg_seq_num.size

-- Display: Packet Header
cboe_c1options_marketlevel2_csm_v1_0_4.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_c1options_marketlevel2_csm_v1_0_4.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Version: 1 Byte Unsigned Fixed Width Integer
  index, version = cboe_c1options_marketlevel2_csm_v1_0_4.version.dissect(buffer, index, packet, parent)

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = cboe_c1options_marketlevel2_csm_v1_0_4.packet_length.dissect(buffer, index, packet, parent)

  -- Sending Time: 8 Byte Unsigned Fixed Width Integer
  index, sending_time = cboe_c1options_marketlevel2_csm_v1_0_4.sending_time.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_c1options_marketlevel2_csm_v1_0_4.message_count.dissect(buffer, index, packet, parent)

  -- First Msg Seq Num: 4 Byte Unsigned Fixed Width Integer
  index, first_msg_seq_num = cboe_c1options_marketlevel2_csm_v1_0_4.first_msg_seq_num.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
cboe_c1options_marketlevel2_csm_v1_0_4.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4.fields.packet_header, buffer(offset, 0))
    local index = cboe_c1options_marketlevel2_csm_v1_0_4.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_c1options_marketlevel2_csm_v1_0_4.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_c1options_marketlevel2_csm_v1_0_4.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Csm Udp Packet

cboe_c1options_marketlevel2_csm_v1_0_4.packet = {}

-- Verify required size of Udp packet
cboe_c1options_marketlevel2_csm_v1_0_4.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_c1options_marketlevel2_csm_v1_0_4.packet_header.size
end

-- Dissect Packet
cboe_c1options_marketlevel2_csm_v1_0_4.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 5 fields
  index, packet_header = cboe_c1options_marketlevel2_csm_v1_0_4.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 5, 1):uint()

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(index, 2):uint()

    -- Runtime Size Of: Message
    index, message = cboe_c1options_marketlevel2_csm_v1_0_4.message.dissect(buffer, index, packet, parent, message_length, message_index)
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_c1options_marketlevel2_csm_v1_0_4.init()
end

-- Dissector for Cboe C1Options MarketLevel2 Csm 1.0.4
function omi_cboe_c1options_marketlevel2_csm_v1_0_4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_c1options_marketlevel2_csm_v1_0_4.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_c1options_marketlevel2_csm_v1_0_4, buffer(), omi_cboe_c1options_marketlevel2_csm_v1_0_4.description, "("..buffer:len().." Bytes)")
  return cboe_c1options_marketlevel2_csm_v1_0_4.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
cboe_c1options_marketlevel2_csm_v1_0_4.packet.fingerprint = function(buffer)
  if buffer:len() < 19 then
    return false
  end

  local template_id = buffer(18, 1):uint()

  -- Security Definition Message
  if template_id == 13 then
    return true
  end

  -- Snapshot Full Refresh Message
  if template_id == 17 then
    return true
  end

  -- Incremental Refresh Message
  if template_id == 18 then
    return true
  end

  -- Security Status Message
  if template_id == 19 then
    return true
  end

  -- Heartbeat Message
  if template_id == 16 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe C1Options MarketLevel2 Csm 1.0.4 (Udp)
local function omi_cboe_c1options_marketlevel2_csm_v1_0_4_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_c1options_marketlevel2_csm_v1_0_4.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not cboe_c1options_marketlevel2_csm_v1_0_4.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_c1options_marketlevel2_csm_v1_0_4
  omi_cboe_c1options_marketlevel2_csm_v1_0_4.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe C1Options MarketLevel2 Csm 1.0.4
omi_cboe_c1options_marketlevel2_csm_v1_0_4:register_heuristic("udp", omi_cboe_c1options_marketlevel2_csm_v1_0_4_udp_heuristic)

-- Register Cboe C1Options MarketLevel2 Csm 1.0.4 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_c1options_marketlevel2_csm_v1_0_4)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.0.4
--   Date: Tuesday, May 8, 2018
--   Specification: Cboe Streaming Book Depth v1.0.pdf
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
