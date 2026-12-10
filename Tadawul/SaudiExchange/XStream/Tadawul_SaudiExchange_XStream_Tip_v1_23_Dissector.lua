-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Tadawul SaudiExchange XStream Tip 1.23 Protocol
local omi_tadawul_saudiexchange_xstream_tip_v1_23 = Proto("Omi.Tadawul.SaudiExchange.XStream.Tip.v1.23", "Tadawul SaudiExchange XStream Tip 1.23")

-- Protocol table
local tadawul_saudiexchange_xstream_tip_v1_23 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Tadawul SaudiExchange XStream Tip 1.23 Fields
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.body_length = ProtoField.new("Body Length", "tadawul.saudiexchange.xstream.tip.v1.23.bodylength", ftypes.UINT16, nil, nil, nil, "Length in bytes of the body, including its trailing message delimiter")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.body_type = ProtoField.new("Body Type", "tadawul.saudiexchange.xstream.tip.v1.23.bodytype", ftypes.UINT8, nil, nil, nil, "Code identifying the body content carried by this frame")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_header = ProtoField.new("Extension Header", "tadawul.saudiexchange.xstream.tip.v1.23.extensionheader", ftypes.STRING, nil, nil, nil, "One tagged, variable length extension header entry")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_header_length = ProtoField.new("Extension Header Length", "tadawul.saudiexchange.xstream.tip.v1.23.extensionheaderlength", ftypes.UINT8, nil, nil, nil, "Number of data bytes following the entry header")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_header_tag = ProtoField.new("Extension Header Tag", "tadawul.saudiexchange.xstream.tip.v1.23.extensionheadertag", ftypes.UINT8, nil, nil, nil, "Identifies the extension header entry")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_header_value = ProtoField.new("Extension Header Value", "tadawul.saudiexchange.xstream.tip.v1.23.extensionheadervalue", ftypes.BYTES, nil, nil, nil, "Data of an entry with no defined tag, skipped by its length")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_headers = ProtoField.new("Extension Headers", "tadawul.saudiexchange.xstream.tip.v1.23.extensionheaders", ftypes.STRING, nil, nil, nil, "Tagged, variable length extension header entries")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_headers_length = ProtoField.new("Extension Headers Length", "tadawul.saudiexchange.xstream.tip.v1.23.extensionheaderslength", ftypes.UINT8, nil, nil, nil, "Length in bytes of the extension headers region between the frame header and the body")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.message_delimiter = ProtoField.new("Message Delimiter", "tadawul.saudiexchange.xstream.tip.v1.23.messagedelimiter", ftypes.UINT8, nil, nil, nil, "Terminates every Xmp body; counted by the Body Length")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_message = ProtoField.new("Tip Message", "tadawul.saudiexchange.xstream.tip.v1.23.tipmessage", ftypes.BYTES, nil, nil, nil, "One TIP tagged-text message: semicolon separated tag and value pairs, the message type standing first")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_client_txn_id = ProtoField.new("Xmp Client Txn Id", "tadawul.saudiexchange.xstream.tip.v1.23.xmpclienttxnid", ftypes.UINT32, nil, nil, nil, "Client transaction identification, non zero")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_compression_algorithm = ProtoField.new("Xmp Compression Algorithm", "tadawul.saudiexchange.xstream.tip.v1.23.xmpcompressionalgorithm", ftypes.UINT8, nil, nil, nil, "Compression algorithm, specified once before application logon")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_encryption_algorithm = ProtoField.new("Xmp Encryption Algorithm", "tadawul.saudiexchange.xstream.tip.v1.23.xmpencryptionalgorithm", ftypes.UINT8, nil, nil, nil, "Encryption algorithm, in the key exchange request")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_keep_alive = ProtoField.new("Xmp Keep Alive", "tadawul.saudiexchange.xstream.tip.v1.23.xmpkeepalive", ftypes.STRING, nil, nil, nil, "Keep alive: a state, or with no data an ordinary keep alive")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_keep_alive_state = ProtoField.new("Xmp Keep Alive State", "tadawul.saudiexchange.xstream.tip.v1.23.xmpkeepalivestate", ftypes.UINT8, nil, nil, nil, "Turns keep alive handling on or off")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_key_id = ProtoField.new("Xmp Key Id", "tadawul.saudiexchange.xstream.tip.v1.23.xmpkeyid", ftypes.UINT32, nil, nil, nil, "Numeric id for key exchange operations")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_protocol_version = ProtoField.new("Xmp Protocol Version", "tadawul.saudiexchange.xstream.tip.v1.23.xmpprotocolversion", ftypes.UINT8)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_queue_alert = ProtoField.new("Xmp Queue Alert", "tadawul.saudiexchange.xstream.tip.v1.23.xmpqueuealert", ftypes.UINT32, nil, nil, nil, "Milliseconds the exchange has buffered messages waiting to send to the client, worst case; at least 500")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_service_time = ProtoField.new("Xmp Service Time", "tadawul.saudiexchange.xstream.tip.v1.23.xmpservicetime", ftypes.UINT32, nil, nil, nil, "Service time in the exchange for the transaction, in milliseconds")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_session_state = ProtoField.new("Xmp Session State", "tadawul.saudiexchange.xstream.tip.v1.23.xmpsessionstate", ftypes.UINT8, nil, nil, nil, "State of the session")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_timestamp = ProtoField.new("Xmp Timestamp", "tadawul.saudiexchange.xstream.tip.v1.23.xmptimestamp", ftypes.STRING, nil, nil, nil, "Microsecond timestamp, or with no data a request for one")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_timestamp_microseconds = ProtoField.new("Xmp Timestamp Microseconds", "tadawul.saudiexchange.xstream.tip.v1.23.xmptimestampmicroseconds", ftypes.UINT32, nil, nil, nil, "Microseconds within the second")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_timestamp_seconds = ProtoField.new("Xmp Timestamp Seconds", "tadawul.saudiexchange.xstream.tip.v1.23.xmptimestampseconds", ftypes.UINT32, nil, nil, nil, "Unix time: seconds since 1970-01-01 00:00:00 UTC")

-- Tadawul SaudiExchange XStream Tip 1.23 Framing
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.packet = ProtoField.new("Packet", "tadawul.saudiexchange.xstream.tip.v1.23.packet", ftypes.STRING, nil, nil, nil, "Xmp Packet")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.packet_header = ProtoField.new("Packet Header", "tadawul.saudiexchange.xstream.tip.v1.23.packetheader", ftypes.STRING, nil, nil, nil, "Fixed four byte Xmp frame header")
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_packet = ProtoField.new("Xmp Packet", "tadawul.saudiexchange.xstream.tip.v1.23.xmppacket", ftypes.STRING, nil, nil, nil, "Xmp transport frame: a fixed header, optional extension headers, and one delimited body")

-- Tadawul SaudiExchange XStream 1.23 Session Messages
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_data_packet = ProtoField.new("Tip Data Packet", "tadawul.saudiexchange.xstream.tip.v1.23.tipdatapacket", ftypes.STRING, nil, nil, nil, "An Xmp frame body carrying exactly one TIP tagged-text message, terminated by the message delimiter the Body Length counts")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.undecoded = ProtoExpert.new("tadawul.saudiexchange.xstream.tip.v1.23.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.trailing_bytes = ProtoExpert.new("tadawul.saudiexchange.xstream.tip.v1.23.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)

-----------------------------------------------------------------------
-- Declare Tip Fields
-----------------------------------------------------------------------

-- Tadawul SaudiExchange XStream Tip 1.23 Tag Fields
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.abbreviated_name = ProtoField.new("Abbreviated Name", "tadawul.saudiexchange.xstream.tip.v1.23.abbreviatedname", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.accrued_interest = ProtoField.new("Accrued Interest", "tadawul.saudiexchange.xstream.tip.v1.23.accruedinterest", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.accrued_interest_amount = ProtoField.new("Accrued Interest Amount", "tadawul.saudiexchange.xstream.tip.v1.23.accruedinterestamount", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.accumulated_turnover = ProtoField.new("Accumulated Turnover", "tadawul.saudiexchange.xstream.tip.v1.23.accumulatedturnover", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.accumulated_volume = ProtoField.new("Accumulated Volume", "tadawul.saudiexchange.xstream.tip.v1.23.accumulatedvolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.adjusted_closing_price = ProtoField.new("Adjusted Closing Price", "tadawul.saudiexchange.xstream.tip.v1.23.adjustedclosingprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.amount = ProtoField.new("Amount", "tadawul.saudiexchange.xstream.tip.v1.23.amount", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_level_deleted = ProtoField.new("Ask Level Deleted", "tadawul.saudiexchange.xstream.tip.v1.23.askleveldeleted", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_order_coverage = ProtoField.new("Ask Order Coverage", "tadawul.saudiexchange.xstream.tip.v1.23.askordercoverage", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_orders_at_level = ProtoField.new("Ask Orders At Level", "tadawul.saudiexchange.xstream.tip.v1.23.askordersatlevel", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_price_at_level = ProtoField.new("Ask Price At Level", "tadawul.saudiexchange.xstream.tip.v1.23.askpriceatlevel", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_price_at_level1 = ProtoField.new("Ask Price At Level1", "tadawul.saudiexchange.xstream.tip.v1.23.askpriceatlevel1", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_volume_at_level = ProtoField.new("Ask Volume At Level", "tadawul.saudiexchange.xstream.tip.v1.23.askvolumeatlevel", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_volume_at_level1 = ProtoField.new("Ask Volume At Level1", "tadawul.saudiexchange.xstream.tip.v1.23.askvolumeatlevel1", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_yield_at_level = ProtoField.new("Ask Yield At Level", "tadawul.saudiexchange.xstream.tip.v1.23.askyieldatlevel", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_yield_at_level1 = ProtoField.new("Ask Yield At Level1", "tadawul.saudiexchange.xstream.tip.v1.23.askyieldatlevel1", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.average_price = ProtoField.new("Average Price", "tadawul.saudiexchange.xstream.tip.v1.23.averageprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.average_volume = ProtoField.new("Average Volume", "tadawul.saudiexchange.xstream.tip.v1.23.averagevolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.average_yield = ProtoField.new("Average Yield", "tadawul.saudiexchange.xstream.tip.v1.23.averageyield", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bai_all = ProtoField.new("BAI All", "tadawul.saudiexchange.xstream.tip.v1.23.baiall", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bai_best = ProtoField.new("BAI Best", "tadawul.saudiexchange.xstream.tip.v1.23.baibest", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.base_currency = ProtoField.new("Base Currency", "tadawul.saudiexchange.xstream.tip.v1.23.basecurrency", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.base_ratio = ProtoField.new("Base Ratio", "tadawul.saudiexchange.xstream.tip.v1.23.baseratio", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bevwap_ask = ProtoField.new("BEVWAP Ask", "tadawul.saudiexchange.xstream.tip.v1.23.bevwapask", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bevwap_bid = ProtoField.new("BEVWAP Bid", "tadawul.saudiexchange.xstream.tip.v1.23.bevwapbid", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bic_code = ProtoField.new("Bic Code", "tadawul.saudiexchange.xstream.tip.v1.23.biccode", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_level_deleted = ProtoField.new("Bid Level Deleted", "tadawul.saudiexchange.xstream.tip.v1.23.bidleveldeleted", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_order_coverage = ProtoField.new("Bid Order Coverage", "tadawul.saudiexchange.xstream.tip.v1.23.bidordercoverage", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_orders_at_level = ProtoField.new("Bid Orders At Level", "tadawul.saudiexchange.xstream.tip.v1.23.bidordersatlevel", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_price_at_level = ProtoField.new("Bid Price At Level", "tadawul.saudiexchange.xstream.tip.v1.23.bidpriceatlevel", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_price_at_level1 = ProtoField.new("Bid Price At Level1", "tadawul.saudiexchange.xstream.tip.v1.23.bidpriceatlevel1", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_price_diff = ProtoField.new("Bid Price Diff", "tadawul.saudiexchange.xstream.tip.v1.23.bidpricediff", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_volume_at_level = ProtoField.new("Bid Volume At Level", "tadawul.saudiexchange.xstream.tip.v1.23.bidvolumeatlevel", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_volume_at_level1 = ProtoField.new("Bid Volume At Level1", "tadawul.saudiexchange.xstream.tip.v1.23.bidvolumeatlevel1", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_yield_at_level = ProtoField.new("Bid Yield At Level", "tadawul.saudiexchange.xstream.tip.v1.23.bidyieldatlevel", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_yield_at_level1 = ProtoField.new("Bid Yield At Level1", "tadawul.saudiexchange.xstream.tip.v1.23.bidyieldatlevel1", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_yield_diff = ProtoField.new("Bid Yield Diff", "tadawul.saudiexchange.xstream.tip.v1.23.bidyielddiff", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.block_id = ProtoField.new("Block Id", "tadawul.saudiexchange.xstream.tip.v1.23.blockid", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bond_type = ProtoField.new("Bond Type", "tadawul.saudiexchange.xstream.tip.v1.23.bondtype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.book_ratio = ProtoField.new("Book Ratio", "tadawul.saudiexchange.xstream.tip.v1.23.bookratio", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.buy_or_sell = ProtoField.new("Buy Or Sell", "tadawul.saudiexchange.xstream.tip.v1.23.buyorsell", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.calc_convention = ProtoField.new("Calc Convention", "tadawul.saudiexchange.xstream.tip.v1.23.calcconvention", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.calc_price_from_rate = ProtoField.new("Calc Price From Rate", "tadawul.saudiexchange.xstream.tip.v1.23.calcpricefromrate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.calc_source = ProtoField.new("Calc Source", "tadawul.saudiexchange.xstream.tip.v1.23.calcsource", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.calculation_method = ProtoField.new("Calculation Method", "tadawul.saudiexchange.xstream.tip.v1.23.calculationmethod", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.calculation_type = ProtoField.new("Calculation Type", "tadawul.saudiexchange.xstream.tip.v1.23.calculationtype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.cash_component = ProtoField.new("Cash Component", "tadawul.saudiexchange.xstream.tip.v1.23.cashcomponent", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.cfi_code = ProtoField.new("CFI Code", "tadawul.saudiexchange.xstream.tip.v1.23.cficode", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.character_code = ProtoField.new("Character Code", "tadawul.saudiexchange.xstream.tip.v1.23.charactercode", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ci_ask = ProtoField.new("CI Ask", "tadawul.saudiexchange.xstream.tip.v1.23.ciask", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ci_bid = ProtoField.new("CI Bid", "tadawul.saudiexchange.xstream.tip.v1.23.cibid", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.code_level = ProtoField.new("Code Level", "tadawul.saudiexchange.xstream.tip.v1.23.codelevel", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.contract_size = ProtoField.new("Contract Size", "tadawul.saudiexchange.xstream.tip.v1.23.contractsize", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.conversion_price = ProtoField.new("Conversion Price", "tadawul.saudiexchange.xstream.tip.v1.23.conversionprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.correction_factor = ProtoField.new("Correction Factor", "tadawul.saudiexchange.xstream.tip.v1.23.correctionfactor", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.country = ProtoField.new("Country", "tadawul.saudiexchange.xstream.tip.v1.23.country", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.coupon_frequency = ProtoField.new("Coupon Frequency", "tadawul.saudiexchange.xstream.tip.v1.23.couponfrequency", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.coupon_rate = ProtoField.new("Coupon Rate", "tadawul.saudiexchange.xstream.tip.v1.23.couponrate", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.coupon_record_date = ProtoField.new("Coupon Record Date", "tadawul.saudiexchange.xstream.tip.v1.23.couponrecorddate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.cross_rate = ProtoField.new("Cross Rate", "tadawul.saudiexchange.xstream.tip.v1.23.crossrate", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.currency_converted_closing_price = ProtoField.new("Currency Converted Closing Price", "tadawul.saudiexchange.xstream.tip.v1.23.currencyconvertedclosingprice", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.currency_converted_market_cap = ProtoField.new("Currency Converted Market Cap", "tadawul.saudiexchange.xstream.tip.v1.23.currencyconvertedmarketcap", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.currency_list = ProtoField.new("Currency List", "tadawul.saudiexchange.xstream.tip.v1.23.currencylist", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.current_adjusted_value = ProtoField.new("Current Adjusted Value", "tadawul.saudiexchange.xstream.tip.v1.23.currentadjustedvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.current_value = ProtoField.new("Current Value", "tadawul.saudiexchange.xstream.tip.v1.23.currentvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.date = ProtoField.new("Date", "tadawul.saudiexchange.xstream.tip.v1.23.date", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.date_exec = ProtoField.new("Date Exec", "tadawul.saudiexchange.xstream.tip.v1.23.dateexec", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.date_of_issue = ProtoField.new("Date Of Issue", "tadawul.saudiexchange.xstream.tip.v1.23.dateofissue", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.day_count_method = ProtoField.new("Day Count Method", "tadawul.saudiexchange.xstream.tip.v1.23.daycountmethod", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.days_in_first_period = ProtoField.new("Days In First Period", "tadawul.saudiexchange.xstream.tip.v1.23.daysinfirstperiod", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.days_in_odd_period = ProtoField.new("Days In Odd Period", "tadawul.saudiexchange.xstream.tip.v1.23.daysinoddperiod", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.days_to_first_cash_flow = ProtoField.new("Days To First Cash Flow", "tadawul.saudiexchange.xstream.tip.v1.23.daystofirstcashflow", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.days_to_odd = ProtoField.new("Days To Odd", "tadawul.saudiexchange.xstream.tip.v1.23.daystoodd", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.derivative_type = ProtoField.new("Derivative Type", "tadawul.saudiexchange.xstream.tip.v1.23.derivativetype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff12_mon_nom = ProtoField.new("Diff12 Mon Nom", "tadawul.saudiexchange.xstream.tip.v1.23.diff12monnom", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff12_mon_per = ProtoField.new("Diff12 Mon Per", "tadawul.saudiexchange.xstream.tip.v1.23.diff12monper", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_day_nom = ProtoField.new("Diff Day Nom", "tadawul.saudiexchange.xstream.tip.v1.23.diffdaynom", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_day_per = ProtoField.new("Diff Day Per", "tadawul.saudiexchange.xstream.tip.v1.23.diffdayper", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_last_price = ProtoField.new("Diff Last Price", "tadawul.saudiexchange.xstream.tip.v1.23.difflastprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_last_price_percent = ProtoField.new("Diff Last Price Percent", "tadawul.saudiexchange.xstream.tip.v1.23.difflastpricepercent", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_last_yield = ProtoField.new("Diff Last Yield", "tadawul.saudiexchange.xstream.tip.v1.23.difflastyield", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_year_nom = ProtoField.new("Diff Year Nom", "tadawul.saudiexchange.xstream.tip.v1.23.diffyearnom", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_year_per = ProtoField.new("Diff Year Per", "tadawul.saudiexchange.xstream.tip.v1.23.diffyearper", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.disclosure_id = ProtoField.new("Disclosure Id", "tadawul.saudiexchange.xstream.tip.v1.23.disclosureid", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.disclosure_text = ProtoField.new("Disclosure Text", "tadawul.saudiexchange.xstream.tip.v1.23.disclosuretext", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.disclosure_type = ProtoField.new("Disclosure Type", "tadawul.saudiexchange.xstream.tip.v1.23.disclosuretype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.disclosure_xml = ProtoField.new("Disclosure XML", "tadawul.saudiexchange.xstream.tip.v1.23.disclosurexml", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend = ProtoField.new("Dividend", "tadawul.saudiexchange.xstream.tip.v1.23.dividend", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_currency = ProtoField.new("Dividend Currency", "tadawul.saudiexchange.xstream.tip.v1.23.dividendcurrency", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_date = ProtoField.new("Dividend Date", "tadawul.saudiexchange.xstream.tip.v1.23.dividenddate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_date_announcement = ProtoField.new("Dividend Date Announcement", "tadawul.saudiexchange.xstream.tip.v1.23.dividenddateannouncement", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_date_record = ProtoField.new("Dividend Date Record", "tadawul.saudiexchange.xstream.tip.v1.23.dividenddaterecord", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_from_year = ProtoField.new("Dividend From Year", "tadawul.saudiexchange.xstream.tip.v1.23.dividendfromyear", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_payment_date = ProtoField.new("Dividend Payment Date", "tadawul.saudiexchange.xstream.tip.v1.23.dividendpaymentdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.duration = ProtoField.new("Duration", "tadawul.saudiexchange.xstream.tip.v1.23.duration", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.early_late_maturity = ProtoField.new("Early Late Maturity", "tadawul.saudiexchange.xstream.tip.v1.23.earlylatematurity", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.end_of_day = ProtoField.new("End Of Day", "tadawul.saudiexchange.xstream.tip.v1.23.endofday", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.end_sequence_number = ProtoField.new("End Sequence Number", "tadawul.saudiexchange.xstream.tip.v1.23.endsequencenumber", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.exchange_id = ProtoField.new("Exchange Id", "tadawul.saudiexchange.xstream.tip.v1.23.exchangeid", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.exercise_type = ProtoField.new("Exercise Type", "tadawul.saudiexchange.xstream.tip.v1.23.exercisetype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.expected_release_time = ProtoField.new("Expected Release Time", "tadawul.saudiexchange.xstream.tip.v1.23.expectedreleasetime", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.face_value = ProtoField.new("Face Value", "tadawul.saudiexchange.xstream.tip.v1.23.facevalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.first_price = ProtoField.new("First Price", "tadawul.saudiexchange.xstream.tip.v1.23.firstprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.first_value = ProtoField.new("First Value", "tadawul.saudiexchange.xstream.tip.v1.23.firstvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.first_yield = ProtoField.new("First Yield", "tadawul.saudiexchange.xstream.tip.v1.23.firstyield", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.fixing = ProtoField.new("Fixing", "tadawul.saudiexchange.xstream.tip.v1.23.fixing", ftypes.BOOLEAN)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.fixing_date = ProtoField.new("Fixing Date", "tadawul.saudiexchange.xstream.tip.v1.23.fixingdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.forward_settlement_date = ProtoField.new("Forward Settlement Date", "tadawul.saudiexchange.xstream.tip.v1.23.forwardsettlementdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.group_source_id = ProtoField.new("Group Source Id", "tadawul.saudiexchange.xstream.tip.v1.23.groupsourceid", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.has_amortization = ProtoField.new("Has Amortization", "tadawul.saudiexchange.xstream.tip.v1.23.hasamortization", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.head_line = ProtoField.new("Head Line", "tadawul.saudiexchange.xstream.tip.v1.23.headline", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price = ProtoField.new("High Price", "tadawul.saudiexchange.xstream.tip.v1.23.highprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price52_week = ProtoField.new("High Price52 Week", "tadawul.saudiexchange.xstream.tip.v1.23.highprice52week", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_life = ProtoField.new("High Price Life", "tadawul.saudiexchange.xstream.tip.v1.23.highpricelife", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_life_date = ProtoField.new("High Price Life Date", "tadawul.saudiexchange.xstream.tip.v1.23.highpricelifedate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_month = ProtoField.new("High Price Month", "tadawul.saudiexchange.xstream.tip.v1.23.highpricemonth", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_month_date = ProtoField.new("High Price Month Date", "tadawul.saudiexchange.xstream.tip.v1.23.highpricemonthdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_year = ProtoField.new("High Price Year", "tadawul.saudiexchange.xstream.tip.v1.23.highpriceyear", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_year_date = ProtoField.new("High Price Year Date", "tadawul.saudiexchange.xstream.tip.v1.23.highpriceyeardate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_value = ProtoField.new("High Value", "tadawul.saudiexchange.xstream.tip.v1.23.highvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_yield = ProtoField.new("High Yield", "tadawul.saudiexchange.xstream.tip.v1.23.highyield", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_yield_life = ProtoField.new("High Yield Life", "tadawul.saudiexchange.xstream.tip.v1.23.highyieldlife", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_yield_month = ProtoField.new("High Yield Month", "tadawul.saudiexchange.xstream.tip.v1.23.highyieldmonth", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_yield_year = ProtoField.new("High Yield Year", "tadawul.saudiexchange.xstream.tip.v1.23.highyieldyear", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.id_code = ProtoField.new("Id Code", "tadawul.saudiexchange.xstream.tip.v1.23.idcode", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.id_orderbook = ProtoField.new("Id Orderbook", "tadawul.saudiexchange.xstream.tip.v1.23.idorderbook", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_coupon_adjustment = ProtoField.new("Index Coupon Adjustment", "tadawul.saudiexchange.xstream.tip.v1.23.indexcouponadjustment", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_currency = ProtoField.new("Index Currency", "tadawul.saudiexchange.xstream.tip.v1.23.indexcurrency", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_factor = ProtoField.new("Index Factor", "tadawul.saudiexchange.xstream.tip.v1.23.indexfactor", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_factor_multiplier = ProtoField.new("Index Factor Multiplier", "tadawul.saudiexchange.xstream.tip.v1.23.indexfactormultiplier", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.indicative_price = ProtoField.new("Indicative Price", "tadawul.saudiexchange.xstream.tip.v1.23.indicativeprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.indicative_volume = ProtoField.new("Indicative Volume", "tadawul.saudiexchange.xstream.tip.v1.23.indicativevolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.initial_value = ProtoField.new("Initial Value", "tadawul.saudiexchange.xstream.tip.v1.23.initialvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.instrument_identifier_type = ProtoField.new("Instrument Identifier Type", "tadawul.saudiexchange.xstream.tip.v1.23.instrumentidentifiertype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.instrument_name = ProtoField.new("Instrument Name", "tadawul.saudiexchange.xstream.tip.v1.23.instrumentname", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.instrument_source_id = ProtoField.new("Instrument Source Id", "tadawul.saudiexchange.xstream.tip.v1.23.instrumentsourceid", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.interest_day_type = ProtoField.new("Interest Day Type", "tadawul.saudiexchange.xstream.tip.v1.23.interestdaytype", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.interest_from_date = ProtoField.new("Interest From Date", "tadawul.saudiexchange.xstream.tip.v1.23.interestfromdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.interest_rate = ProtoField.new("Interest Rate", "tadawul.saudiexchange.xstream.tip.v1.23.interestrate", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.is_basic_bond = ProtoField.new("Is Basic Bond", "tadawul.saudiexchange.xstream.tip.v1.23.isbasicbond", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.is_benchmark = ProtoField.new("Is Benchmark", "tadawul.saudiexchange.xstream.tip.v1.23.isbenchmark", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.is_latest_trade = ProtoField.new("Is Latest Trade", "tadawul.saudiexchange.xstream.tip.v1.23.islatesttrade", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.is_official_closing_price = ProtoField.new("Is Official Closing Price", "tadawul.saudiexchange.xstream.tip.v1.23.isofficialclosingprice", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.is_official_closing_turnover = ProtoField.new("Is Official Closing Turnover", "tadawul.saudiexchange.xstream.tip.v1.23.isofficialclosingturnover", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.isin = ProtoField.new("Isin", "tadawul.saudiexchange.xstream.tip.v1.23.isin", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.isin_used = ProtoField.new("Isin Used", "tadawul.saudiexchange.xstream.tip.v1.23.isinused", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.issue_currency = ProtoField.new("Issue Currency", "tadawul.saudiexchange.xstream.tip.v1.23.issuecurrency", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.issued_amount = ProtoField.new("Issued Amount", "tadawul.saudiexchange.xstream.tip.v1.23.issuedamount", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.issuer_id = ProtoField.new("Issuer Id", "tadawul.saudiexchange.xstream.tip.v1.23.issuerid", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.issuer_sign = ProtoField.new("Issuer Sign", "tadawul.saudiexchange.xstream.tip.v1.23.issuersign", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.language = ProtoField.new("Language", "tadawul.saudiexchange.xstream.tip.v1.23.language", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.language_code = ProtoField.new("Language Code", "tadawul.saudiexchange.xstream.tip.v1.23.languagecode", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_coupon_date = ProtoField.new("Last Coupon Date", "tadawul.saudiexchange.xstream.tip.v1.23.lastcoupondate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_login_date = ProtoField.new("Last Login Date", "tadawul.saudiexchange.xstream.tip.v1.23.lastlogindate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_paid_date = ProtoField.new("Last Paid Date", "tadawul.saudiexchange.xstream.tip.v1.23.lastpaiddate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_price = ProtoField.new("Last Price", "tadawul.saudiexchange.xstream.tip.v1.23.lastprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_trade_report_price = ProtoField.new("Last Trade Report Price", "tadawul.saudiexchange.xstream.tip.v1.23.lasttradereportprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_trade_report_quantity = ProtoField.new("Last Trade Report Quantity", "tadawul.saudiexchange.xstream.tip.v1.23.lasttradereportquantity", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_trade_volume = ProtoField.new("Last Trade Volume", "tadawul.saudiexchange.xstream.tip.v1.23.lasttradevolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_traded_date = ProtoField.new("Last Traded Date", "tadawul.saudiexchange.xstream.tip.v1.23.lasttradeddate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_yield = ProtoField.new("Last Yield", "tadawul.saudiexchange.xstream.tip.v1.23.lastyield", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.links = ProtoField.new("Links", "tadawul.saudiexchange.xstream.tip.v1.23.links", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.list_currency = ProtoField.new("List Currency", "tadawul.saudiexchange.xstream.tip.v1.23.listcurrency", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.listed_change_date = ProtoField.new("Listed Change Date", "tadawul.saudiexchange.xstream.tip.v1.23.listedchangedate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.listing_date = ProtoField.new("Listing Date", "tadawul.saudiexchange.xstream.tip.v1.23.listingdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.loan_number = ProtoField.new("Loan Number", "tadawul.saudiexchange.xstream.tip.v1.23.loannumber", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.loan_type = ProtoField.new("Loan Type", "tadawul.saudiexchange.xstream.tip.v1.23.loantype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.local_round_trip_classes = ProtoField.new("Local Round Trip Classes", "tadawul.saudiexchange.xstream.tip.v1.23.localroundtripclasses", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.local_round_trip_costs = ProtoField.new("Local Round Trip Costs", "tadawul.saudiexchange.xstream.tip.v1.23.localroundtripcosts", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.local_round_trip_coverages = ProtoField.new("Local Round Trip Coverages", "tadawul.saudiexchange.xstream.tip.v1.23.localroundtripcoverages", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.lottery_date = ProtoField.new("Lottery Date", "tadawul.saudiexchange.xstream.tip.v1.23.lotterydate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price = ProtoField.new("Low Price", "tadawul.saudiexchange.xstream.tip.v1.23.lowprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price52_week = ProtoField.new("Low Price52 Week", "tadawul.saudiexchange.xstream.tip.v1.23.lowprice52week", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_life = ProtoField.new("Low Price Life", "tadawul.saudiexchange.xstream.tip.v1.23.lowpricelife", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_life_date = ProtoField.new("Low Price Life Date", "tadawul.saudiexchange.xstream.tip.v1.23.lowpricelifedate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_month = ProtoField.new("Low Price Month", "tadawul.saudiexchange.xstream.tip.v1.23.lowpricemonth", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_month_date = ProtoField.new("Low Price Month Date", "tadawul.saudiexchange.xstream.tip.v1.23.lowpricemonthdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_year = ProtoField.new("Low Price Year", "tadawul.saudiexchange.xstream.tip.v1.23.lowpriceyear", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_year_date = ProtoField.new("Low Price Year Date", "tadawul.saudiexchange.xstream.tip.v1.23.lowpriceyeardate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_value = ProtoField.new("Low Value", "tadawul.saudiexchange.xstream.tip.v1.23.lowvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_yield = ProtoField.new("Low Yield", "tadawul.saudiexchange.xstream.tip.v1.23.lowyield", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_yield_life = ProtoField.new("Low Yield Life", "tadawul.saudiexchange.xstream.tip.v1.23.lowyieldlife", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_yield_month = ProtoField.new("Low Yield Month", "tadawul.saudiexchange.xstream.tip.v1.23.lowyieldmonth", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_yield_year = ProtoField.new("Low Yield Year", "tadawul.saudiexchange.xstream.tip.v1.23.lowyieldyear", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.margin_rate = ProtoField.new("Margin Rate", "tadawul.saudiexchange.xstream.tip.v1.23.marginrate", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_cap = ProtoField.new("Market Cap", "tadawul.saudiexchange.xstream.tip.v1.23.marketcap", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_capital = ProtoField.new("Market Capital", "tadawul.saudiexchange.xstream.tip.v1.23.marketcapital", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_id = ProtoField.new("Market Id", "tadawul.saudiexchange.xstream.tip.v1.23.marketid", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_state_code = ProtoField.new("Market State Code", "tadawul.saudiexchange.xstream.tip.v1.23.marketstatecode", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_type = ProtoField.new("Market Type", "tadawul.saudiexchange.xstream.tip.v1.23.markettype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.maturity_date = ProtoField.new("Maturity Date", "tadawul.saudiexchange.xstream.tip.v1.23.maturitydate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.maturity_high = ProtoField.new("Maturity High", "tadawul.saudiexchange.xstream.tip.v1.23.maturityhigh", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.maturity_low = ProtoField.new("Maturity Low", "tadawul.saudiexchange.xstream.tip.v1.23.maturitylow", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.maturity_value = ProtoField.new("Maturity Value", "tadawul.saudiexchange.xstream.tip.v1.23.maturityvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.min_holding_amount = ProtoField.new("Min Holding Amount", "tadawul.saudiexchange.xstream.tip.v1.23.minholdingamount", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.minimum_negotiated_deal_value = ProtoField.new("Minimum Negotiated Deal Value", "tadawul.saudiexchange.xstream.tip.v1.23.minimumnegotiateddealvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.minus_bids = ProtoField.new("Minus Bids", "tadawul.saudiexchange.xstream.tip.v1.23.minusbids", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.minus_paid = ProtoField.new("Minus Paid", "tadawul.saudiexchange.xstream.tip.v1.23.minuspaid", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.name = ProtoField.new("Name", "tadawul.saudiexchange.xstream.tip.v1.23.name", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.name_local = ProtoField.new("Name Local", "tadawul.saudiexchange.xstream.tip.v1.23.namelocal", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.net_asset_value = ProtoField.new("Net Asset Value", "tadawul.saudiexchange.xstream.tip.v1.23.netassetvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.news_id = ProtoField.new("News Id", "tadawul.saudiexchange.xstream.tip.v1.23.newsid", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.news_object_type = ProtoField.new("News Object Type", "tadawul.saudiexchange.xstream.tip.v1.23.newsobjecttype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.news_type = ProtoField.new("News Type", "tadawul.saudiexchange.xstream.tip.v1.23.newstype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.next_coupon_date = ProtoField.new("Next Coupon Date", "tadawul.saudiexchange.xstream.tip.v1.23.nextcoupondate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.no_record_days = ProtoField.new("No Record Days", "tadawul.saudiexchange.xstream.tip.v1.23.norecorddays", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.nominal_value = ProtoField.new("Nominal Value", "tadawul.saudiexchange.xstream.tip.v1.23.nominalvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.number_of_cash_flows = ProtoField.new("Number Of Cash Flows", "tadawul.saudiexchange.xstream.tip.v1.23.numberofcashflows", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.number_of_periods = ProtoField.new("Number Of Periods", "tadawul.saudiexchange.xstream.tip.v1.23.numberofperiods", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.number_of_trades = ProtoField.new("Number Of Trades", "tadawul.saudiexchange.xstream.tip.v1.23.numberoftrades", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.object_type = ProtoField.new("Object Type", "tadawul.saudiexchange.xstream.tip.v1.23.objecttype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ocp_calc_method = ProtoField.new("OCP Calc Method", "tadawul.saudiexchange.xstream.tip.v1.23.ocpcalcmethod", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ocp_calc_period = ProtoField.new("OCP Calc Period", "tadawul.saudiexchange.xstream.tip.v1.23.ocpcalcperiod", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.official_closing_price = ProtoField.new("Official Closing Price", "tadawul.saudiexchange.xstream.tip.v1.23.officialclosingprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.official_closing_value = ProtoField.new("Official Closing Value", "tadawul.saudiexchange.xstream.tip.v1.23.officialclosingvalue", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.official_currency_rates = ProtoField.new("Official Currency Rates", "tadawul.saudiexchange.xstream.tip.v1.23.officialcurrencyrates", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.official_rate = ProtoField.new("Official Rate", "tadawul.saudiexchange.xstream.tip.v1.23.officialrate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.open_interest = ProtoField.new("Open Interest", "tadawul.saudiexchange.xstream.tip.v1.23.openinterest", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.order_key = ProtoField.new("Order Key", "tadawul.saudiexchange.xstream.tip.v1.23.orderkey", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.order_key_prev = ProtoField.new("Order Key Prev", "tadawul.saudiexchange.xstream.tip.v1.23.orderkeyprev", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_flush = ProtoField.new("Orderbook Flush", "tadawul.saudiexchange.xstream.tip.v1.23.orderbookflush", ftypes.BOOLEAN)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_source_id = ProtoField.new("Orderbook Source Id", "tadawul.saudiexchange.xstream.tip.v1.23.orderbooksourceid", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_state_code = ProtoField.new("Orderbook State Code", "tadawul.saudiexchange.xstream.tip.v1.23.orderbookstatecode", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.outside_spread = ProtoField.new("Outside Spread", "tadawul.saudiexchange.xstream.tip.v1.23.outsidespread", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.outstanding_amount = ProtoField.new("Outstanding Amount", "tadawul.saudiexchange.xstream.tip.v1.23.outstandingamount", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.outstanding_amount_bb = ProtoField.new("Outstanding Amount BB", "tadawul.saudiexchange.xstream.tip.v1.23.outstandingamountbb", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.parent_id = ProtoField.new("Parent Id", "tadawul.saudiexchange.xstream.tip.v1.23.parentid", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.participant = ProtoField.new("Participant", "tadawul.saudiexchange.xstream.tip.v1.23.participant", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.password = ProtoField.new("Password", "tadawul.saudiexchange.xstream.tip.v1.23.password", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.period_start = ProtoField.new("Period Start", "tadawul.saudiexchange.xstream.tip.v1.23.periodstart", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.period_stop = ProtoField.new("Period Stop", "tadawul.saudiexchange.xstream.tip.v1.23.periodstop", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.plus_bids = ProtoField.new("Plus Bids", "tadawul.saudiexchange.xstream.tip.v1.23.plusbids", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.plus_paid = ProtoField.new("Plus Paid", "tadawul.saudiexchange.xstream.tip.v1.23.pluspaid", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.population_type = ProtoField.new("Population Type", "tadawul.saudiexchange.xstream.tip.v1.23.populationtype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.position = ProtoField.new("Position", "tadawul.saudiexchange.xstream.tip.v1.23.position", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.prev_coupon_date = ProtoField.new("Prev Coupon Date", "tadawul.saudiexchange.xstream.tip.v1.23.prevcoupondate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.price = ProtoField.new("Price", "tadawul.saudiexchange.xstream.tip.v1.23.price", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.price_earnings_ratio = ProtoField.new("Price Earnings Ratio", "tadawul.saudiexchange.xstream.tip.v1.23.priceearningsratio", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.price_type = ProtoField.new("Price Type", "tadawul.saudiexchange.xstream.tip.v1.23.pricetype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.price_yield = ProtoField.new("Price Yield", "tadawul.saudiexchange.xstream.tip.v1.23.priceyield", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.primary_dealer = ProtoField.new("Primary Dealer", "tadawul.saudiexchange.xstream.tip.v1.23.primarydealer", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.proposed_dividend = ProtoField.new("Proposed Dividend", "tadawul.saudiexchange.xstream.tip.v1.23.proposeddividend", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.protocol_version = ProtoField.new("Protocol Version", "tadawul.saudiexchange.xstream.tip.v1.23.protocolversion", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.publication_type = ProtoField.new("Publication Type", "tadawul.saudiexchange.xstream.tip.v1.23.publicationtype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rate_adjustment_date = ProtoField.new("Rate Adjustment Date", "tadawul.saudiexchange.xstream.tip.v1.23.rateadjustmentdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rate_adjustment_interval = ProtoField.new("Rate Adjustment Interval", "tadawul.saudiexchange.xstream.tip.v1.23.rateadjustmentinterval", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rate_calc_type = ProtoField.new("Rate Calc Type", "tadawul.saudiexchange.xstream.tip.v1.23.ratecalctype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rate_determination_day = ProtoField.new("Rate Determination Day", "tadawul.saudiexchange.xstream.tip.v1.23.ratedeterminationday", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rate_type = ProtoField.new("Rate Type", "tadawul.saudiexchange.xstream.tip.v1.23.ratetype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.record_date = ProtoField.new("Record Date", "tadawul.saudiexchange.xstream.tip.v1.23.recorddate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.record_day = ProtoField.new("Record Day", "tadawul.saudiexchange.xstream.tip.v1.23.recordday", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.record_day_type = ProtoField.new("Record Day Type", "tadawul.saudiexchange.xstream.tip.v1.23.recorddaytype", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price = ProtoField.new("Reference Price", "tadawul.saudiexchange.xstream.tip.v1.23.referenceprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price_date = ProtoField.new("Reference Price Date", "tadawul.saudiexchange.xstream.tip.v1.23.referencepricedate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price_lower_limit = ProtoField.new("Reference Price Lower Limit", "tadawul.saudiexchange.xstream.tip.v1.23.referencepricelowerlimit", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price_time = ProtoField.new("Reference Price Time", "tadawul.saudiexchange.xstream.tip.v1.23.referencepricetime", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price_upper_limit = ProtoField.new("Reference Price Upper Limit", "tadawul.saudiexchange.xstream.tip.v1.23.referencepriceupperlimit", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price_yield = ProtoField.new("Reference Price Yield", "tadawul.saudiexchange.xstream.tip.v1.23.referencepriceyield", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_rate = ProtoField.new("Reference Rate", "tadawul.saudiexchange.xstream.tip.v1.23.referencerate", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_round_trip_classes = ProtoField.new("Reference Round Trip Classes", "tadawul.saudiexchange.xstream.tip.v1.23.referenceroundtripclasses", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_round_trip_costs = ProtoField.new("Reference Round Trip Costs", "tadawul.saudiexchange.xstream.tip.v1.23.referenceroundtripcosts", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_round_trip_coverages = ProtoField.new("Reference Round Trip Coverages", "tadawul.saudiexchange.xstream.tip.v1.23.referenceroundtripcoverages", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.release_date = ProtoField.new("Release Date", "tadawul.saudiexchange.xstream.tip.v1.23.releasedate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.release_time = ProtoField.new("Release Time", "tadawul.saudiexchange.xstream.tip.v1.23.releasetime", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.replaced_disclosure = ProtoField.new("Replaced Disclosure", "tadawul.saudiexchange.xstream.tip.v1.23.replaceddisclosure", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reply_code = ProtoField.new("Reply Code", "tadawul.saudiexchange.xstream.tip.v1.23.replycode", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reply_text = ProtoField.new("Reply Text", "tadawul.saudiexchange.xstream.tip.v1.23.replytext", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reported_turnover = ProtoField.new("Reported Turnover", "tadawul.saudiexchange.xstream.tip.v1.23.reportedturnover", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reported_volume = ProtoField.new("Reported Volume", "tadawul.saudiexchange.xstream.tip.v1.23.reportedvolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.request_date = ProtoField.new("Request Date", "tadawul.saudiexchange.xstream.tip.v1.23.requestdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.request_from_date = ProtoField.new("Request From Date", "tadawul.saudiexchange.xstream.tip.v1.23.requestfromdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.request_type = ProtoField.new("Request Type", "tadawul.saudiexchange.xstream.tip.v1.23.requesttype", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.round_lot = ProtoField.new("Round Lot", "tadawul.saudiexchange.xstream.tip.v1.23.roundlot", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rtwas = ProtoField.new("RTWAS", "tadawul.saudiexchange.xstream.tip.v1.23.rtwas", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.scope = ProtoField.new("Scope", "tadawul.saudiexchange.xstream.tip.v1.23.scope", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sector_gics_code = ProtoField.new("Sector Gics Code", "tadawul.saudiexchange.xstream.tip.v1.23.sectorgicscode", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sector_id = ProtoField.new("Sector Id", "tadawul.saudiexchange.xstream.tip.v1.23.sectorid", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.security_group_id = ProtoField.new("Security Group Id", "tadawul.saudiexchange.xstream.tip.v1.23.securitygroupid", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sequence_number = ProtoField.new("Sequence Number", "tadawul.saudiexchange.xstream.tip.v1.23.sequencenumber", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.series = ProtoField.new("Series", "tadawul.saudiexchange.xstream.tip.v1.23.series", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.settlement_amount = ProtoField.new("Settlement Amount", "tadawul.saudiexchange.xstream.tip.v1.23.settlementamount", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.settlement_date = ProtoField.new("Settlement Date", "tadawul.saudiexchange.xstream.tip.v1.23.settlementdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.settlement_price = ProtoField.new("Settlement Price", "tadawul.saudiexchange.xstream.tip.v1.23.settlementprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.settlement_price_type = ProtoField.new("Settlement Price Type", "tadawul.saudiexchange.xstream.tip.v1.23.settlementpricetype", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.settlement_type = ProtoField.new("Settlement Type", "tadawul.saudiexchange.xstream.tip.v1.23.settlementtype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.share_capital = ProtoField.new("Share Capital", "tadawul.saudiexchange.xstream.tip.v1.23.sharecapital", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.shares_listed = ProtoField.new("Shares Listed", "tadawul.saudiexchange.xstream.tip.v1.23.shareslisted", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.short_sell_allowed = ProtoField.new("Short Sell Allowed", "tadawul.saudiexchange.xstream.tip.v1.23.shortsellallowed", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.simple_yield = ProtoField.new("Simple Yield", "tadawul.saudiexchange.xstream.tip.v1.23.simpleyield", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.source_id = ProtoField.new("Source Id", "tadawul.saudiexchange.xstream.tip.v1.23.sourceid", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.source_system = ProtoField.new("Source System", "tadawul.saudiexchange.xstream.tip.v1.23.sourcesystem", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.start_date = ProtoField.new("Start Date", "tadawul.saudiexchange.xstream.tip.v1.23.startdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "tadawul.saudiexchange.xstream.tip.v1.23.startsequencenumber", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.start_value = ProtoField.new("Start Value", "tadawul.saudiexchange.xstream.tip.v1.23.startvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.start_value12_month = ProtoField.new("Start Value12 Month", "tadawul.saudiexchange.xstream.tip.v1.23.startvalue12month", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.start_value_year = ProtoField.new("Start Value Year", "tadawul.saudiexchange.xstream.tip.v1.23.startvalueyear", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.static_reference_price = ProtoField.new("Static Reference Price", "tadawul.saudiexchange.xstream.tip.v1.23.staticreferenceprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.static_reference_price_lower_limit = ProtoField.new("Static Reference Price Lower Limit", "tadawul.saudiexchange.xstream.tip.v1.23.staticreferencepricelowerlimit", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.static_reference_price_upper_limit = ProtoField.new("Static Reference Price Upper Limit", "tadawul.saudiexchange.xstream.tip.v1.23.staticreferencepriceupperlimit", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.stop_codes = ProtoField.new("Stop Codes", "tadawul.saudiexchange.xstream.tip.v1.23.stopcodes", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.strike_price = ProtoField.new("Strike Price", "tadawul.saudiexchange.xstream.tip.v1.23.strikeprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sukuk_type = ProtoField.new("Sukuk Type", "tadawul.saudiexchange.xstream.tip.v1.23.sukuktype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.susp_resume = ProtoField.new("Susp Resume", "tadawul.saudiexchange.xstream.tip.v1.23.suspresume", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.symbol = ProtoField.new("Symbol", "tadawul.saudiexchange.xstream.tip.v1.23.symbol", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sys_date = ProtoField.new("Sys Date", "tadawul.saudiexchange.xstream.tip.v1.23.sysdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sys_time = ProtoField.new("Sys Time", "tadawul.saudiexchange.xstream.tip.v1.23.systime", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sys_time_offset = ProtoField.new("Sys Time Offset", "tadawul.saudiexchange.xstream.tip.v1.23.systimeoffset", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.table_entry_type = ProtoField.new("Table Entry Type", "tadawul.saudiexchange.xstream.tip.v1.23.tableentrytype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tax_value = ProtoField.new("Tax Value", "tadawul.saudiexchange.xstream.tip.v1.23.taxvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tax_year = ProtoField.new("Tax Year", "tadawul.saudiexchange.xstream.tip.v1.23.taxyear", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.text = ProtoField.new("Text", "tadawul.saudiexchange.xstream.tip.v1.23.text", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.text_fragments = ProtoField.new("Text Fragments", "tadawul.saudiexchange.xstream.tip.v1.23.textfragments", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.text_length = ProtoField.new("Text Length", "tadawul.saudiexchange.xstream.tip.v1.23.textlength", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.time_exec = ProtoField.new("Time Exec", "tadawul.saudiexchange.xstream.tip.v1.23.timeexec", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.time_exec_us = ProtoField.new("Time Exec Us", "tadawul.saudiexchange.xstream.tip.v1.23.timeexecus", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.time_offset_utc = ProtoField.new("Time Offset UTC", "tadawul.saudiexchange.xstream.tip.v1.23.timeoffsetutc", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.time_offset_utc_targin = ProtoField.new("Time Offset UTC Targin", "tadawul.saudiexchange.xstream.tip.v1.23.timeoffsetutctargin", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.timestamp_agreement = ProtoField.new("Timestamp Agreement", "tadawul.saudiexchange.xstream.tip.v1.23.timestampagreement", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.timestamp_cancel = ProtoField.new("Timestamp Cancel", "tadawul.saudiexchange.xstream.tip.v1.23.timestampcancel", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.timestamp_dissemination = ProtoField.new("Timestamp Dissemination", "tadawul.saudiexchange.xstream.tip.v1.23.timestampdissemination", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.timestamp_insert = ProtoField.new("Timestamp Insert", "tadawul.saudiexchange.xstream.tip.v1.23.timestampinsert", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.timestamp_update = ProtoField.new("Timestamp Update", "tadawul.saudiexchange.xstream.tip.v1.23.timestampupdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.title = ProtoField.new("Title", "tadawul.saudiexchange.xstream.tip.v1.23.title", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnoa = ProtoField.new("TNOA", "tadawul.saudiexchange.xstream.tip.v1.23.tnoa", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnoa_ask = ProtoField.new("TNOA Ask", "tadawul.saudiexchange.xstream.tip.v1.23.tnoaask", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnoa_bid = ProtoField.new("TNOA Bid", "tadawul.saudiexchange.xstream.tip.v1.23.tnoabid", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnob = ProtoField.new("TNOB", "tadawul.saudiexchange.xstream.tip.v1.23.tnob", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnob_ask = ProtoField.new("TNOB Ask", "tadawul.saudiexchange.xstream.tip.v1.23.tnobask", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnob_bid = ProtoField.new("TNOB Bid", "tadawul.saudiexchange.xstream.tip.v1.23.tnobbid", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.total_issue = ProtoField.new("Total Issue", "tadawul.saudiexchange.xstream.tip.v1.23.totalissue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.total_order_coverage = ProtoField.new("Total Order Coverage", "tadawul.saudiexchange.xstream.tip.v1.23.totalordercoverage", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.total_traded = ProtoField.new("Total Traded", "tadawul.saudiexchange.xstream.tip.v1.23.totaltraded", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.total_volume_ask = ProtoField.new("Total Volume Ask", "tadawul.saudiexchange.xstream.tip.v1.23.totalvolumeask", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.total_volume_bid = ProtoField.new("Total Volume Bid", "tadawul.saudiexchange.xstream.tip.v1.23.totalvolumebid", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_buyer = ProtoField.new("Trade Buyer", "tadawul.saudiexchange.xstream.tip.v1.23.tradebuyer", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_number = ProtoField.new("Trade Number", "tadawul.saudiexchange.xstream.tip.v1.23.tradenumber", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_report_type = ProtoField.new("Trade Report Type", "tadawul.saudiexchange.xstream.tip.v1.23.tradereporttype", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_seller = ProtoField.new("Trade Seller", "tadawul.saudiexchange.xstream.tip.v1.23.tradeseller", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_type = ProtoField.new("Trade Type", "tadawul.saudiexchange.xstream.tip.v1.23.tradetype", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_updates_average = ProtoField.new("Trade Updates Average", "tadawul.saudiexchange.xstream.tip.v1.23.tradeupdatesaverage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_updates_high_low = ProtoField.new("Trade Updates High Low", "tadawul.saudiexchange.xstream.tip.v1.23.tradeupdateshighlow", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_updates_last_paid = ProtoField.new("Trade Updates Last Paid", "tadawul.saudiexchange.xstream.tip.v1.23.tradeupdateslastpaid", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_updates_turnover = ProtoField.new("Trade Updates Turnover", "tadawul.saudiexchange.xstream.tip.v1.23.tradeupdatesturnover", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.traded_price = ProtoField.new("Traded Price", "tadawul.saudiexchange.xstream.tip.v1.23.tradedprice", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.traded_quantity = ProtoField.new("Traded Quantity", "tadawul.saudiexchange.xstream.tip.v1.23.tradedquantity", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.traded_through_date = ProtoField.new("Traded Through Date", "tadawul.saudiexchange.xstream.tip.v1.23.tradedthroughdate", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.traded_yield = ProtoField.new("Traded Yield", "tadawul.saudiexchange.xstream.tip.v1.23.tradedyield", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trading_currency = ProtoField.new("Trading Currency", "tadawul.saudiexchange.xstream.tip.v1.23.tradingcurrency", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.turnover_calculation_enabled = ProtoField.new("Turnover Calculation Enabled", "tadawul.saudiexchange.xstream.tip.v1.23.turnovercalculationenabled", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_ask_value = ProtoField.new("TVOA Ask Value", "tadawul.saudiexchange.xstream.tip.v1.23.tvoaaskvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_ask_volume = ProtoField.new("TVOA Ask Volume", "tadawul.saudiexchange.xstream.tip.v1.23.tvoaaskvolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_bid_value = ProtoField.new("TVOA Bid Value", "tadawul.saudiexchange.xstream.tip.v1.23.tvoabidvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_bid_volume = ProtoField.new("TVOA Bid Volume", "tadawul.saudiexchange.xstream.tip.v1.23.tvoabidvolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_value = ProtoField.new("TVOA Value", "tadawul.saudiexchange.xstream.tip.v1.23.tvoavalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_volume = ProtoField.new("TVOA Volume", "tadawul.saudiexchange.xstream.tip.v1.23.tvoavolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_ask_value = ProtoField.new("TVOB Ask Value", "tadawul.saudiexchange.xstream.tip.v1.23.tvobaskvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_ask_volume = ProtoField.new("TVOB Ask Volume", "tadawul.saudiexchange.xstream.tip.v1.23.tvobaskvolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_bid_value = ProtoField.new("TVOB Bid Value", "tadawul.saudiexchange.xstream.tip.v1.23.tvobbidvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_bid_volume = ProtoField.new("TVOB Bid Volume", "tadawul.saudiexchange.xstream.tip.v1.23.tvobbidvolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_value = ProtoField.new("TVOB Value", "tadawul.saudiexchange.xstream.tip.v1.23.tvobvalue", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_volume = ProtoField.new("TVOB Volume", "tadawul.saudiexchange.xstream.tip.v1.23.tvobvolume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvwaq = ProtoField.new("TVWAQ", "tadawul.saudiexchange.xstream.tip.v1.23.tvwaq", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.twab_ask = ProtoField.new("TWAB Ask", "tadawul.saudiexchange.xstream.tip.v1.23.twabask", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.twab_bid = ProtoField.new("TWAB Bid", "tadawul.saudiexchange.xstream.tip.v1.23.twabbid", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.twap = ProtoField.new("TWAP", "tadawul.saudiexchange.xstream.tip.v1.23.twap", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.twas = ProtoField.new("TWAS", "tadawul.saudiexchange.xstream.tip.v1.23.twas", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.unchanged_bids = ProtoField.new("Unchanged Bids", "tadawul.saudiexchange.xstream.tip.v1.23.unchangedbids", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.unchanged_paid = ProtoField.new("Unchanged Paid", "tadawul.saudiexchange.xstream.tip.v1.23.unchangedpaid", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.underlying_id = ProtoField.new("Underlying Id", "tadawul.saudiexchange.xstream.tip.v1.23.underlyingid", ftypes.UINT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.underlying_instrument_type = ProtoField.new("Underlying Instrument Type", "tadawul.saudiexchange.xstream.tip.v1.23.underlyinginstrumenttype", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.units_outstanding = ProtoField.new("Units Outstanding", "tadawul.saudiexchange.xstream.tip.v1.23.unitsoutstanding", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.update_code = ProtoField.new("Update Code", "tadawul.saudiexchange.xstream.tip.v1.23.updatecode", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.urgency = ProtoField.new("Urgency", "tadawul.saudiexchange.xstream.tip.v1.23.urgency", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.url = ProtoField.new("URL", "tadawul.saudiexchange.xstream.tip.v1.23.url", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.user_id = ProtoField.new("User Id", "tadawul.saudiexchange.xstream.tip.v1.23.userid", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.value_currency = ProtoField.new("Value Currency", "tadawul.saudiexchange.xstream.tip.v1.23.valuecurrency", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.value_ratio = ProtoField.new("Value Ratio", "tadawul.saudiexchange.xstream.tip.v1.23.valueratio", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.volume = ProtoField.new("Volume", "tadawul.saudiexchange.xstream.tip.v1.23.volume", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.volume_dimension = ProtoField.new("Volume Dimension", "tadawul.saudiexchange.xstream.tip.v1.23.volumedimension", ftypes.INT64)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.voting_power = ProtoField.new("Voting Power", "tadawul.saudiexchange.xstream.tip.v1.23.votingpower", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xml_data_exists = ProtoField.new("XML Data Exists", "tadawul.saudiexchange.xstream.tip.v1.23.xmldataexists", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.yearly_coupon_frequence = ProtoField.new("Yearly Coupon Frequence", "tadawul.saudiexchange.xstream.tip.v1.23.yearlycouponfrequence", ftypes.DOUBLE)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_level = ProtoField.new("Level", "tadawul.saudiexchange.xstream.tip.v1.23.tiplevel", ftypes.UINT32)

-- Tadawul SaudiExchange XStream Tip 1.23 Message Fields
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_bond_message = ProtoField.new("Basic Data Bond Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdatabondmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_cash_flow_message = ProtoField.new("Basic Data Cash Flow Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdatacashflowmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_derivative_message = ProtoField.new("Basic Data Derivative Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdataderivativemessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_exchange_message = ProtoField.new("Basic Data Exchange Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdataexchangemessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_index_member_message = ProtoField.new("Basic Data Index Member Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdataindexmembermessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_index_message = ProtoField.new("Basic Data Index Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdataindexmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_issuer_message = ProtoField.new("Basic Data Issuer Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdataissuermessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_list_member_message = ProtoField.new("Basic Data List Member Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdatalistmembermessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_list_message = ProtoField.new("Basic Data List Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdatalistmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_market_message = ProtoField.new("Basic Data Market Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdatamarketmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_request_message = ProtoField.new("Basic Data Request Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdatarequestmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_right_message = ProtoField.new("Basic Data Right Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdatarightmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_share_message = ProtoField.new("Basic Data Share Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdatasharemessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_table_entry_message = ProtoField.new("Basic Data Table Entry Message", "tadawul.saudiexchange.xstream.tip.v1.23.basicdatatableentrymessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.end_of_stream_message = ProtoField.new("End Of Stream Message", "tadawul.saudiexchange.xstream.tip.v1.23.endofstreammessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.general_reply_message = ProtoField.new("General Reply Message", "tadawul.saudiexchange.xstream.tip.v1.23.generalreplymessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "tadawul.saudiexchange.xstream.tip.v1.23.heartbeatmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_summary_message = ProtoField.new("Index Summary Message", "tadawul.saudiexchange.xstream.tip.v1.23.indexsummarymessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_update_message = ProtoField.new("Index Update Message", "tadawul.saudiexchange.xstream.tip.v1.23.indexupdatemessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.indicative_opening_message = ProtoField.new("Indicative Opening Message", "tadawul.saudiexchange.xstream.tip.v1.23.indicativeopeningmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.logoff_message = ProtoField.new("Logoff Message", "tadawul.saudiexchange.xstream.tip.v1.23.logoffmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.logon_message = ProtoField.new("Logon Message", "tadawul.saudiexchange.xstream.tip.v1.23.logonmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_state_message = ProtoField.new("Market State Message", "tadawul.saudiexchange.xstream.tip.v1.23.marketstatemessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.news_message = ProtoField.new("News Message", "tadawul.saudiexchange.xstream.tip.v1.23.newsmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.order_depth_snapshot_message = ProtoField.new("Order Depth Snapshot Message", "tadawul.saudiexchange.xstream.tip.v1.23.orderdepthsnapshotmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_message = ProtoField.new("Orderbook Message", "tadawul.saudiexchange.xstream.tip.v1.23.orderbookmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_reference_price_message = ProtoField.new("Orderbook Reference Price Message", "tadawul.saudiexchange.xstream.tip.v1.23.orderbookreferencepricemessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_state_message = ProtoField.new("Orderbook State Message", "tadawul.saudiexchange.xstream.tip.v1.23.orderbookstatemessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_summary_message = ProtoField.new("Orderbook Summary Message", "tadawul.saudiexchange.xstream.tip.v1.23.orderbooksummarymessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.periodic_indicators_message = ProtoField.new("Periodic Indicators Message", "tadawul.saudiexchange.xstream.tip.v1.23.periodicindicatorsmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.realtime_request_message = ProtoField.new("Realtime Request Message", "tadawul.saudiexchange.xstream.tip.v1.23.realtimerequestmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_halt_message = ProtoField.new("Trade Halt Message", "tadawul.saudiexchange.xstream.tip.v1.23.tradehaltmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_message = ProtoField.new("Trade Message", "tadawul.saudiexchange.xstream.tip.v1.23.trademessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_statistics_message = ProtoField.new("Trade Statistics Message", "tadawul.saudiexchange.xstream.tip.v1.23.tradestatisticsmessage", ftypes.STRING)
omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.turnover_list_update_message = ProtoField.new("Turnover List Update Message", "tadawul.saudiexchange.xstream.tip.v1.23.turnoverlistupdatemessage", ftypes.STRING)

-- Tadawul SaudiExchange XStream Tip 1.23 Expert Info
tadawul_saudiexchange_xstream_tip_v1_23.experts = {}
tadawul_saudiexchange_xstream_tip_v1_23.experts.unknown_message = ProtoExpert.new("tadawul.saudiexchange.xstream.tip.v1.23.unknownmessage", "Unknown tip message type", expert.group.UNDECODED, expert.severity.WARN)
tadawul_saudiexchange_xstream_tip_v1_23.experts.unknown_tag = ProtoExpert.new("tadawul.saudiexchange.xstream.tip.v1.23.unknowntag", "Unknown tip tag, skipped as the specification requires", expert.group.UNDECODED, expert.severity.NOTE)
tadawul_saudiexchange_xstream_tip_v1_23.experts.unexpected_tag = ProtoExpert.new("tadawul.saudiexchange.xstream.tip.v1.23.unexpectedtag", "Tip tag the message does not carry", expert.group.PROTOCOL, expert.severity.NOTE)
tadawul_saudiexchange_xstream_tip_v1_23.experts.missing_tag = ProtoExpert.new("tadawul.saudiexchange.xstream.tip.v1.23.missingtag", "Mandatory tip tag missing", expert.group.MALFORMED, expert.severity.WARN)
tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value = ProtoExpert.new("tadawul.saudiexchange.xstream.tip.v1.23.invalidvalue", "Tip value does not read as its type", expert.group.MALFORMED, expert.severity.WARN)
omi_tadawul_saudiexchange_xstream_tip_v1_23.experts = { tadawul_saudiexchange_xstream_tip_v1_23.experts.unknown_message, tadawul_saudiexchange_xstream_tip_v1_23.experts.unknown_tag, tadawul_saudiexchange_xstream_tip_v1_23.experts.unexpected_tag, tadawul_saudiexchange_xstream_tip_v1_23.experts.missing_tag, tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value }

-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Tadawul SaudiExchange XStream Tip 1.23 Element Dissection Options
show.structs = true
show.headers = true
show.session_messages = true

-- Register Tadawul SaudiExchange XStream Tip 1.23 Show Options
omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")

-- Handle changed preferences
function omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs_changed()

  -- Check if preferences have changed
  if show.headers ~= omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.show_headers then
    show.headers = omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.show_headers
  end
  if show.session_messages ~= omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.show_session_messages then
    show.session_messages = omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.show_session_messages
  end
  if show.structs ~= omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.show_structs then
    show.structs = omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.show_structs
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
-- Tip Functions
-----------------------------------------------------------------------

-- Tokens of a tip message: offset and length of each ';' terminated token, a '\' escaping the byte after it
tadawul_saudiexchange_xstream_tip_v1_23.tip_tokens = function(buffer, offset, size)
  local text = buffer(offset, size):raw()
  local tokens = {}
  local start = 1
  local index = 1
  while index <= #text do
    local byte = text:byte(index)
    if byte == 92 then
      index = index + 2
    elseif byte == 59 then
      if index > start then
        tokens[#tokens + 1] = { offset = offset + start - 1, length = index - start }
      end
      index = index + 1
      start = index
    else
      index = index + 1
    end
  end
  if start <= #text then
    tokens[#tokens + 1] = { offset = offset + start - 1, length = #text - start + 1 }
  end
  return tokens
end

-- Text of a value with its '\' escapes removed
tadawul_saudiexchange_xstream_tip_v1_23.tip_text = function(range)
  return (range:string():gsub("\\(.)", "%1"))
end

-- Tag code of a token: upper case letters then one lower case letter
tadawul_saudiexchange_xstream_tip_v1_23.tip_code = function(buffer, token)
  return buffer(token.offset, token.length):string():match("^%u*%l")
end


-----------------------------------------------------------------------
-- Tip Tags
-----------------------------------------------------------------------

-- Abbreviated Name (SNm): String
-- Name of instrument.
tadawul_saudiexchange_xstream_tip_v1_23.abbreviated_name = {}

-- Display: Abbreviated Name
tadawul_saudiexchange_xstream_tip_v1_23.abbreviated_name.display = function(value)
  return "Abbreviated Name: "..value
end

-- Dissect: Abbreviated Name
tadawul_saudiexchange_xstream_tip_v1_23.abbreviated_name.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.abbreviated_name.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.abbreviated_name, range, text, display)
  return item, text
end

-- Accrued Interest (AIn): Float
-- Specifies the accrued interest as percentage.
tadawul_saudiexchange_xstream_tip_v1_23.accrued_interest = {}

-- Display: Accrued Interest
tadawul_saudiexchange_xstream_tip_v1_23.accrued_interest.display = function(value)
  return "Accrued Interest: "..value
end

-- Dissect: Accrued Interest
tadawul_saudiexchange_xstream_tip_v1_23.accrued_interest.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Accrued Interest: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.accrued_interest.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.accrued_interest, range, value, display)
  return item, text
end

-- Accrued Interest Amount (AIa): Float
-- Accrued interest amount.
tadawul_saudiexchange_xstream_tip_v1_23.accrued_interest_amount = {}

-- Display: Accrued Interest Amount
tadawul_saudiexchange_xstream_tip_v1_23.accrued_interest_amount.display = function(value)
  return "Accrued Interest Amount: "..value
end

-- Dissect: Accrued Interest Amount
tadawul_saudiexchange_xstream_tip_v1_23.accrued_interest_amount.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Accrued Interest Amount: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.accrued_interest_amount.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.accrued_interest_amount, range, value, display)
  return item, text
end

-- Accumulated Turnover (At): Float
-- Accumulated turnover.
tadawul_saudiexchange_xstream_tip_v1_23.accumulated_turnover = {}

-- Display: Accumulated Turnover
tadawul_saudiexchange_xstream_tip_v1_23.accumulated_turnover.display = function(value)
  return "Accumulated Turnover: "..value
end

-- Dissect: Accumulated Turnover
tadawul_saudiexchange_xstream_tip_v1_23.accumulated_turnover.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Accumulated Turnover: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.accumulated_turnover.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.accumulated_turnover, range, value, display)
  return item, text
end

-- Accumulated Volume (Aq): Float
-- Accumulated volume.
tadawul_saudiexchange_xstream_tip_v1_23.accumulated_volume = {}

-- Display: Accumulated Volume
tadawul_saudiexchange_xstream_tip_v1_23.accumulated_volume.display = function(value)
  return "Accumulated Volume: "..value
end

-- Dissect: Accumulated Volume
tadawul_saudiexchange_xstream_tip_v1_23.accumulated_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Accumulated Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.accumulated_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.accumulated_volume, range, value, display)
  return item, text
end

-- Adjusted Closing Price (ACp): Float
-- Adjusted closing price of yesterday's trading.
tadawul_saudiexchange_xstream_tip_v1_23.adjusted_closing_price = {}

-- Display: Adjusted Closing Price
tadawul_saudiexchange_xstream_tip_v1_23.adjusted_closing_price.display = function(value)
  return "Adjusted Closing Price: "..value
end

-- Dissect: Adjusted Closing Price
tadawul_saudiexchange_xstream_tip_v1_23.adjusted_closing_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Adjusted Closing Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.adjusted_closing_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.adjusted_closing_price, range, value, display)
  return item, text
end

-- Amount (Am): Float
-- Cash flow amount expressed as percentage of nominal amount.
tadawul_saudiexchange_xstream_tip_v1_23.amount = {}

-- Display: Amount
tadawul_saudiexchange_xstream_tip_v1_23.amount.display = function(value)
  return "Amount: "..value
end

-- Dissect: Amount
tadawul_saudiexchange_xstream_tip_v1_23.amount.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Amount: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.amount.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.amount, range, value, display)
  return item, text
end

-- Ask Level Deleted (LDs): Integer
-- Level number n ask side has been deleted. This field can appear more than once in the same message.
tadawul_saudiexchange_xstream_tip_v1_23.ask_level_deleted = {}

-- Display: Ask Level Deleted
tadawul_saudiexchange_xstream_tip_v1_23.ask_level_deleted.display = function(value)
  return "Ask Level Deleted: "..value
end

-- Dissect: Ask Level Deleted
tadawul_saudiexchange_xstream_tip_v1_23.ask_level_deleted.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Level Deleted: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ask_level_deleted.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_level_deleted, range, value, display)
  return item, text
end

-- Ask Order Coverage (OCa): Float
-- Percentage of period time when the tradable security has had ask prices.
tadawul_saudiexchange_xstream_tip_v1_23.ask_order_coverage = {}

-- Display: Ask Order Coverage
tadawul_saudiexchange_xstream_tip_v1_23.ask_order_coverage.display = function(value)
  return "Ask Order Coverage: "..value
end

-- Dissect: Ask Order Coverage
tadawul_saudiexchange_xstream_tip_v1_23.ask_order_coverage.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Order Coverage: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ask_order_coverage.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_order_coverage, range, value, display)
  return item, text
end

-- Ask Orders At Level (Na): Iinteger
-- Number of ask orders at this level. This field can appear more than once in the same message.
tadawul_saudiexchange_xstream_tip_v1_23.ask_orders_at_level = {}

-- Display: Ask Orders At Level
tadawul_saudiexchange_xstream_tip_v1_23.ask_orders_at_level.display = function(value, level)
  return "Ask Orders At Level ["..level.."]: "..value
end

-- Dissect: Ask Orders At Level
tadawul_saudiexchange_xstream_tip_v1_23.ask_orders_at_level.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local level, rest = text:match("^(%d+):(.*)$")
  if level == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Orders At Level: indexed value without a level: "..text)
    return
  end
  text = rest
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Orders At Level: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ask_orders_at_level.display(text, level)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_orders_at_level, range, value, display)
  tree.add(item, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_level, range, tonumber(level))
  return item, text
end

-- Ask Price At Level (a): Ifloat
-- Ask price at this level. This field can appear more than once in the same message.
tadawul_saudiexchange_xstream_tip_v1_23.ask_price_at_level = {}

-- Display: Ask Price At Level
tadawul_saudiexchange_xstream_tip_v1_23.ask_price_at_level.display = function(value, level)
  return "Ask Price At Level ["..level.."]: "..value
end

-- Dissect: Ask Price At Level
tadawul_saudiexchange_xstream_tip_v1_23.ask_price_at_level.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local level, rest = text:match("^(%d+):(.*)$")
  if level == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Price At Level: indexed value without a level: "..text)
    return
  end
  text = rest
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Price At Level: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ask_price_at_level.display(text, level)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_price_at_level, range, value, display)
  tree.add(item, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_level, range, tonumber(level))
  return item, text
end

-- Ask Price At Level1 (APl): Float
-- Ask price at level
tadawul_saudiexchange_xstream_tip_v1_23.ask_price_at_level1 = {}

-- Display: Ask Price At Level1
tadawul_saudiexchange_xstream_tip_v1_23.ask_price_at_level1.display = function(value)
  return "Ask Price At Level1: "..value
end

-- Dissect: Ask Price At Level1
tadawul_saudiexchange_xstream_tip_v1_23.ask_price_at_level1.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Price At Level1: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ask_price_at_level1.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_price_at_level1, range, value, display)
  return item, text
end

-- Ask Volume At Level (Va): Ifloat
-- Ask volume at this level. This field can appear more than once in the same message.
tadawul_saudiexchange_xstream_tip_v1_23.ask_volume_at_level = {}

-- Display: Ask Volume At Level
tadawul_saudiexchange_xstream_tip_v1_23.ask_volume_at_level.display = function(value, level)
  return "Ask Volume At Level ["..level.."]: "..value
end

-- Dissect: Ask Volume At Level
tadawul_saudiexchange_xstream_tip_v1_23.ask_volume_at_level.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local level, rest = text:match("^(%d+):(.*)$")
  if level == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Volume At Level: indexed value without a level: "..text)
    return
  end
  text = rest
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Volume At Level: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ask_volume_at_level.display(text, level)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_volume_at_level, range, value, display)
  tree.add(item, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_level, range, tonumber(level))
  return item, text
end

-- Ask Volume At Level1 (VAl): Float
-- Ask volume at level 1.
tadawul_saudiexchange_xstream_tip_v1_23.ask_volume_at_level1 = {}

-- Display: Ask Volume At Level1
tadawul_saudiexchange_xstream_tip_v1_23.ask_volume_at_level1.display = function(value)
  return "Ask Volume At Level1: "..value
end

-- Dissect: Ask Volume At Level1
tadawul_saudiexchange_xstream_tip_v1_23.ask_volume_at_level1.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Volume At Level1: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ask_volume_at_level1.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_volume_at_level1, range, value, display)
  return item, text
end

-- Ask Yield At Level (Ya): Ifloat
-- Ask yield at this level. This field can appear more than once in the same message.
tadawul_saudiexchange_xstream_tip_v1_23.ask_yield_at_level = {}

-- Display: Ask Yield At Level
tadawul_saudiexchange_xstream_tip_v1_23.ask_yield_at_level.display = function(value, level)
  return "Ask Yield At Level ["..level.."]: "..value
end

-- Dissect: Ask Yield At Level
tadawul_saudiexchange_xstream_tip_v1_23.ask_yield_at_level.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local level, rest = text:match("^(%d+):(.*)$")
  if level == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Yield At Level: indexed value without a level: "..text)
    return
  end
  text = rest
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Yield At Level: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ask_yield_at_level.display(text, level)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_yield_at_level, range, value, display)
  tree.add(item, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_level, range, tonumber(level))
  return item, text
end

-- Ask Yield At Level1 (AYa): Float
-- Ask yield at level 1.
tadawul_saudiexchange_xstream_tip_v1_23.ask_yield_at_level1 = {}

-- Display: Ask Yield At Level1
tadawul_saudiexchange_xstream_tip_v1_23.ask_yield_at_level1.display = function(value)
  return "Ask Yield At Level1: "..value
end

-- Dissect: Ask Yield At Level1
tadawul_saudiexchange_xstream_tip_v1_23.ask_yield_at_level1.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Ask Yield At Level1: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ask_yield_at_level1.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ask_yield_at_level1, range, value, display)
  return item, text
end

-- Average Price (Pa): Float
-- Average price. Average in X-stream TIP is always volume weighted average if not stated otherwise.
tadawul_saudiexchange_xstream_tip_v1_23.average_price = {}

-- Display: Average Price
tadawul_saudiexchange_xstream_tip_v1_23.average_price.display = function(value)
  return "Average Price: "..value
end

-- Dissect: Average Price
tadawul_saudiexchange_xstream_tip_v1_23.average_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Average Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.average_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.average_price, range, value, display)
  return item, text
end

-- Average Volume (Av): Float
-- Intra-day average volume.
tadawul_saudiexchange_xstream_tip_v1_23.average_volume = {}

-- Display: Average Volume
tadawul_saudiexchange_xstream_tip_v1_23.average_volume.display = function(value)
  return "Average Volume: "..value
end

-- Dissect: Average Volume
tadawul_saudiexchange_xstream_tip_v1_23.average_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Average Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.average_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.average_volume, range, value, display)
  return item, text
end

-- Average Yield (Yv): Float
-- Average yield. Average in X-stream TIP is always volume wieghted average if not stated otherwise.
tadawul_saudiexchange_xstream_tip_v1_23.average_yield = {}

-- Display: Average Yield
tadawul_saudiexchange_xstream_tip_v1_23.average_yield.display = function(value)
  return "Average Yield: "..value
end

-- Dissect: Average Yield
tadawul_saudiexchange_xstream_tip_v1_23.average_yield.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Average Yield: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.average_yield.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.average_yield, range, value, display)
  return item, text
end

-- BAI All (BAa): Float
-- Time weighted bid/ask indicator on all price levels.
tadawul_saudiexchange_xstream_tip_v1_23.bai_all = {}

-- Display: BAI All
tadawul_saudiexchange_xstream_tip_v1_23.bai_all.display = function(value)
  return "BAI All: "..value
end

-- Dissect: BAI All
tadawul_saudiexchange_xstream_tip_v1_23.bai_all.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "BAI All: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bai_all.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bai_all, range, value, display)
  return item, text
end

-- BAI Best (BAb): Float
-- Time weighted bid/ask indicator on best price level.
tadawul_saudiexchange_xstream_tip_v1_23.bai_best = {}

-- Display: BAI Best
tadawul_saudiexchange_xstream_tip_v1_23.bai_best.display = function(value)
  return "BAI Best: "..value
end

-- Dissect: BAI Best
tadawul_saudiexchange_xstream_tip_v1_23.bai_best.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "BAI Best: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bai_best.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bai_best, range, value, display)
  return item, text
end

-- Base Currency (CUb): String
-- The currency in the divisor (cross curency rates)
tadawul_saudiexchange_xstream_tip_v1_23.base_currency = {}

-- Display: Base Currency
tadawul_saudiexchange_xstream_tip_v1_23.base_currency.display = function(value)
  return "Base Currency: "..value
end

-- Dissect: Base Currency
tadawul_saudiexchange_xstream_tip_v1_23.base_currency.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.base_currency.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.base_currency, range, text, display)
  return item, text
end

-- Base Ratio (BRa): Integer
-- Ratio for base currency. If base ratio is one then the currency fixing will be compared to one unit of the currency in question. Hence if the base currency is USD and the value currency is SEK and both ratios are 1, the currencies can be compared 1:1. It could be the case that a currency is given in the 1:1000, 1:100 etc to another currency.
tadawul_saudiexchange_xstream_tip_v1_23.base_ratio = {}

-- Display: Base Ratio
tadawul_saudiexchange_xstream_tip_v1_23.base_ratio.display = function(value)
  return "Base Ratio: "..value
end

-- Dissect: Base Ratio
tadawul_saudiexchange_xstream_tip_v1_23.base_ratio.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Base Ratio: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.base_ratio.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.base_ratio, range, value, display)
  return item, text
end

-- BEVWAP Ask (BWs): Float
-- Best execution time and volume weigthed average price on ask side.
tadawul_saudiexchange_xstream_tip_v1_23.bevwap_ask = {}

-- Display: BEVWAP Ask
tadawul_saudiexchange_xstream_tip_v1_23.bevwap_ask.display = function(value)
  return "BEVWAP Ask: "..value
end

-- Dissect: BEVWAP Ask
tadawul_saudiexchange_xstream_tip_v1_23.bevwap_ask.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "BEVWAP Ask: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bevwap_ask.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bevwap_ask, range, value, display)
  return item, text
end

-- BEVWAP Bid (BWb): Float
-- Best execution time and volume weigthed average price on bid side.
tadawul_saudiexchange_xstream_tip_v1_23.bevwap_bid = {}

-- Display: BEVWAP Bid
tadawul_saudiexchange_xstream_tip_v1_23.bevwap_bid.display = function(value)
  return "BEVWAP Bid: "..value
end

-- Dissect: BEVWAP Bid
tadawul_saudiexchange_xstream_tip_v1_23.bevwap_bid.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "BEVWAP Bid: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bevwap_bid.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bevwap_bid, range, value, display)
  return item, text
end

-- Bic Code (BIc): String
-- BIC code.
tadawul_saudiexchange_xstream_tip_v1_23.bic_code = {}

-- Display: Bic Code
tadawul_saudiexchange_xstream_tip_v1_23.bic_code.display = function(value)
  return "Bic Code: "..value
end

-- Dissect: Bic Code
tadawul_saudiexchange_xstream_tip_v1_23.bic_code.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bic_code.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bic_code, range, text, display)
  return item, text
end

-- Bid Level Deleted (LDb): Integer
-- Level number n bid side has been deleted. This field can appear more than once in the same message.
tadawul_saudiexchange_xstream_tip_v1_23.bid_level_deleted = {}

-- Display: Bid Level Deleted
tadawul_saudiexchange_xstream_tip_v1_23.bid_level_deleted.display = function(value)
  return "Bid Level Deleted: "..value
end

-- Dissect: Bid Level Deleted
tadawul_saudiexchange_xstream_tip_v1_23.bid_level_deleted.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Level Deleted: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_level_deleted.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_level_deleted, range, value, display)
  return item, text
end

-- Bid Order Coverage (OCb): Float
-- Percentage of period time when the tradable security has had bid prices.
tadawul_saudiexchange_xstream_tip_v1_23.bid_order_coverage = {}

-- Display: Bid Order Coverage
tadawul_saudiexchange_xstream_tip_v1_23.bid_order_coverage.display = function(value)
  return "Bid Order Coverage: "..value
end

-- Dissect: Bid Order Coverage
tadawul_saudiexchange_xstream_tip_v1_23.bid_order_coverage.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Order Coverage: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_order_coverage.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_order_coverage, range, value, display)
  return item, text
end

-- Bid Orders At Level (Nb): Iinteger
-- Number of bid order at this level. This field can appear more than once in the same message.
tadawul_saudiexchange_xstream_tip_v1_23.bid_orders_at_level = {}

-- Display: Bid Orders At Level
tadawul_saudiexchange_xstream_tip_v1_23.bid_orders_at_level.display = function(value, level)
  return "Bid Orders At Level ["..level.."]: "..value
end

-- Dissect: Bid Orders At Level
tadawul_saudiexchange_xstream_tip_v1_23.bid_orders_at_level.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local level, rest = text:match("^(%d+):(.*)$")
  if level == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Orders At Level: indexed value without a level: "..text)
    return
  end
  text = rest
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Orders At Level: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_orders_at_level.display(text, level)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_orders_at_level, range, value, display)
  tree.add(item, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_level, range, tonumber(level))
  return item, text
end

-- Bid Price At Level (b): Ifloat
-- Bid price at a specific level. This field can appear more than once in the same message.
tadawul_saudiexchange_xstream_tip_v1_23.bid_price_at_level = {}

-- Display: Bid Price At Level
tadawul_saudiexchange_xstream_tip_v1_23.bid_price_at_level.display = function(value, level)
  return "Bid Price At Level ["..level.."]: "..value
end

-- Dissect: Bid Price At Level
tadawul_saudiexchange_xstream_tip_v1_23.bid_price_at_level.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local level, rest = text:match("^(%d+):(.*)$")
  if level == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Price At Level: indexed value without a level: "..text)
    return
  end
  text = rest
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Price At Level: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_price_at_level.display(text, level)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_price_at_level, range, value, display)
  tree.add(item, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_level, range, tonumber(level))
  return item, text
end

-- Bid Price At Level1 (BPr): Float
-- Bid price at level
tadawul_saudiexchange_xstream_tip_v1_23.bid_price_at_level1 = {}

-- Display: Bid Price At Level1
tadawul_saudiexchange_xstream_tip_v1_23.bid_price_at_level1.display = function(value)
  return "Bid Price At Level1: "..value
end

-- Dissect: Bid Price At Level1
tadawul_saudiexchange_xstream_tip_v1_23.bid_price_at_level1.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Price At Level1: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_price_at_level1.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_price_at_level1, range, value, display)
  return item, text
end

-- Bid Price Diff (d): Float
-- Best bid price (level 1) change compared to previous trading day’s best bid at close.
tadawul_saudiexchange_xstream_tip_v1_23.bid_price_diff = {}

-- Display: Bid Price Diff
tadawul_saudiexchange_xstream_tip_v1_23.bid_price_diff.display = function(value)
  return "Bid Price Diff: "..value
end

-- Dissect: Bid Price Diff
tadawul_saudiexchange_xstream_tip_v1_23.bid_price_diff.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Price Diff: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_price_diff.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_price_diff, range, value, display)
  return item, text
end

-- Bid Volume At Level (Vb): Ifloat
-- Bid volume at this level. This field can appear more than once in the same message.
tadawul_saudiexchange_xstream_tip_v1_23.bid_volume_at_level = {}

-- Display: Bid Volume At Level
tadawul_saudiexchange_xstream_tip_v1_23.bid_volume_at_level.display = function(value, level)
  return "Bid Volume At Level ["..level.."]: "..value
end

-- Dissect: Bid Volume At Level
tadawul_saudiexchange_xstream_tip_v1_23.bid_volume_at_level.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local level, rest = text:match("^(%d+):(.*)$")
  if level == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Volume At Level: indexed value without a level: "..text)
    return
  end
  text = rest
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Volume At Level: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_volume_at_level.display(text, level)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_volume_at_level, range, value, display)
  tree.add(item, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_level, range, tonumber(level))
  return item, text
end

-- Bid Volume At Level1 (VBl): Float
-- Bid volume at level 1.
tadawul_saudiexchange_xstream_tip_v1_23.bid_volume_at_level1 = {}

-- Display: Bid Volume At Level1
tadawul_saudiexchange_xstream_tip_v1_23.bid_volume_at_level1.display = function(value)
  return "Bid Volume At Level1: "..value
end

-- Dissect: Bid Volume At Level1
tadawul_saudiexchange_xstream_tip_v1_23.bid_volume_at_level1.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Volume At Level1: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_volume_at_level1.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_volume_at_level1, range, value, display)
  return item, text
end

-- Bid Yield At Level (Yb): Ifloat
-- Bid yield at this level. This field can appear more than once in the same message.
tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_at_level = {}

-- Display: Bid Yield At Level
tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_at_level.display = function(value, level)
  return "Bid Yield At Level ["..level.."]: "..value
end

-- Dissect: Bid Yield At Level
tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_at_level.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local level, rest = text:match("^(%d+):(.*)$")
  if level == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Yield At Level: indexed value without a level: "..text)
    return
  end
  text = rest
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Yield At Level: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_at_level.display(text, level)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_yield_at_level, range, value, display)
  tree.add(item, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_level, range, tonumber(level))
  return item, text
end

-- Bid Yield At Level1 (BYl): Float
-- Bid yield at level one.
tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_at_level1 = {}

-- Display: Bid Yield At Level1
tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_at_level1.display = function(value)
  return "Bid Yield At Level1: "..value
end

-- Dissect: Bid Yield At Level1
tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_at_level1.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Yield At Level1: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_at_level1.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_yield_at_level1, range, value, display)
  return item, text
end

-- Bid Yield Diff (BYd): Float
-- Best bid yield (level 1) change since previous trading day.
tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_diff = {}

-- Display: Bid Yield Diff
tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_diff.display = function(value)
  return "Bid Yield Diff: "..value
end

-- Dissect: Bid Yield Diff
tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_diff.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bid Yield Diff: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_diff.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bid_yield_diff, range, value, display)
  return item, text
end

-- Block Id (BLi): Integer
-- The block id field, starting with 1 for every new disclosure, acts as a sequence number for the split disclosure and is incremented for each block of data.
tadawul_saudiexchange_xstream_tip_v1_23.block_id = {}

-- Display: Block Id
tadawul_saudiexchange_xstream_tip_v1_23.block_id.display = function(value)
  return "Block Id: "..value
end

-- Dissect: Block Id
tadawul_saudiexchange_xstream_tip_v1_23.block_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Block Id: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.block_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.block_id, range, value, display)
  return item, text
end

-- Bond Type (BTy): BondType
-- Tradable subtype. Only 1 Ordinary is applicable.
tadawul_saudiexchange_xstream_tip_v1_23.bond_type = {}

-- Display: Bond Type
tadawul_saudiexchange_xstream_tip_v1_23.bond_type.display = function(value)
  if value == "1" then
    return "Bond Type: ".."Ordinary (1)"
  end
  if value == "2" then
    return "Bond Type: ".."Premium (2)"
  end
  if value == "3" then
    return "Bond Type: ".."Index Linked (3)"
  end
  if value == "4" then
    return "Bond Type: ".."Convertible (4)"
  end
  return "Bond Type: ".."Unknown ("..value..")"
end

-- Dissect: Bond Type
tadawul_saudiexchange_xstream_tip_v1_23.bond_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Bond Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.bond_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.bond_type, range, value, display)
  return item, text
end

-- Book Ratio (Br): Float
-- Price-to-book ratio.
tadawul_saudiexchange_xstream_tip_v1_23.book_ratio = {}

-- Display: Book Ratio
tadawul_saudiexchange_xstream_tip_v1_23.book_ratio.display = function(value)
  return "Book Ratio: "..value
end

-- Dissect: Book Ratio
tadawul_saudiexchange_xstream_tip_v1_23.book_ratio.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Book Ratio: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.book_ratio.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.book_ratio, range, value, display)
  return item, text
end

-- Buy Or Sell (BSEl): Char
-- Designates if the issuing participant is buying or selling. Non issuing participants must place orders on the opposite side. B = Buy, S = Sell.
tadawul_saudiexchange_xstream_tip_v1_23.buy_or_sell = {}

-- Display: Buy Or Sell
tadawul_saudiexchange_xstream_tip_v1_23.buy_or_sell.display = function(value)
  return "Buy Or Sell: "..value
end

-- Dissect: Buy Or Sell
tadawul_saudiexchange_xstream_tip_v1_23.buy_or_sell.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.buy_or_sell.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.buy_or_sell, range, text, display)
  return item, text
end

-- Calc Convention (Cc): BondCalcConvention
-- Specifies the calculation convention for OMXS listed bonds. Only 2 ISMA is valid for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.calc_convention = {}

-- Display: Calc Convention
tadawul_saudiexchange_xstream_tip_v1_23.calc_convention.display = function(value)
  if value == "1" then
    return "Calc Convention: ".."Swedish (1)"
  end
  if value == "2" then
    return "Calc Convention: ".."ISMA (2)"
  end
  if value == "4" then
    return "Calc Convention: ".."Swedish Treasury Bills (4)"
  end
  if value == "5" then
    return "Calc Convention: ".."Norweigan (5)"
  end
  return "Calc Convention: ".."Unknown ("..value..")"
end

-- Dissect: Calc Convention
tadawul_saudiexchange_xstream_tip_v1_23.calc_convention.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Calc Convention: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.calc_convention.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.calc_convention, range, value, display)
  return item, text
end

-- Calc Price From Rate (CPFr): YesNo
-- Specifies whether the system is to calculate the price from a given interest rate or the other way around - yield from clean price. Possible only for fixed rate instruments without changes in the payment dates.
tadawul_saudiexchange_xstream_tip_v1_23.calc_price_from_rate = {}

-- Display: Calc Price From Rate
tadawul_saudiexchange_xstream_tip_v1_23.calc_price_from_rate.display = function(value)
  if value == "Y" then
    return "Calc Price From Rate: ".."Yes (Y)"
  end
  if value == "N" then
    return "Calc Price From Rate: ".."No (N)"
  end
  return "Calc Price From Rate: "..value
end

-- Dissect: Calc Price From Rate
tadawul_saudiexchange_xstream_tip_v1_23.calc_price_from_rate.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.calc_price_from_rate.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.calc_price_from_rate, range, text, display)
  return item, text
end

-- Calc Source (CSRc): CalcSource
-- Calculation source.
tadawul_saudiexchange_xstream_tip_v1_23.calc_source = {}

-- Display: Calc Source
tadawul_saudiexchange_xstream_tip_v1_23.calc_source.display = function(value)
  if value == "1" then
    return "Calc Source: ".."Reuters (1)"
  end
  if value == "2" then
    return "Calc Source: ".."WM (2)"
  end
  if value == "3" then
    return "Calc Source: ".."Fixed (3)"
  end
  if value == "4" then
    return "Calc Source: ".."Other (4)"
  end
  return "Calc Source: ".."Unknown ("..value..")"
end

-- Dissect: Calc Source
tadawul_saudiexchange_xstream_tip_v1_23.calc_source.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Calc Source: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.calc_source.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.calc_source, range, value, display)
  return item, text
end

-- Calculation Method (TYm): CalculationMethod
-- Calculation method used.
tadawul_saudiexchange_xstream_tip_v1_23.calculation_method = {}

-- Display: Calculation Method
tadawul_saudiexchange_xstream_tip_v1_23.calculation_method.display = function(value)
  if value == "1" then
    return "Calculation Method: ".."Share Real (1)"
  end
  if value == "2" then
    return "Calculation Method: ".."Clean Price Index (2)"
  end
  if value == "3" then
    return "Calculation Method: ".."Settlement Price Index (3)"
  end
  return "Calculation Method: ".."Unknown ("..value..")"
end

-- Dissect: Calculation Method
tadawul_saudiexchange_xstream_tip_v1_23.calculation_method.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Calculation Method: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.calculation_method.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.calculation_method, range, value, display)
  return item, text
end

-- Calculation Type (TYc): CalculationType
-- Calculation type.
tadawul_saudiexchange_xstream_tip_v1_23.calculation_type = {}

-- Display: Calculation Type
tadawul_saudiexchange_xstream_tip_v1_23.calculation_type.display = function(value)
  if value == "1" then
    return "Calculation Type: ".."Realtime (1)"
  end
  if value == "2" then
    return "Calculation Type: ".."Batch (2)"
  end
  return "Calculation Type: ".."Unknown ("..value..")"
end

-- Dissect: Calculation Type
tadawul_saudiexchange_xstream_tip_v1_23.calculation_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Calculation Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.calculation_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.calculation_type, range, value, display)
  return item, text
end

-- Cash Component (CCo): Float
-- Cash component.
tadawul_saudiexchange_xstream_tip_v1_23.cash_component = {}

-- Display: Cash Component
tadawul_saudiexchange_xstream_tip_v1_23.cash_component.display = function(value)
  return "Cash Component: "..value
end

-- Dissect: Cash Component
tadawul_saudiexchange_xstream_tip_v1_23.cash_component.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Cash Component: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.cash_component.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.cash_component, range, value, display)
  return item, text
end

-- CFI Code (CFIc): String
-- CFI code of the instrument confirming to ISO 10962 standard
tadawul_saudiexchange_xstream_tip_v1_23.cfi_code = {}

-- Display: CFI Code
tadawul_saudiexchange_xstream_tip_v1_23.cfi_code.display = function(value)
  return "CFI Code: "..value
end

-- Dissect: CFI Code
tadawul_saudiexchange_xstream_tip_v1_23.cfi_code.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.cfi_code.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.cfi_code, range, text, display)
  return item, text
end

-- Character Code (CHc): String
-- The character encoding of the disclosure document.
tadawul_saudiexchange_xstream_tip_v1_23.character_code = {}

-- Display: Character Code
tadawul_saudiexchange_xstream_tip_v1_23.character_code.display = function(value)
  return "Character Code: "..value
end

-- Dissect: Character Code
tadawul_saudiexchange_xstream_tip_v1_23.character_code.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.character_code.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.character_code, range, text, display)
  return item, text
end

-- CI Ask (CIa): Float
-- Time weighted ask side competition indicator.
tadawul_saudiexchange_xstream_tip_v1_23.ci_ask = {}

-- Display: CI Ask
tadawul_saudiexchange_xstream_tip_v1_23.ci_ask.display = function(value)
  return "CI Ask: "..value
end

-- Dissect: CI Ask
tadawul_saudiexchange_xstream_tip_v1_23.ci_ask.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "CI Ask: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ci_ask.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ci_ask, range, value, display)
  return item, text
end

-- CI Bid (CIb): Float
-- Time weighted bid side competition indicator.
tadawul_saudiexchange_xstream_tip_v1_23.ci_bid = {}

-- Display: CI Bid
tadawul_saudiexchange_xstream_tip_v1_23.ci_bid.display = function(value)
  return "CI Bid: "..value
end

-- Dissect: CI Bid
tadawul_saudiexchange_xstream_tip_v1_23.ci_bid.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "CI Bid: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ci_bid.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ci_bid, range, value, display)
  return item, text
end

-- Code Level (CDLv): Integer
-- The level, in the sector hiearchy, at which this sector is located. If the ParentId is specified, code level will be one higher than the code level specified for the parent sector. Otherwise it will be '1'.
tadawul_saudiexchange_xstream_tip_v1_23.code_level = {}

-- Display: Code Level
tadawul_saudiexchange_xstream_tip_v1_23.code_level.display = function(value)
  return "Code Level: "..value
end

-- Dissect: Code Level
tadawul_saudiexchange_xstream_tip_v1_23.code_level.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Code Level: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.code_level.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.code_level, range, value, display)
  return item, text
end

-- Contract Size (CSz): Float
-- States the number of underlying shares in a contract for derivatives based on shares. For other derivatives the field states the nominal amount (measured in the ISO-VALUTACODE that the contract has been issued in). For Saxess instruments contract size is usually <= 1 for warrants, >=1 for options.
tadawul_saudiexchange_xstream_tip_v1_23.contract_size = {}

-- Display: Contract Size
tadawul_saudiexchange_xstream_tip_v1_23.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
tadawul_saudiexchange_xstream_tip_v1_23.contract_size.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Contract Size: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.contract_size.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.contract_size, range, value, display)
  return item, text
end

-- Conversion Price (CVp): Float
-- Conversion price. Related to convertible bonds, currently not applicable for Tadawul, will be added in later delivery.
tadawul_saudiexchange_xstream_tip_v1_23.conversion_price = {}

-- Display: Conversion Price
tadawul_saudiexchange_xstream_tip_v1_23.conversion_price.display = function(value)
  return "Conversion Price: "..value
end

-- Dissect: Conversion Price
tadawul_saudiexchange_xstream_tip_v1_23.conversion_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Conversion Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.conversion_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.conversion_price, range, value, display)
  return item, text
end

-- Correction Factor (Cf): Float
-- Correction factor at split, emissions etc. Previous closing values should be multiplied by this value in order to get continous statistics.
tadawul_saudiexchange_xstream_tip_v1_23.correction_factor = {}

-- Display: Correction Factor
tadawul_saudiexchange_xstream_tip_v1_23.correction_factor.display = function(value)
  return "Correction Factor: "..value
end

-- Dissect: Correction Factor
tadawul_saudiexchange_xstream_tip_v1_23.correction_factor.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Correction Factor: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.correction_factor.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.correction_factor, range, value, display)
  return item, text
end

-- Country (CNy): String
-- Country code.
tadawul_saudiexchange_xstream_tip_v1_23.country = {}

-- Display: Country
tadawul_saudiexchange_xstream_tip_v1_23.country.display = function(value)
  return "Country: "..value
end

-- Dissect: Country
tadawul_saudiexchange_xstream_tip_v1_23.country.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.country.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.country, range, text, display)
  return item, text
end

-- Coupon Frequency (CFq): Float
-- Specifies the number of coupons per year.
tadawul_saudiexchange_xstream_tip_v1_23.coupon_frequency = {}

-- Display: Coupon Frequency
tadawul_saudiexchange_xstream_tip_v1_23.coupon_frequency.display = function(value)
  return "Coupon Frequency: "..value
end

-- Dissect: Coupon Frequency
tadawul_saudiexchange_xstream_tip_v1_23.coupon_frequency.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Coupon Frequency: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.coupon_frequency.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.coupon_frequency, range, value, display)
  return item, text
end

-- Coupon Rate (RCp): Float
-- Coupon rate.
tadawul_saudiexchange_xstream_tip_v1_23.coupon_rate = {}

-- Display: Coupon Rate
tadawul_saudiexchange_xstream_tip_v1_23.coupon_rate.display = function(value)
  return "Coupon Rate: "..value
end

-- Dissect: Coupon Rate
tadawul_saudiexchange_xstream_tip_v1_23.coupon_rate.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Coupon Rate: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.coupon_rate.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.coupon_rate, range, value, display)
  return item, text
end

-- Coupon Record Date (CRd): Date
-- The date when the clearing institute determines which holder is to receive the coupon payout. This date is normally a number of days before the coupon date which has impact on the pricing of bonds.
tadawul_saudiexchange_xstream_tip_v1_23.coupon_record_date = {}

-- Display: Coupon Record Date
tadawul_saudiexchange_xstream_tip_v1_23.coupon_record_date.display = function(value)
  if #value == 8 then
    return "Coupon Record Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Coupon Record Date: "..value
end

-- Dissect: Coupon Record Date
tadawul_saudiexchange_xstream_tip_v1_23.coupon_record_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.coupon_record_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.coupon_record_date, range, text, display)
  return item, text
end

-- Cross Rate (FXRt): Float
-- Conversion cross rate between currencies.
tadawul_saudiexchange_xstream_tip_v1_23.cross_rate = {}

-- Display: Cross Rate
tadawul_saudiexchange_xstream_tip_v1_23.cross_rate.display = function(value)
  return "Cross Rate: "..value
end

-- Dissect: Cross Rate
tadawul_saudiexchange_xstream_tip_v1_23.cross_rate.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Cross Rate: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.cross_rate.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.cross_rate, range, value, display)
  return item, text
end

-- Currency Converted Closing Price (CCCp): Floatlist
-- List of currency converted closing price. Each entry in the list represents the order book's closing price converted into the currency found in the same entry in the CurrencyList
tadawul_saudiexchange_xstream_tip_v1_23.currency_converted_closing_price = {}

-- Display: Currency Converted Closing Price
tadawul_saudiexchange_xstream_tip_v1_23.currency_converted_closing_price.display = function(value)
  return "Currency Converted Closing Price: "..value
end

-- Dissect: Currency Converted Closing Price
tadawul_saudiexchange_xstream_tip_v1_23.currency_converted_closing_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.currency_converted_closing_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.currency_converted_closing_price, range, text, display)
  return item, text
end

-- Currency Converted Market Cap (CCMc): Floatlist
-- List of currency converted market cap. Each entry in the list represents the order book's market cap converted into the currency found in the same entry in the CurrencyList
tadawul_saudiexchange_xstream_tip_v1_23.currency_converted_market_cap = {}

-- Display: Currency Converted Market Cap
tadawul_saudiexchange_xstream_tip_v1_23.currency_converted_market_cap.display = function(value)
  return "Currency Converted Market Cap: "..value
end

-- Dissect: Currency Converted Market Cap
tadawul_saudiexchange_xstream_tip_v1_23.currency_converted_market_cap.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.currency_converted_market_cap.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.currency_converted_market_cap, range, text, display)
  return item, text
end

-- Currency List (CLi): Stringlist
-- List of currencies other than the order book's trading currency in which the closing price and/or market cap are converted into.
tadawul_saudiexchange_xstream_tip_v1_23.currency_list = {}

-- Display: Currency List
tadawul_saudiexchange_xstream_tip_v1_23.currency_list.display = function(value)
  return "Currency List: "..value
end

-- Dissect: Currency List
tadawul_saudiexchange_xstream_tip_v1_23.currency_list.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.currency_list.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.currency_list, range, text, display)
  return item, text
end

-- Current Adjusted Value (CAv): Float
-- Current adjusted value.
tadawul_saudiexchange_xstream_tip_v1_23.current_adjusted_value = {}

-- Display: Current Adjusted Value
tadawul_saudiexchange_xstream_tip_v1_23.current_adjusted_value.display = function(value)
  return "Current Adjusted Value: "..value
end

-- Dissect: Current Adjusted Value
tadawul_saudiexchange_xstream_tip_v1_23.current_adjusted_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Current Adjusted Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.current_adjusted_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.current_adjusted_value, range, value, display)
  return item, text
end

-- Current Value (Vc): Float
-- Current value.
tadawul_saudiexchange_xstream_tip_v1_23.current_value = {}

-- Display: Current Value
tadawul_saudiexchange_xstream_tip_v1_23.current_value.display = function(value)
  return "Current Value: "..value
end

-- Dissect: Current Value
tadawul_saudiexchange_xstream_tip_v1_23.current_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Current Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.current_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.current_value, range, value, display)
  return item, text
end

-- Date (Dt): Date
-- Date.
tadawul_saudiexchange_xstream_tip_v1_23.date = {}

-- Display: Date
tadawul_saudiexchange_xstream_tip_v1_23.date.display = function(value)
  if #value == 8 then
    return "Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Date: "..value
end

-- Dissect: Date
tadawul_saudiexchange_xstream_tip_v1_23.date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.date, range, text, display)
  return item, text
end

-- Date Exec (Dx): Date
-- If this tag is present, TimeExec refers to this date.
tadawul_saudiexchange_xstream_tip_v1_23.date_exec = {}

-- Display: Date Exec
tadawul_saudiexchange_xstream_tip_v1_23.date_exec.display = function(value)
  if #value == 8 then
    return "Date Exec: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Date Exec: "..value
end

-- Dissect: Date Exec
tadawul_saudiexchange_xstream_tip_v1_23.date_exec.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.date_exec.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.date_exec, range, text, display)
  return item, text
end

-- Date Of Issue (DIs): Date
-- Date of issue.
tadawul_saudiexchange_xstream_tip_v1_23.date_of_issue = {}

-- Display: Date Of Issue
tadawul_saudiexchange_xstream_tip_v1_23.date_of_issue.display = function(value)
  if #value == 8 then
    return "Date Of Issue: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Date Of Issue: "..value
end

-- Dissect: Date Of Issue
tadawul_saudiexchange_xstream_tip_v1_23.date_of_issue.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.date_of_issue.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.date_of_issue, range, text, display)
  return item, text
end

-- Day Count Method (DCm): DayCountMethod
-- Day count method for interest rate calculation. Only ACT_360 (3), 30_360 (7) and 30E3_360 (8) are applicable.
tadawul_saudiexchange_xstream_tip_v1_23.day_count_method = {}

-- Display: Day Count Method
tadawul_saudiexchange_xstream_tip_v1_23.day_count_method.display = function(value)
  if value == "1" then
    return "Day Count Method: ".."Thirty E 360 (1)"
  end
  if value == "2" then
    return "Day Count Method: ".."Thirty U 360 (2)"
  end
  if value == "3" then
    return "Day Count Method: ".."ACT_360 (3)"
  end
  if value == "4" then
    return "Day Count Method: ".."ACT_365 (4)"
  end
  if value == "5" then
    return "Day Count Method: ".."ACT_ACT (5)"
  end
  if value == "6" then
    return "Day Count Method: ".."ACT_PER (6)"
  end
  if value == "7" then
    return "Day Count Method: ".."Thirty 360 ICMA (7)"
  end
  if value == "8" then
    return "Day Count Method: ".."Thirty E3 360 (8)"
  end
  return "Day Count Method: ".."Unknown ("..value..")"
end

-- Dissect: Day Count Method
tadawul_saudiexchange_xstream_tip_v1_23.day_count_method.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Day Count Method: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.day_count_method.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.day_count_method, range, value, display)
  return item, text
end

-- Days In First Period (DFp): Integer
-- Specifies the number of days in first coupon period.
tadawul_saudiexchange_xstream_tip_v1_23.days_in_first_period = {}

-- Display: Days In First Period
tadawul_saudiexchange_xstream_tip_v1_23.days_in_first_period.display = function(value)
  return "Days In First Period: "..value
end

-- Dissect: Days In First Period
tadawul_saudiexchange_xstream_tip_v1_23.days_in_first_period.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Days In First Period: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.days_in_first_period.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.days_in_first_period, range, value, display)
  return item, text
end

-- Days In Odd Period (DIOp): Integer
-- Specifies the number of days in odd period. Normally 0.
tadawul_saudiexchange_xstream_tip_v1_23.days_in_odd_period = {}

-- Display: Days In Odd Period
tadawul_saudiexchange_xstream_tip_v1_23.days_in_odd_period.display = function(value)
  return "Days In Odd Period: "..value
end

-- Dissect: Days In Odd Period
tadawul_saudiexchange_xstream_tip_v1_23.days_in_odd_period.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Days In Odd Period: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.days_in_odd_period.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.days_in_odd_period, range, value, display)
  return item, text
end

-- Days To First Cash Flow (DFc): Integer
-- Specifies the number of days to first cash flow.
tadawul_saudiexchange_xstream_tip_v1_23.days_to_first_cash_flow = {}

-- Display: Days To First Cash Flow
tadawul_saudiexchange_xstream_tip_v1_23.days_to_first_cash_flow.display = function(value)
  return "Days To First Cash Flow: "..value
end

-- Dissect: Days To First Cash Flow
tadawul_saudiexchange_xstream_tip_v1_23.days_to_first_cash_flow.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Days To First Cash Flow: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.days_to_first_cash_flow.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.days_to_first_cash_flow, range, value, display)
  return item, text
end

-- Days To Odd (DTo): Integer
-- Specifies the number of days to odd coupon. Normally 0.
tadawul_saudiexchange_xstream_tip_v1_23.days_to_odd = {}

-- Display: Days To Odd
tadawul_saudiexchange_xstream_tip_v1_23.days_to_odd.display = function(value)
  return "Days To Odd: "..value
end

-- Dissect: Days To Odd
tadawul_saudiexchange_xstream_tip_v1_23.days_to_odd.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Days To Odd: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.days_to_odd.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.days_to_odd, range, value, display)
  return item, text
end

-- Derivative Type (DTy): DerivativeType
-- Tradable subtype
tadawul_saudiexchange_xstream_tip_v1_23.derivative_type = {}

-- Display: Derivative Type
tadawul_saudiexchange_xstream_tip_v1_23.derivative_type.display = function(value)
  if value == "1" then
    return "Derivative Type: ".."Option (1)"
  end
  if value == "2" then
    return "Derivative Type: ".."Future (2)"
  end
  if value == "3" then
    return "Derivative Type: ".."Forward (3)"
  end
  if value == "4" then
    return "Derivative Type: ".."Warrant (4)"
  end
  if value == "5" then
    return "Derivative Type: ".."Subscription Option (5)"
  end
  if value == "6" then
    return "Derivative Type: ".."FRA (6)"
  end
  if value == "7" then
    return "Derivative Type: ".."SWAP (7)"
  end
  if value == "8" then
    return "Derivative Type: ".."Stock Lending (8)"
  end
  if value == "9" then
    return "Derivative Type: ".."Misc Derivative (9)"
  end
  return "Derivative Type: ".."Unknown ("..value..")"
end

-- Dissect: Derivative Type
tadawul_saudiexchange_xstream_tip_v1_23.derivative_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Derivative Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.derivative_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.derivative_type, range, value, display)
  return item, text
end

-- Diff12 Mon Nom (DMn): Float
-- Nominal change since 12 months back.
tadawul_saudiexchange_xstream_tip_v1_23.diff12_mon_nom = {}

-- Display: Diff12 Mon Nom
tadawul_saudiexchange_xstream_tip_v1_23.diff12_mon_nom.display = function(value)
  return "Diff12 Mon Nom: "..value
end

-- Dissect: Diff12 Mon Nom
tadawul_saudiexchange_xstream_tip_v1_23.diff12_mon_nom.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Diff12 Mon Nom: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.diff12_mon_nom.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff12_mon_nom, range, value, display)
  return item, text
end

-- Diff12 Mon Per (Dm): Float
-- Change, in percent, since 12 months back.
tadawul_saudiexchange_xstream_tip_v1_23.diff12_mon_per = {}

-- Display: Diff12 Mon Per
tadawul_saudiexchange_xstream_tip_v1_23.diff12_mon_per.display = function(value)
  return "Diff12 Mon Per: "..value
end

-- Dissect: Diff12 Mon Per
tadawul_saudiexchange_xstream_tip_v1_23.diff12_mon_per.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Diff12 Mon Per: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.diff12_mon_per.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff12_mon_per, range, value, display)
  return item, text
end

-- Diff Day Nom (DDn): Float
-- Nominal change since previous day.
tadawul_saudiexchange_xstream_tip_v1_23.diff_day_nom = {}

-- Display: Diff Day Nom
tadawul_saudiexchange_xstream_tip_v1_23.diff_day_nom.display = function(value)
  return "Diff Day Nom: "..value
end

-- Dissect: Diff Day Nom
tadawul_saudiexchange_xstream_tip_v1_23.diff_day_nom.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Diff Day Nom: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.diff_day_nom.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_day_nom, range, value, display)
  return item, text
end

-- Diff Day Per (Dd): Float
-- Change, in percent, since previous day.
tadawul_saudiexchange_xstream_tip_v1_23.diff_day_per = {}

-- Display: Diff Day Per
tadawul_saudiexchange_xstream_tip_v1_23.diff_day_per.display = function(value)
  return "Diff Day Per: "..value
end

-- Dissect: Diff Day Per
tadawul_saudiexchange_xstream_tip_v1_23.diff_day_per.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Diff Day Per: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.diff_day_per.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_day_per, range, value, display)
  return item, text
end

-- Diff Last Price (Pd): Float
-- Difference between last traded price (or, in OrderbookSummary, the official closing price) and reference price.
tadawul_saudiexchange_xstream_tip_v1_23.diff_last_price = {}

-- Display: Diff Last Price
tadawul_saudiexchange_xstream_tip_v1_23.diff_last_price.display = function(value)
  return "Diff Last Price: "..value
end

-- Dissect: Diff Last Price
tadawul_saudiexchange_xstream_tip_v1_23.diff_last_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Diff Last Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.diff_last_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_last_price, range, value, display)
  return item, text
end

-- Diff Last Price Percent (PLp): Float
-- Difference between last traded price and reference price as percentage.
tadawul_saudiexchange_xstream_tip_v1_23.diff_last_price_percent = {}

-- Display: Diff Last Price Percent
tadawul_saudiexchange_xstream_tip_v1_23.diff_last_price_percent.display = function(value)
  return "Diff Last Price Percent: "..value
end

-- Dissect: Diff Last Price Percent
tadawul_saudiexchange_xstream_tip_v1_23.diff_last_price_percent.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Diff Last Price Percent: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.diff_last_price_percent.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_last_price_percent, range, value, display)
  return item, text
end

-- Diff Last Yield (Yd): Float
-- Change of paid yield since last close.
tadawul_saudiexchange_xstream_tip_v1_23.diff_last_yield = {}

-- Display: Diff Last Yield
tadawul_saudiexchange_xstream_tip_v1_23.diff_last_yield.display = function(value)
  return "Diff Last Yield: "..value
end

-- Dissect: Diff Last Yield
tadawul_saudiexchange_xstream_tip_v1_23.diff_last_yield.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Diff Last Yield: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.diff_last_yield.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_last_yield, range, value, display)
  return item, text
end

-- Diff Year Nom (DYn): Float
-- Nominal change since the beginning of the year.
tadawul_saudiexchange_xstream_tip_v1_23.diff_year_nom = {}

-- Display: Diff Year Nom
tadawul_saudiexchange_xstream_tip_v1_23.diff_year_nom.display = function(value)
  return "Diff Year Nom: "..value
end

-- Dissect: Diff Year Nom
tadawul_saudiexchange_xstream_tip_v1_23.diff_year_nom.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Diff Year Nom: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.diff_year_nom.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_year_nom, range, value, display)
  return item, text
end

-- Diff Year Per (Dy): Float
-- Change, in percent, since the beginning of the year
tadawul_saudiexchange_xstream_tip_v1_23.diff_year_per = {}

-- Display: Diff Year Per
tadawul_saudiexchange_xstream_tip_v1_23.diff_year_per.display = function(value)
  return "Diff Year Per: "..value
end

-- Dissect: Diff Year Per
tadawul_saudiexchange_xstream_tip_v1_23.diff_year_per.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Diff Year Per: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.diff_year_per.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.diff_year_per, range, value, display)
  return item, text
end

-- Disclosure Id (DSId): String
-- The identifier of the disclosure. Example. 87902.
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_id = {}

-- Display: Disclosure Id
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_id.display = function(value)
  return "Disclosure Id: "..value
end

-- Dissect: Disclosure Id
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.disclosure_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.disclosure_id, range, text, display)
  return item, text
end

-- Disclosure Text (DDIs): String
-- The disclosure text dissiminated. Note that for this field the text length includes escape characters.
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_text = {}

-- Display: Disclosure Text
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_text.display = function(value)
  return "Disclosure Text: "..value
end

-- Dissect: Disclosure Text
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_text.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.disclosure_text.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.disclosure_text, range, text, display)
  return item, text
end

-- Disclosure Type (DIt): Integer
-- Numerical identifier of the disclosure type. Each CDS source has its own value range.
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_type = {}

-- Display: Disclosure Type
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_type.display = function(value)
  return "Disclosure Type: "..value
end

-- Dissect: Disclosure Type
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Disclosure Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.disclosure_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.disclosure_type, range, value, display)
  return item, text
end

-- Disclosure XML (DXMl): String
-- The XML text dissiminated. Note that for this field the text length includes escape characters.
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_xml = {}

-- Display: Disclosure XML
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_xml.display = function(value)
  return "Disclosure XML: "..value
end

-- Dissect: Disclosure XML
tadawul_saudiexchange_xstream_tip_v1_23.disclosure_xml.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.disclosure_xml.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.disclosure_xml, range, text, display)
  return item, text
end

-- Dividend (DIl): Float
-- Dividend amount.
tadawul_saudiexchange_xstream_tip_v1_23.dividend = {}

-- Display: Dividend
tadawul_saudiexchange_xstream_tip_v1_23.dividend.display = function(value)
  return "Dividend: "..value
end

-- Dissect: Dividend
tadawul_saudiexchange_xstream_tip_v1_23.dividend.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Dividend: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.dividend.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend, range, value, display)
  return item, text
end

-- Dividend Currency (DIc): String
-- Dividend currency.
tadawul_saudiexchange_xstream_tip_v1_23.dividend_currency = {}

-- Display: Dividend Currency
tadawul_saudiexchange_xstream_tip_v1_23.dividend_currency.display = function(value)
  return "Dividend Currency: "..value
end

-- Dissect: Dividend Currency
tadawul_saudiexchange_xstream_tip_v1_23.dividend_currency.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.dividend_currency.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_currency, range, text, display)
  return item, text
end

-- Dividend Date (DId): Date
-- Dividend date. Specifies the effective date of the dividend, when the instrument goes ex-dividend.
tadawul_saudiexchange_xstream_tip_v1_23.dividend_date = {}

-- Display: Dividend Date
tadawul_saudiexchange_xstream_tip_v1_23.dividend_date.display = function(value)
  if #value == 8 then
    return "Dividend Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Dividend Date: "..value
end

-- Dissect: Dividend Date
tadawul_saudiexchange_xstream_tip_v1_23.dividend_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.dividend_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_date, range, text, display)
  return item, text
end

-- Dividend Date Announcement (DTa): Date
-- Date for general meeting when the dividend was decided.
tadawul_saudiexchange_xstream_tip_v1_23.dividend_date_announcement = {}

-- Display: Dividend Date Announcement
tadawul_saudiexchange_xstream_tip_v1_23.dividend_date_announcement.display = function(value)
  if #value == 8 then
    return "Dividend Date Announcement: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Dividend Date Announcement: "..value
end

-- Dissect: Dividend Date Announcement
tadawul_saudiexchange_xstream_tip_v1_23.dividend_date_announcement.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.dividend_date_announcement.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_date_announcement, range, text, display)
  return item, text
end

-- Dividend Date Record (DTr): Date
-- Specifies the record date of the dividend, when the holders of instruments are eligible to receive the dividend.
tadawul_saudiexchange_xstream_tip_v1_23.dividend_date_record = {}

-- Display: Dividend Date Record
tadawul_saudiexchange_xstream_tip_v1_23.dividend_date_record.display = function(value)
  if #value == 8 then
    return "Dividend Date Record: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Dividend Date Record: "..value
end

-- Dissect: Dividend Date Record
tadawul_saudiexchange_xstream_tip_v1_23.dividend_date_record.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.dividend_date_record.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_date_record, range, text, display)
  return item, text
end

-- Dividend From Year (DFy): String
-- Dividend from year.
tadawul_saudiexchange_xstream_tip_v1_23.dividend_from_year = {}

-- Display: Dividend From Year
tadawul_saudiexchange_xstream_tip_v1_23.dividend_from_year.display = function(value)
  return "Dividend From Year: "..value
end

-- Dissect: Dividend From Year
tadawul_saudiexchange_xstream_tip_v1_23.dividend_from_year.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.dividend_from_year.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_from_year, range, text, display)
  return item, text
end

-- Dividend Payment Date (DTp): Date
-- Specifies the payment date of declared dividend, on which scheduled date it is to be paid. Only those shareholders who bought the security before the ex- dividend date receive the dividend on the date of payment (payable date).
tadawul_saudiexchange_xstream_tip_v1_23.dividend_payment_date = {}

-- Display: Dividend Payment Date
tadawul_saudiexchange_xstream_tip_v1_23.dividend_payment_date.display = function(value)
  if #value == 8 then
    return "Dividend Payment Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Dividend Payment Date: "..value
end

-- Dissect: Dividend Payment Date
tadawul_saudiexchange_xstream_tip_v1_23.dividend_payment_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.dividend_payment_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.dividend_payment_date, range, text, display)
  return item, text
end

-- Duration (Du): Float
-- Specifies the duration on a bond index underlying.
tadawul_saudiexchange_xstream_tip_v1_23.duration = {}

-- Display: Duration
tadawul_saudiexchange_xstream_tip_v1_23.duration.display = function(value)
  return "Duration: "..value
end

-- Dissect: Duration
tadawul_saudiexchange_xstream_tip_v1_23.duration.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Duration: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.duration.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.duration, range, value, display)
  return item, text
end

-- Early Late Maturity (ELm): EarlyLate
-- Specifies when the bond matures. Early(E) = first half of the year, late(L) = second half of the year.
tadawul_saudiexchange_xstream_tip_v1_23.early_late_maturity = {}

-- Display: Early Late Maturity
tadawul_saudiexchange_xstream_tip_v1_23.early_late_maturity.display = function(value)
  if value == "E" then
    return "Early Late Maturity: ".."Early (E)"
  end
  if value == "L" then
    return "Early Late Maturity: ".."Late (L)"
  end
  return "Early Late Maturity: ".."Unknown ("..value..")"
end

-- Dissect: Early Late Maturity
tadawul_saudiexchange_xstream_tip_v1_23.early_late_maturity.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.early_late_maturity.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.early_late_maturity, range, text, display)
  return item, text
end

-- End Of Day (EOd): YesNo
-- Set to Yes if the message represents the end of day value.
tadawul_saudiexchange_xstream_tip_v1_23.end_of_day = {}

-- Display: End Of Day
tadawul_saudiexchange_xstream_tip_v1_23.end_of_day.display = function(value)
  if value == "Y" then
    return "End Of Day: ".."Yes (Y)"
  end
  if value == "N" then
    return "End Of Day: ".."No (N)"
  end
  return "End Of Day: "..value
end

-- Dissect: End Of Day
tadawul_saudiexchange_xstream_tip_v1_23.end_of_day.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.end_of_day.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.end_of_day, range, text, display)
  return item, text
end

-- End Sequence Number (En): Integer
-- End sequence number.
tadawul_saudiexchange_xstream_tip_v1_23.end_sequence_number = {}

-- Display: End Sequence Number
tadawul_saudiexchange_xstream_tip_v1_23.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
tadawul_saudiexchange_xstream_tip_v1_23.end_sequence_number.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "End Sequence Number: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.end_sequence_number.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.end_sequence_number, range, value, display)
  return item, text
end

-- Exchange Id (x): Id
-- Refers to the IdCode for the exchange.
tadawul_saudiexchange_xstream_tip_v1_23.exchange_id = {}

-- Display: Exchange Id
tadawul_saudiexchange_xstream_tip_v1_23.exchange_id.display = function(value)
  return "Exchange Id: "..value
end

-- Dissect: Exchange Id
tadawul_saudiexchange_xstream_tip_v1_23.exchange_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Exchange Id: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.exchange_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.exchange_id, range, value, display)
  return item, text
end

-- Exercise Type (DXt): ExerciseType
-- Exercise type
tadawul_saudiexchange_xstream_tip_v1_23.exercise_type = {}

-- Display: Exercise Type
tadawul_saudiexchange_xstream_tip_v1_23.exercise_type.display = function(value)
  if value == "1" then
    return "Exercise Type: ".."European Call (1)"
  end
  if value == "2" then
    return "Exercise Type: ".."European Put (2)"
  end
  if value == "3" then
    return "Exercise Type: ".."American Call (3)"
  end
  if value == "4" then
    return "Exercise Type: ".."American Put (4)"
  end
  if value == "5" then
    return "Exercise Type: ".."Exercise Type Unknown (5)"
  end
  return "Exercise Type: ".."Unknown ("..value..")"
end

-- Dissect: Exercise Type
tadawul_saudiexchange_xstream_tip_v1_23.exercise_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Exercise Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.exercise_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.exercise_type, range, value, display)
  return item, text
end

-- Expected Release Time (EXt): Time
-- Expected release time for stop codes.
tadawul_saudiexchange_xstream_tip_v1_23.expected_release_time = {}

-- Display: Expected Release Time
tadawul_saudiexchange_xstream_tip_v1_23.expected_release_time.display = function(value)
  if #value == 6 then
    return "Expected Release Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Expected Release Time: "..value
end

-- Dissect: Expected Release Time
tadawul_saudiexchange_xstream_tip_v1_23.expected_release_time.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.expected_release_time.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.expected_release_time, range, text, display)
  return item, text
end

-- Face Value (Fv): Float
-- Face value.
tadawul_saudiexchange_xstream_tip_v1_23.face_value = {}

-- Display: Face Value
tadawul_saudiexchange_xstream_tip_v1_23.face_value.display = function(value)
  return "Face Value: "..value
end

-- Dissect: Face Value
tadawul_saudiexchange_xstream_tip_v1_23.face_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Face Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.face_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.face_value, range, value, display)
  return item, text
end

-- First Price (Pf): Float
-- First paid price.
tadawul_saudiexchange_xstream_tip_v1_23.first_price = {}

-- Display: First Price
tadawul_saudiexchange_xstream_tip_v1_23.first_price.display = function(value)
  return "First Price: "..value
end

-- Dissect: First Price
tadawul_saudiexchange_xstream_tip_v1_23.first_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "First Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.first_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.first_price, range, value, display)
  return item, text
end

-- First Value (Vf): Float
-- Index value at first trade with Update Last Price Trade Type.
tadawul_saudiexchange_xstream_tip_v1_23.first_value = {}

-- Display: First Value
tadawul_saudiexchange_xstream_tip_v1_23.first_value.display = function(value)
  return "First Value: "..value
end

-- Dissect: First Value
tadawul_saudiexchange_xstream_tip_v1_23.first_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "First Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.first_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.first_value, range, value, display)
  return item, text
end

-- First Yield (Yf): Float
-- First paid yield.
tadawul_saudiexchange_xstream_tip_v1_23.first_yield = {}

-- Display: First Yield
tadawul_saudiexchange_xstream_tip_v1_23.first_yield.display = function(value)
  return "First Yield: "..value
end

-- Dissect: First Yield
tadawul_saudiexchange_xstream_tip_v1_23.first_yield.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "First Yield: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.first_yield.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.first_yield, range, value, display)
  return item, text
end

-- Fixing (FIx): Boolean
-- Indicates if the object refers to a fixing value (currency or yield).
tadawul_saudiexchange_xstream_tip_v1_23.fixing = {}

-- Display: Fixing
tadawul_saudiexchange_xstream_tip_v1_23.fixing.display = function(value)
  return "Fixing"
end

-- Dissect: Fixing
tadawul_saudiexchange_xstream_tip_v1_23.fixing.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = true
  local display = tadawul_saudiexchange_xstream_tip_v1_23.fixing.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.fixing, range, value, display)
  return item, text
end

-- Fixing Date (FDt): Date
-- Date.
tadawul_saudiexchange_xstream_tip_v1_23.fixing_date = {}

-- Display: Fixing Date
tadawul_saudiexchange_xstream_tip_v1_23.fixing_date.display = function(value)
  if #value == 8 then
    return "Fixing Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Fixing Date: "..value
end

-- Dissect: Fixing Date
tadawul_saudiexchange_xstream_tip_v1_23.fixing_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.fixing_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.fixing_date, range, text, display)
  return item, text
end

-- Forward Settlement Date (FSd): Date
-- Used for FRA (Forward Rate Agreement) loans, futures and forwards. Specifies the fixed (and only) settlement date. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.forward_settlement_date = {}

-- Display: Forward Settlement Date
tadawul_saudiexchange_xstream_tip_v1_23.forward_settlement_date.display = function(value)
  if #value == 8 then
    return "Forward Settlement Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Forward Settlement Date: "..value
end

-- Dissect: Forward Settlement Date
tadawul_saudiexchange_xstream_tip_v1_23.forward_settlement_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.forward_settlement_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.forward_settlement_date, range, text, display)
  return item, text
end

-- Group Source Id (GSi): String
-- Object identifier of the security group in the source system.
tadawul_saudiexchange_xstream_tip_v1_23.group_source_id = {}

-- Display: Group Source Id
tadawul_saudiexchange_xstream_tip_v1_23.group_source_id.display = function(value)
  return "Group Source Id: "..value
end

-- Dissect: Group Source Id
tadawul_saudiexchange_xstream_tip_v1_23.group_source_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.group_source_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.group_source_id, range, text, display)
  return item, text
end

-- Has Amortization (Ha): YesNo
-- Specifies if the bond has amortization. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.has_amortization = {}

-- Display: Has Amortization
tadawul_saudiexchange_xstream_tip_v1_23.has_amortization.display = function(value)
  if value == "Y" then
    return "Has Amortization: ".."Yes (Y)"
  end
  if value == "N" then
    return "Has Amortization: ".."No (N)"
  end
  return "Has Amortization: "..value
end

-- Dissect: Has Amortization
tadawul_saudiexchange_xstream_tip_v1_23.has_amortization.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.has_amortization.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.has_amortization, range, text, display)
  return item, text
end

-- Head Line (NHl): String
-- News headline
tadawul_saudiexchange_xstream_tip_v1_23.head_line = {}

-- Display: Head Line
tadawul_saudiexchange_xstream_tip_v1_23.head_line.display = function(value)
  return "Head Line: "..value
end

-- Dissect: Head Line
tadawul_saudiexchange_xstream_tip_v1_23.head_line.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.head_line.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.head_line, range, text, display)
  return item, text
end

-- High Price (Ph): Float
-- High price.
tadawul_saudiexchange_xstream_tip_v1_23.high_price = {}

-- Display: High Price
tadawul_saudiexchange_xstream_tip_v1_23.high_price.display = function(value)
  return "High Price: "..value
end

-- Dissect: High Price
tadawul_saudiexchange_xstream_tip_v1_23.high_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "High Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price, range, value, display)
  return item, text
end

-- High Price52 Week (HPw): Float
-- Highest traded price in 52 weeks.
tadawul_saudiexchange_xstream_tip_v1_23.high_price52_week = {}

-- Display: High Price52 Week
tadawul_saudiexchange_xstream_tip_v1_23.high_price52_week.display = function(value)
  return "High Price52 Week: "..value
end

-- Dissect: High Price52 Week
tadawul_saudiexchange_xstream_tip_v1_23.high_price52_week.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "High Price52 Week: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_price52_week.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price52_week, range, value, display)
  return item, text
end

-- High Price Life (HPl): Float
-- Highest paid price ever.
tadawul_saudiexchange_xstream_tip_v1_23.high_price_life = {}

-- Display: High Price Life
tadawul_saudiexchange_xstream_tip_v1_23.high_price_life.display = function(value)
  return "High Price Life: "..value
end

-- Dissect: High Price Life
tadawul_saudiexchange_xstream_tip_v1_23.high_price_life.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "High Price Life: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_price_life.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_life, range, value, display)
  return item, text
end

-- High Price Life Date (HPLd): Date
-- Date for HighPriceLife.
tadawul_saudiexchange_xstream_tip_v1_23.high_price_life_date = {}

-- Display: High Price Life Date
tadawul_saudiexchange_xstream_tip_v1_23.high_price_life_date.display = function(value)
  if #value == 8 then
    return "High Price Life Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "High Price Life Date: "..value
end

-- Dissect: High Price Life Date
tadawul_saudiexchange_xstream_tip_v1_23.high_price_life_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_price_life_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_life_date, range, text, display)
  return item, text
end

-- High Price Month (HPm): Float
-- Highest paid price current month.
tadawul_saudiexchange_xstream_tip_v1_23.high_price_month = {}

-- Display: High Price Month
tadawul_saudiexchange_xstream_tip_v1_23.high_price_month.display = function(value)
  return "High Price Month: "..value
end

-- Dissect: High Price Month
tadawul_saudiexchange_xstream_tip_v1_23.high_price_month.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "High Price Month: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_price_month.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_month, range, value, display)
  return item, text
end

-- High Price Month Date (HPMd): Date
-- Date for HighPriceMonth.
tadawul_saudiexchange_xstream_tip_v1_23.high_price_month_date = {}

-- Display: High Price Month Date
tadawul_saudiexchange_xstream_tip_v1_23.high_price_month_date.display = function(value)
  if #value == 8 then
    return "High Price Month Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "High Price Month Date: "..value
end

-- Dissect: High Price Month Date
tadawul_saudiexchange_xstream_tip_v1_23.high_price_month_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_price_month_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_month_date, range, text, display)
  return item, text
end

-- High Price Year (HPy): Float
-- Highest paid price current year.
tadawul_saudiexchange_xstream_tip_v1_23.high_price_year = {}

-- Display: High Price Year
tadawul_saudiexchange_xstream_tip_v1_23.high_price_year.display = function(value)
  return "High Price Year: "..value
end

-- Dissect: High Price Year
tadawul_saudiexchange_xstream_tip_v1_23.high_price_year.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "High Price Year: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_price_year.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_year, range, value, display)
  return item, text
end

-- High Price Year Date (HPYd): Date
-- Date for HighPriceYear.
tadawul_saudiexchange_xstream_tip_v1_23.high_price_year_date = {}

-- Display: High Price Year Date
tadawul_saudiexchange_xstream_tip_v1_23.high_price_year_date.display = function(value)
  if #value == 8 then
    return "High Price Year Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "High Price Year Date: "..value
end

-- Dissect: High Price Year Date
tadawul_saudiexchange_xstream_tip_v1_23.high_price_year_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_price_year_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_price_year_date, range, text, display)
  return item, text
end

-- High Value (Vh): Float
-- Current day's highest value.
tadawul_saudiexchange_xstream_tip_v1_23.high_value = {}

-- Display: High Value
tadawul_saudiexchange_xstream_tip_v1_23.high_value.display = function(value)
  return "High Value: "..value
end

-- Dissect: High Value
tadawul_saudiexchange_xstream_tip_v1_23.high_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "High Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_value, range, value, display)
  return item, text
end

-- High Yield (Yh): Float
-- High yield.
tadawul_saudiexchange_xstream_tip_v1_23.high_yield = {}

-- Display: High Yield
tadawul_saudiexchange_xstream_tip_v1_23.high_yield.display = function(value)
  return "High Yield: "..value
end

-- Dissect: High Yield
tadawul_saudiexchange_xstream_tip_v1_23.high_yield.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "High Yield: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_yield.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_yield, range, value, display)
  return item, text
end

-- High Yield Life (HYl): Float
-- Highest paid yield ever.
tadawul_saudiexchange_xstream_tip_v1_23.high_yield_life = {}

-- Display: High Yield Life
tadawul_saudiexchange_xstream_tip_v1_23.high_yield_life.display = function(value)
  return "High Yield Life: "..value
end

-- Dissect: High Yield Life
tadawul_saudiexchange_xstream_tip_v1_23.high_yield_life.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "High Yield Life: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_yield_life.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_yield_life, range, value, display)
  return item, text
end

-- High Yield Month (HYm): Float
-- Highest paid yield current month.
tadawul_saudiexchange_xstream_tip_v1_23.high_yield_month = {}

-- Display: High Yield Month
tadawul_saudiexchange_xstream_tip_v1_23.high_yield_month.display = function(value)
  return "High Yield Month: "..value
end

-- Dissect: High Yield Month
tadawul_saudiexchange_xstream_tip_v1_23.high_yield_month.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "High Yield Month: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_yield_month.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_yield_month, range, value, display)
  return item, text
end

-- High Yield Year (HYy): Float
-- Highest paid yield current year.
tadawul_saudiexchange_xstream_tip_v1_23.high_yield_year = {}

-- Display: High Yield Year
tadawul_saudiexchange_xstream_tip_v1_23.high_yield_year.display = function(value)
  return "High Yield Year: "..value
end

-- Dissect: High Yield Year
tadawul_saudiexchange_xstream_tip_v1_23.high_yield_year.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "High Yield Year: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.high_yield_year.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.high_yield_year, range, value, display)
  return item, text
end

-- Id Code (i): Id
-- See section 4.4 Mandatory fields for a general description of IdCode.
tadawul_saudiexchange_xstream_tip_v1_23.id_code = {}

-- Display: Id Code
tadawul_saudiexchange_xstream_tip_v1_23.id_code.display = function(value)
  return "Id Code: "..value
end

-- Dissect: Id Code
tadawul_saudiexchange_xstream_tip_v1_23.id_code.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Id Code: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.id_code.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.id_code, range, value, display)
  return item, text
end

-- Id Orderbook (IDo): Id
-- Unique information object id for an orderbook.
tadawul_saudiexchange_xstream_tip_v1_23.id_orderbook = {}

-- Display: Id Orderbook
tadawul_saudiexchange_xstream_tip_v1_23.id_orderbook.display = function(value)
  return "Id Orderbook: "..value
end

-- Dissect: Id Orderbook
tadawul_saudiexchange_xstream_tip_v1_23.id_orderbook.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Id Orderbook: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.id_orderbook.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.id_orderbook, range, value, display)
  return item, text
end

-- Index Coupon Adjustment (ICa): Float
-- Specifies the index coupon adjustment. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.index_coupon_adjustment = {}

-- Display: Index Coupon Adjustment
tadawul_saudiexchange_xstream_tip_v1_23.index_coupon_adjustment.display = function(value)
  return "Index Coupon Adjustment: "..value
end

-- Dissect: Index Coupon Adjustment
tadawul_saudiexchange_xstream_tip_v1_23.index_coupon_adjustment.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Index Coupon Adjustment: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.index_coupon_adjustment.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_coupon_adjustment, range, value, display)
  return item, text
end

-- Index Currency (CUx): String
-- Index currency.
tadawul_saudiexchange_xstream_tip_v1_23.index_currency = {}

-- Display: Index Currency
tadawul_saudiexchange_xstream_tip_v1_23.index_currency.display = function(value)
  return "Index Currency: "..value
end

-- Dissect: Index Currency
tadawul_saudiexchange_xstream_tip_v1_23.index_currency.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.index_currency.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_currency, range, text, display)
  return item, text
end

-- Index Factor (IDXf): Float
-- Specifies the index factor. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.index_factor = {}

-- Display: Index Factor
tadawul_saudiexchange_xstream_tip_v1_23.index_factor.display = function(value)
  return "Index Factor: "..value
end

-- Dissect: Index Factor
tadawul_saudiexchange_xstream_tip_v1_23.index_factor.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Index Factor: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.index_factor.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_factor, range, value, display)
  return item, text
end

-- Index Factor Multiplier (IDXFm): Integer
-- Specifies the index factor multiplier. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.index_factor_multiplier = {}

-- Display: Index Factor Multiplier
tadawul_saudiexchange_xstream_tip_v1_23.index_factor_multiplier.display = function(value)
  return "Index Factor Multiplier: "..value
end

-- Dissect: Index Factor Multiplier
tadawul_saudiexchange_xstream_tip_v1_23.index_factor_multiplier.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Index Factor Multiplier: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.index_factor_multiplier.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_factor_multiplier, range, value, display)
  return item, text
end

-- Indicative Price (TOp): Float
-- Theoretical opening price TOP
tadawul_saudiexchange_xstream_tip_v1_23.indicative_price = {}

-- Display: Indicative Price
tadawul_saudiexchange_xstream_tip_v1_23.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Dissect: Indicative Price
tadawul_saudiexchange_xstream_tip_v1_23.indicative_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Indicative Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.indicative_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.indicative_price, range, value, display)
  return item, text
end

-- Indicative Volume (TOv): Float
-- Theoretical opening volume TOV
tadawul_saudiexchange_xstream_tip_v1_23.indicative_volume = {}

-- Display: Indicative Volume
tadawul_saudiexchange_xstream_tip_v1_23.indicative_volume.display = function(value)
  return "Indicative Volume: "..value
end

-- Dissect: Indicative Volume
tadawul_saudiexchange_xstream_tip_v1_23.indicative_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Indicative Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.indicative_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.indicative_volume, range, value, display)
  return item, text
end

-- Initial Value (Vi): Float
-- Today's initial value.
tadawul_saudiexchange_xstream_tip_v1_23.initial_value = {}

-- Display: Initial Value
tadawul_saudiexchange_xstream_tip_v1_23.initial_value.display = function(value)
  return "Initial Value: "..value
end

-- Dissect: Initial Value
tadawul_saudiexchange_xstream_tip_v1_23.initial_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Initial Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.initial_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.initial_value, range, value, display)
  return item, text
end

-- Instrument Identifier Type (ISu): InstrumentIdentifierType
tadawul_saudiexchange_xstream_tip_v1_23.instrument_identifier_type = {}

-- Display: Instrument Identifier Type
tadawul_saudiexchange_xstream_tip_v1_23.instrument_identifier_type.display = function(value)
  if value == "1" then
    return "Instrument Identifier Type: ".."ISIN (1)"
  end
  if value == "2" then
    return "Instrument Identifier Type: ".."Free Text (2)"
  end
  return "Instrument Identifier Type: ".."Unknown ("..value..")"
end

-- Dissect: Instrument Identifier Type
tadawul_saudiexchange_xstream_tip_v1_23.instrument_identifier_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Instrument Identifier Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.instrument_identifier_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.instrument_identifier_type, range, value, display)
  return item, text
end

-- Instrument Name (INn): String
-- A popular name (trading code) for the main instrument of the issuer.
tadawul_saudiexchange_xstream_tip_v1_23.instrument_name = {}

-- Display: Instrument Name
tadawul_saudiexchange_xstream_tip_v1_23.instrument_name.display = function(value)
  return "Instrument Name: "..value
end

-- Dissect: Instrument Name
tadawul_saudiexchange_xstream_tip_v1_23.instrument_name.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.instrument_name.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.instrument_name, range, text, display)
  return item, text
end

-- Instrument Source Id (INi): String
-- Specifies the instrument level source identifier for the tradable security.
tadawul_saudiexchange_xstream_tip_v1_23.instrument_source_id = {}

-- Display: Instrument Source Id
tadawul_saudiexchange_xstream_tip_v1_23.instrument_source_id.display = function(value)
  return "Instrument Source Id: "..value
end

-- Dissect: Instrument Source Id
tadawul_saudiexchange_xstream_tip_v1_23.instrument_source_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.instrument_source_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.instrument_source_id, range, text, display)
  return item, text
end

-- Interest Day Type (IDt): InterestDayType
-- Specifies how the interest is calculated. FROM = Calculated from the start date but excluding the end date, THRU = Excluding start date but including the end date, BOTH = Including both start date and end date. Only 1 FROM is applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.interest_day_type = {}

-- Display: Interest Day Type
tadawul_saudiexchange_xstream_tip_v1_23.interest_day_type.display = function(value)
  return "Interest Day Type: "..value
end

-- Dissect: Interest Day Type
tadawul_saudiexchange_xstream_tip_v1_23.interest_day_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.interest_day_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.interest_day_type, range, text, display)
  return item, text
end

-- Interest From Date (IFd): Date
-- Specifies the first date from which the interest is calculated.
tadawul_saudiexchange_xstream_tip_v1_23.interest_from_date = {}

-- Display: Interest From Date
tadawul_saudiexchange_xstream_tip_v1_23.interest_from_date.display = function(value)
  if #value == 8 then
    return "Interest From Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Interest From Date: "..value
end

-- Dissect: Interest From Date
tadawul_saudiexchange_xstream_tip_v1_23.interest_from_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.interest_from_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.interest_from_date, range, text, display)
  return item, text
end

-- Interest Rate (Ri): Float
-- Interest rate.
tadawul_saudiexchange_xstream_tip_v1_23.interest_rate = {}

-- Display: Interest Rate
tadawul_saudiexchange_xstream_tip_v1_23.interest_rate.display = function(value)
  return "Interest Rate: "..value
end

-- Dissect: Interest Rate
tadawul_saudiexchange_xstream_tip_v1_23.interest_rate.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Interest Rate: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.interest_rate.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.interest_rate, range, value, display)
  return item, text
end

-- Is Basic Bond (IBb): YesNo
-- No cash flow parameters are registered for basic bonds. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.is_basic_bond = {}

-- Display: Is Basic Bond
tadawul_saudiexchange_xstream_tip_v1_23.is_basic_bond.display = function(value)
  if value == "Y" then
    return "Is Basic Bond: ".."Yes (Y)"
  end
  if value == "N" then
    return "Is Basic Bond: ".."No (N)"
  end
  return "Is Basic Bond: "..value
end

-- Dissect: Is Basic Bond
tadawul_saudiexchange_xstream_tip_v1_23.is_basic_bond.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.is_basic_bond.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.is_basic_bond, range, text, display)
  return item, text
end

-- Is Benchmark (Ib): YesNo
-- Specifies if the bond is a benchmark bond.
tadawul_saudiexchange_xstream_tip_v1_23.is_benchmark = {}

-- Display: Is Benchmark
tadawul_saudiexchange_xstream_tip_v1_23.is_benchmark.display = function(value)
  if value == "Y" then
    return "Is Benchmark: ".."Yes (Y)"
  end
  if value == "N" then
    return "Is Benchmark: ".."No (N)"
  end
  return "Is Benchmark: "..value
end

-- Dissect: Is Benchmark
tadawul_saudiexchange_xstream_tip_v1_23.is_benchmark.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.is_benchmark.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.is_benchmark, range, text, display)
  return item, text
end

-- Is Latest Trade (Lt): YesNo
-- This field might be missing for trades executed at one point in time but published later (delayed dissemination)
tadawul_saudiexchange_xstream_tip_v1_23.is_latest_trade = {}

-- Display: Is Latest Trade
tadawul_saudiexchange_xstream_tip_v1_23.is_latest_trade.display = function(value)
  if value == "Y" then
    return "Is Latest Trade: ".."Yes (Y)"
  end
  if value == "N" then
    return "Is Latest Trade: ".."No (N)"
  end
  return "Is Latest Trade: "..value
end

-- Dissect: Is Latest Trade
tadawul_saudiexchange_xstream_tip_v1_23.is_latest_trade.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.is_latest_trade.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.is_latest_trade, range, text, display)
  return item, text
end

-- Is Official Closing Price (ISOc): YesNo
-- Indicates if the orderbook summary is the exchange's official closing price for this orderbook.
tadawul_saudiexchange_xstream_tip_v1_23.is_official_closing_price = {}

-- Display: Is Official Closing Price
tadawul_saudiexchange_xstream_tip_v1_23.is_official_closing_price.display = function(value)
  if value == "Y" then
    return "Is Official Closing Price: ".."Yes (Y)"
  end
  if value == "N" then
    return "Is Official Closing Price: ".."No (N)"
  end
  return "Is Official Closing Price: "..value
end

-- Dissect: Is Official Closing Price
tadawul_saudiexchange_xstream_tip_v1_23.is_official_closing_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.is_official_closing_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.is_official_closing_price, range, text, display)
  return item, text
end

-- Is Official Closing Turnover (ISOt): YesNo
-- Indicates if the orderbook summary represents the exchange's official closing turnover for this orderbook.
tadawul_saudiexchange_xstream_tip_v1_23.is_official_closing_turnover = {}

-- Display: Is Official Closing Turnover
tadawul_saudiexchange_xstream_tip_v1_23.is_official_closing_turnover.display = function(value)
  if value == "Y" then
    return "Is Official Closing Turnover: ".."Yes (Y)"
  end
  if value == "N" then
    return "Is Official Closing Turnover: ".."No (N)"
  end
  return "Is Official Closing Turnover: "..value
end

-- Dissect: Is Official Closing Turnover
tadawul_saudiexchange_xstream_tip_v1_23.is_official_closing_turnover.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.is_official_closing_turnover.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.is_official_closing_turnover, range, text, display)
  return item, text
end

-- Isin (ISn): String
-- Instrument Identifier. This field will contain instrument ISIN code or other text (indicated by InstrumentIdentifierType)
tadawul_saudiexchange_xstream_tip_v1_23.isin = {}

-- Display: Isin
tadawul_saudiexchange_xstream_tip_v1_23.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
tadawul_saudiexchange_xstream_tip_v1_23.isin.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.isin.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.isin, range, text, display)
  return item, text
end

-- Isin Used (IUs): YesNo
-- Specifies if the content of the Isin field is an ISO 6166 code or not.
tadawul_saudiexchange_xstream_tip_v1_23.isin_used = {}

-- Display: Isin Used
tadawul_saudiexchange_xstream_tip_v1_23.isin_used.display = function(value)
  if value == "Y" then
    return "Isin Used: ".."Yes (Y)"
  end
  if value == "N" then
    return "Isin Used: ".."No (N)"
  end
  return "Isin Used: "..value
end

-- Dissect: Isin Used
tadawul_saudiexchange_xstream_tip_v1_23.isin_used.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.isin_used.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.isin_used, range, text, display)
  return item, text
end

-- Issue Currency (CUi): String
-- Issue currency.
tadawul_saudiexchange_xstream_tip_v1_23.issue_currency = {}

-- Display: Issue Currency
tadawul_saudiexchange_xstream_tip_v1_23.issue_currency.display = function(value)
  return "Issue Currency: "..value
end

-- Dissect: Issue Currency
tadawul_saudiexchange_xstream_tip_v1_23.issue_currency.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.issue_currency.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.issue_currency, range, text, display)
  return item, text
end

-- Issued Amount (AIs): Float
-- Issued amount.
tadawul_saudiexchange_xstream_tip_v1_23.issued_amount = {}

-- Display: Issued Amount
tadawul_saudiexchange_xstream_tip_v1_23.issued_amount.display = function(value)
  return "Issued Amount: "..value
end

-- Dissect: Issued Amount
tadawul_saudiexchange_xstream_tip_v1_23.issued_amount.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Issued Amount: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.issued_amount.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.issued_amount, range, value, display)
  return item, text
end

-- Issuer Id (ISi): Id
-- Issuer identity. This refers to the idCode for the issuer.
tadawul_saudiexchange_xstream_tip_v1_23.issuer_id = {}

-- Display: Issuer Id
tadawul_saudiexchange_xstream_tip_v1_23.issuer_id.display = function(value)
  return "Issuer Id: "..value
end

-- Dissect: Issuer Id
tadawul_saudiexchange_xstream_tip_v1_23.issuer_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Issuer Id: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.issuer_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.issuer_id, range, value, display)
  return item, text
end

-- Issuer Sign (ISs): String
-- Issuer sign. Other issuer identifier derived from IssuerBasicData.
tadawul_saudiexchange_xstream_tip_v1_23.issuer_sign = {}

-- Display: Issuer Sign
tadawul_saudiexchange_xstream_tip_v1_23.issuer_sign.display = function(value)
  return "Issuer Sign: "..value
end

-- Dissect: Issuer Sign
tadawul_saudiexchange_xstream_tip_v1_23.issuer_sign.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.issuer_sign.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.issuer_sign, range, text, display)
  return item, text
end

-- Language (LAn): String
-- The ISO 2-character code for the language.
tadawul_saudiexchange_xstream_tip_v1_23.language = {}

-- Display: Language
tadawul_saudiexchange_xstream_tip_v1_23.language.display = function(value)
  return "Language: "..value
end

-- Dissect: Language
tadawul_saudiexchange_xstream_tip_v1_23.language.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.language.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.language, range, text, display)
  return item, text
end

-- Language Code (LAc): String
tadawul_saudiexchange_xstream_tip_v1_23.language_code = {}

-- Display: Language Code
tadawul_saudiexchange_xstream_tip_v1_23.language_code.display = function(value)
  return "Language Code: "..value
end

-- Dissect: Language Code
tadawul_saudiexchange_xstream_tip_v1_23.language_code.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.language_code.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.language_code, range, text, display)
  return item, text
end

-- Last Coupon Date (LCOd): Date
-- Date when the final coupon is paid.
tadawul_saudiexchange_xstream_tip_v1_23.last_coupon_date = {}

-- Display: Last Coupon Date
tadawul_saudiexchange_xstream_tip_v1_23.last_coupon_date.display = function(value)
  if #value == 8 then
    return "Last Coupon Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Last Coupon Date: "..value
end

-- Dissect: Last Coupon Date
tadawul_saudiexchange_xstream_tip_v1_23.last_coupon_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.last_coupon_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_coupon_date, range, text, display)
  return item, text
end

-- Last Login Date (LLd): Date
-- Last login date as YYYYMMDD
tadawul_saudiexchange_xstream_tip_v1_23.last_login_date = {}

-- Display: Last Login Date
tadawul_saudiexchange_xstream_tip_v1_23.last_login_date.display = function(value)
  if #value == 8 then
    return "Last Login Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Last Login Date: "..value
end

-- Dissect: Last Login Date
tadawul_saudiexchange_xstream_tip_v1_23.last_login_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.last_login_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_login_date, range, text, display)
  return item, text
end

-- Last Paid Date (LPd): Date
-- The date referred to by the fields LastPrice and LastYield. Note that this date can differ from the date in the field LastTradedDate since only trades having the flag TradeUpdatesLastPaid set updates the fields LastPrice/LastYield, whereas LastTradedDate refers to dates with any kind of trade activity.
tadawul_saudiexchange_xstream_tip_v1_23.last_paid_date = {}

-- Display: Last Paid Date
tadawul_saudiexchange_xstream_tip_v1_23.last_paid_date.display = function(value)
  if #value == 8 then
    return "Last Paid Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Last Paid Date: "..value
end

-- Dissect: Last Paid Date
tadawul_saudiexchange_xstream_tip_v1_23.last_paid_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.last_paid_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_paid_date, range, text, display)
  return item, text
end

-- Last Price (Pl): Float
-- Last paid price ever.
tadawul_saudiexchange_xstream_tip_v1_23.last_price = {}

-- Display: Last Price
tadawul_saudiexchange_xstream_tip_v1_23.last_price.display = function(value)
  return "Last Price: "..value
end

-- Dissect: Last Price
tadawul_saudiexchange_xstream_tip_v1_23.last_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Last Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.last_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_price, range, value, display)
  return item, text
end

-- Last Trade Report Price (LTRp): Float
-- The price of the last trade report (disseminated from Click).
tadawul_saudiexchange_xstream_tip_v1_23.last_trade_report_price = {}

-- Display: Last Trade Report Price
tadawul_saudiexchange_xstream_tip_v1_23.last_trade_report_price.display = function(value)
  return "Last Trade Report Price: "..value
end

-- Dissect: Last Trade Report Price
tadawul_saudiexchange_xstream_tip_v1_23.last_trade_report_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Last Trade Report Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.last_trade_report_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_trade_report_price, range, value, display)
  return item, text
end

-- Last Trade Report Quantity (LTRq): Integer
-- The quantity of the last trade report (disseminated from Click).
tadawul_saudiexchange_xstream_tip_v1_23.last_trade_report_quantity = {}

-- Display: Last Trade Report Quantity
tadawul_saudiexchange_xstream_tip_v1_23.last_trade_report_quantity.display = function(value)
  return "Last Trade Report Quantity: "..value
end

-- Dissect: Last Trade Report Quantity
tadawul_saudiexchange_xstream_tip_v1_23.last_trade_report_quantity.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Last Trade Report Quantity: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.last_trade_report_quantity.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_trade_report_quantity, range, value, display)
  return item, text
end

-- Last Trade Volume (LTv): Float
-- The volume of the last trade.
tadawul_saudiexchange_xstream_tip_v1_23.last_trade_volume = {}

-- Display: Last Trade Volume
tadawul_saudiexchange_xstream_tip_v1_23.last_trade_volume.display = function(value)
  return "Last Trade Volume: "..value
end

-- Dissect: Last Trade Volume
tadawul_saudiexchange_xstream_tip_v1_23.last_trade_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Last Trade Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.last_trade_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_trade_volume, range, value, display)
  return item, text
end

-- Last Traded Date (LTd): Date
-- Date for last traded.
tadawul_saudiexchange_xstream_tip_v1_23.last_traded_date = {}

-- Display: Last Traded Date
tadawul_saudiexchange_xstream_tip_v1_23.last_traded_date.display = function(value)
  if #value == 8 then
    return "Last Traded Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Last Traded Date: "..value
end

-- Dissect: Last Traded Date
tadawul_saudiexchange_xstream_tip_v1_23.last_traded_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.last_traded_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_traded_date, range, text, display)
  return item, text
end

-- Last Yield (Yl): Float
-- Last yield ever.
tadawul_saudiexchange_xstream_tip_v1_23.last_yield = {}

-- Display: Last Yield
tadawul_saudiexchange_xstream_tip_v1_23.last_yield.display = function(value)
  return "Last Yield: "..value
end

-- Dissect: Last Yield
tadawul_saudiexchange_xstream_tip_v1_23.last_yield.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Last Yield: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.last_yield.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.last_yield, range, value, display)
  return item, text
end

-- Links (LNk): Integer
-- Number of additional links associated with this company disclosure. Each link is communicated in a separate CompanyDisclosureLink message. If this field is not communicated, no link messages will be sent.
tadawul_saudiexchange_xstream_tip_v1_23.links = {}

-- Display: Links
tadawul_saudiexchange_xstream_tip_v1_23.links.display = function(value)
  return "Links: "..value
end

-- Dissect: Links
tadawul_saudiexchange_xstream_tip_v1_23.links.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Links: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.links.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.links, range, value, display)
  return item, text
end

-- List Currency (LCy): String
-- The currency for the turnover of the list.
tadawul_saudiexchange_xstream_tip_v1_23.list_currency = {}

-- Display: List Currency
tadawul_saudiexchange_xstream_tip_v1_23.list_currency.display = function(value)
  return "List Currency: "..value
end

-- Dissect: List Currency
tadawul_saudiexchange_xstream_tip_v1_23.list_currency.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.list_currency.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.list_currency, range, text, display)
  return item, text
end

-- Listed Change Date (LCd): Date
-- The date when the current number of listed shares was set.
tadawul_saudiexchange_xstream_tip_v1_23.listed_change_date = {}

-- Display: Listed Change Date
tadawul_saudiexchange_xstream_tip_v1_23.listed_change_date.display = function(value)
  if #value == 8 then
    return "Listed Change Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Listed Change Date: "..value
end

-- Dissect: Listed Change Date
tadawul_saudiexchange_xstream_tip_v1_23.listed_change_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.listed_change_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.listed_change_date, range, text, display)
  return item, text
end

-- Listing Date (LDa): Date
-- Listing date.
tadawul_saudiexchange_xstream_tip_v1_23.listing_date = {}

-- Display: Listing Date
tadawul_saudiexchange_xstream_tip_v1_23.listing_date.display = function(value)
  if #value == 8 then
    return "Listing Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Listing Date: "..value
end

-- Dissect: Listing Date
tadawul_saudiexchange_xstream_tip_v1_23.listing_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.listing_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.listing_date, range, text, display)
  return item, text
end

-- Loan Number (Ln): String
-- A loan number, e g "1020". Frequently part of the full name of a bond.
tadawul_saudiexchange_xstream_tip_v1_23.loan_number = {}

-- Display: Loan Number
tadawul_saudiexchange_xstream_tip_v1_23.loan_number.display = function(value)
  return "Loan Number: "..value
end

-- Dissect: Loan Number
tadawul_saudiexchange_xstream_tip_v1_23.loan_number.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.loan_number.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.loan_number, range, text, display)
  return item, text
end

-- Loan Type (LTy): LoanType
-- Specifies which of the following types a loan is. Currently only valid value is 1 Bond.
tadawul_saudiexchange_xstream_tip_v1_23.loan_type = {}

-- Display: Loan Type
tadawul_saudiexchange_xstream_tip_v1_23.loan_type.display = function(value)
  if value == "1" then
    return "Loan Type: ".."Bond (1)"
  end
  if value == "2" then
    return "Loan Type: ".."Debenture (2)"
  end
  if value == "3" then
    return "Loan Type: ".."Bill (3)"
  end
  if value == "4" then
    return "Loan Type: ".."Synthetic (4)"
  end
  return "Loan Type: ".."Unknown ("..value..")"
end

-- Dissect: Loan Type
tadawul_saudiexchange_xstream_tip_v1_23.loan_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Loan Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.loan_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.loan_type, range, value, display)
  return item, text
end

-- Local Round Trip Classes (LMc): Integerlist
-- Local currency Round Trip Classes. Each entry in the integer list represents the value of a round trip class in the trade currency of the tradable security. Only round trip classes that can be traded by matching current orders on the bid and ask sides are included in the list. The local currency RTC fields are only sent if the trade currency of the tradable security differs from the reference currency.
tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_classes = {}

-- Display: Local Round Trip Classes
tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_classes.display = function(value)
  return "Local Round Trip Classes: "..value
end

-- Dissect: Local Round Trip Classes
tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_classes.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_classes.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.local_round_trip_classes, range, text, display)
  return item, text
end

-- Local Round Trip Costs (LMv): Integerlist
-- Local currency Round Trip Costs. Each entry in the integer list represents the time weigthed round trip cost measure in basis points for the same entry in the LocalRoundTripClasses integer list. The local currency RTC fields are only sent if the trade currency of the tradable security differs from the reference currency.
tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_costs = {}

-- Display: Local Round Trip Costs
tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_costs.display = function(value)
  return "Local Round Trip Costs: "..value
end

-- Dissect: Local Round Trip Costs
tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_costs.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_costs.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.local_round_trip_costs, range, text, display)
  return item, text
end

-- Local Round Trip Coverages (LMg): Floatlist
-- Local currency Round Trip Coverage. Each entry in the float list represents the coverage for the same entry in the LocalRoundTripClasses integer list. The local currency RTC fields are only sent if the trade currency of the tradable security differs from the reference currency.
tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_coverages = {}

-- Display: Local Round Trip Coverages
tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_coverages.display = function(value)
  return "Local Round Trip Coverages: "..value
end

-- Dissect: Local Round Trip Coverages
tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_coverages.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_coverages.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.local_round_trip_coverages, range, text, display)
  return item, text
end

-- Lottery Date (DLo): Date
-- Lottery date. Related to premium bonds, not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.lottery_date = {}

-- Display: Lottery Date
tadawul_saudiexchange_xstream_tip_v1_23.lottery_date.display = function(value)
  if #value == 8 then
    return "Lottery Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Lottery Date: "..value
end

-- Dissect: Lottery Date
tadawul_saudiexchange_xstream_tip_v1_23.lottery_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.lottery_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.lottery_date, range, text, display)
  return item, text
end

-- Low Price (LOp): Float
-- Low price.
tadawul_saudiexchange_xstream_tip_v1_23.low_price = {}

-- Display: Low Price
tadawul_saudiexchange_xstream_tip_v1_23.low_price.display = function(value)
  return "Low Price: "..value
end

-- Dissect: Low Price
tadawul_saudiexchange_xstream_tip_v1_23.low_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Low Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price, range, value, display)
  return item, text
end

-- Low Price52 Week (LPw): Float
-- Lowest traded price in 52 weeks.
tadawul_saudiexchange_xstream_tip_v1_23.low_price52_week = {}

-- Display: Low Price52 Week
tadawul_saudiexchange_xstream_tip_v1_23.low_price52_week.display = function(value)
  return "Low Price52 Week: "..value
end

-- Dissect: Low Price52 Week
tadawul_saudiexchange_xstream_tip_v1_23.low_price52_week.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Low Price52 Week: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_price52_week.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price52_week, range, value, display)
  return item, text
end

-- Low Price Life (LPl): Float
-- Lowest paid price ever.
tadawul_saudiexchange_xstream_tip_v1_23.low_price_life = {}

-- Display: Low Price Life
tadawul_saudiexchange_xstream_tip_v1_23.low_price_life.display = function(value)
  return "Low Price Life: "..value
end

-- Dissect: Low Price Life
tadawul_saudiexchange_xstream_tip_v1_23.low_price_life.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Low Price Life: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_price_life.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_life, range, value, display)
  return item, text
end

-- Low Price Life Date (LPLd): Date
-- Date for LowPriceLife.
tadawul_saudiexchange_xstream_tip_v1_23.low_price_life_date = {}

-- Display: Low Price Life Date
tadawul_saudiexchange_xstream_tip_v1_23.low_price_life_date.display = function(value)
  if #value == 8 then
    return "Low Price Life Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Low Price Life Date: "..value
end

-- Dissect: Low Price Life Date
tadawul_saudiexchange_xstream_tip_v1_23.low_price_life_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_price_life_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_life_date, range, text, display)
  return item, text
end

-- Low Price Month (LPm): Float
-- Lowest paid price current month.
tadawul_saudiexchange_xstream_tip_v1_23.low_price_month = {}

-- Display: Low Price Month
tadawul_saudiexchange_xstream_tip_v1_23.low_price_month.display = function(value)
  return "Low Price Month: "..value
end

-- Dissect: Low Price Month
tadawul_saudiexchange_xstream_tip_v1_23.low_price_month.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Low Price Month: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_price_month.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_month, range, value, display)
  return item, text
end

-- Low Price Month Date (LPMd): Date
-- Date for LowPriceMonth.
tadawul_saudiexchange_xstream_tip_v1_23.low_price_month_date = {}

-- Display: Low Price Month Date
tadawul_saudiexchange_xstream_tip_v1_23.low_price_month_date.display = function(value)
  if #value == 8 then
    return "Low Price Month Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Low Price Month Date: "..value
end

-- Dissect: Low Price Month Date
tadawul_saudiexchange_xstream_tip_v1_23.low_price_month_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_price_month_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_month_date, range, text, display)
  return item, text
end

-- Low Price Year (LPy): Float
-- Lowest paid price current year.
tadawul_saudiexchange_xstream_tip_v1_23.low_price_year = {}

-- Display: Low Price Year
tadawul_saudiexchange_xstream_tip_v1_23.low_price_year.display = function(value)
  return "Low Price Year: "..value
end

-- Dissect: Low Price Year
tadawul_saudiexchange_xstream_tip_v1_23.low_price_year.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Low Price Year: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_price_year.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_year, range, value, display)
  return item, text
end

-- Low Price Year Date (LPYd): Date
-- Date for LowPriceYear.
tadawul_saudiexchange_xstream_tip_v1_23.low_price_year_date = {}

-- Display: Low Price Year Date
tadawul_saudiexchange_xstream_tip_v1_23.low_price_year_date.display = function(value)
  if #value == 8 then
    return "Low Price Year Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Low Price Year Date: "..value
end

-- Dissect: Low Price Year Date
tadawul_saudiexchange_xstream_tip_v1_23.low_price_year_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_price_year_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_price_year_date, range, text, display)
  return item, text
end

-- Low Value (Vl): Float
-- Current day's lowest value.
tadawul_saudiexchange_xstream_tip_v1_23.low_value = {}

-- Display: Low Value
tadawul_saudiexchange_xstream_tip_v1_23.low_value.display = function(value)
  return "Low Value: "..value
end

-- Dissect: Low Value
tadawul_saudiexchange_xstream_tip_v1_23.low_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Low Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_value, range, value, display)
  return item, text
end

-- Low Yield (Yo): Float
-- Low yield.
tadawul_saudiexchange_xstream_tip_v1_23.low_yield = {}

-- Display: Low Yield
tadawul_saudiexchange_xstream_tip_v1_23.low_yield.display = function(value)
  return "Low Yield: "..value
end

-- Dissect: Low Yield
tadawul_saudiexchange_xstream_tip_v1_23.low_yield.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Low Yield: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_yield.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_yield, range, value, display)
  return item, text
end

-- Low Yield Life (LYl): Float
-- Lowest paid yield ever.
tadawul_saudiexchange_xstream_tip_v1_23.low_yield_life = {}

-- Display: Low Yield Life
tadawul_saudiexchange_xstream_tip_v1_23.low_yield_life.display = function(value)
  return "Low Yield Life: "..value
end

-- Dissect: Low Yield Life
tadawul_saudiexchange_xstream_tip_v1_23.low_yield_life.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Low Yield Life: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_yield_life.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_yield_life, range, value, display)
  return item, text
end

-- Low Yield Month (LYm): Float
-- Lowest paid yield current month.
tadawul_saudiexchange_xstream_tip_v1_23.low_yield_month = {}

-- Display: Low Yield Month
tadawul_saudiexchange_xstream_tip_v1_23.low_yield_month.display = function(value)
  return "Low Yield Month: "..value
end

-- Dissect: Low Yield Month
tadawul_saudiexchange_xstream_tip_v1_23.low_yield_month.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Low Yield Month: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_yield_month.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_yield_month, range, value, display)
  return item, text
end

-- Low Yield Year (LYy): Float
-- Lowest paid yield current year.
tadawul_saudiexchange_xstream_tip_v1_23.low_yield_year = {}

-- Display: Low Yield Year
tadawul_saudiexchange_xstream_tip_v1_23.low_yield_year.display = function(value)
  return "Low Yield Year: "..value
end

-- Dissect: Low Yield Year
tadawul_saudiexchange_xstream_tip_v1_23.low_yield_year.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Low Yield Year: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.low_yield_year.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.low_yield_year, range, value, display)
  return item, text
end

-- Margin Rate (Mr): Float
-- Margin Rate for bonds. Deviation from Reference rate, for example SIBOR +0,75%.
tadawul_saudiexchange_xstream_tip_v1_23.margin_rate = {}

-- Display: Margin Rate
tadawul_saudiexchange_xstream_tip_v1_23.margin_rate.display = function(value)
  return "Margin Rate: "..value
end

-- Dissect: Margin Rate
tadawul_saudiexchange_xstream_tip_v1_23.margin_rate.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Margin Rate: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.margin_rate.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.margin_rate, range, value, display)
  return item, text
end

-- Market Cap (CAp): Float
-- Current market capitalization.
tadawul_saudiexchange_xstream_tip_v1_23.market_cap = {}

-- Display: Market Cap
tadawul_saudiexchange_xstream_tip_v1_23.market_cap.display = function(value)
  return "Market Cap: "..value
end

-- Dissect: Market Cap
tadawul_saudiexchange_xstream_tip_v1_23.market_cap.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Market Cap: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.market_cap.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_cap, range, value, display)
  return item, text
end

-- Market Capital (MCa): Float
-- Market capital calculated from the order book's closing price, represented in the order book's trading currency.
tadawul_saudiexchange_xstream_tip_v1_23.market_capital = {}

-- Display: Market Capital
tadawul_saudiexchange_xstream_tip_v1_23.market_capital.display = function(value)
  return "Market Capital: "..value
end

-- Dissect: Market Capital
tadawul_saudiexchange_xstream_tip_v1_23.market_capital.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Market Capital: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.market_capital.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_capital, range, value, display)
  return item, text
end

-- Market Id (m): Id
-- Refers to the IdCode for the market.
tadawul_saudiexchange_xstream_tip_v1_23.market_id = {}

-- Display: Market Id
tadawul_saudiexchange_xstream_tip_v1_23.market_id.display = function(value)
  return "Market Id: "..value
end

-- Dissect: Market Id
tadawul_saudiexchange_xstream_tip_v1_23.market_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Market Id: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.market_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_id, range, value, display)
  return item, text
end

-- Market State Code (MSt): MarketStateCode
-- Market state code
tadawul_saudiexchange_xstream_tip_v1_23.market_state_code = {}

-- Display: Market State Code
tadawul_saudiexchange_xstream_tip_v1_23.market_state_code.display = function(value)
  if value == "1" then
    return "Market State Code: ".."Closed (1)"
  end
  if value == "2" then
    return "Market State Code: ".."Pre Trading (2)"
  end
  if value == "3" then
    return "Market State Code: ".."Trading (3)"
  end
  if value == "4" then
    return "Market State Code: ".."Terminating (4)"
  end
  if value == "5" then
    return "Market State Code: ".."Post Trading (5)"
  end
  if value == "6" then
    return "Market State Code: ".."Closing (6)"
  end
  if value == "8" then
    return "Market State Code: ".."Extended Trading (8)"
  end
  if value == "9" then
    return "Market State Code: ".."Trade At Last (9)"
  end
  if value == "10" then
    return "Market State Code: ".."Buy In Start (10)"
  end
  if value == "11" then
    return "Market State Code: ".."Buy In Cut Off (11)"
  end
  if value == "12" then
    return "Market State Code: ".."Buy In End (12)"
  end
  if value == "13" then
    return "Market State Code: ".."Neg Deal Only (13)"
  end
  if value == "14" then
    return "Market State Code: ".."Neg Deal No T Plus0 (14)"
  end
  return "Market State Code: ".."Unknown ("..value..")"
end

-- Dissect: Market State Code
tadawul_saudiexchange_xstream_tip_v1_23.market_state_code.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Market State Code: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.market_state_code.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_state_code, range, value, display)
  return item, text
end

-- Market Type (MKTt): MarketType
-- States the types of markets.
tadawul_saudiexchange_xstream_tip_v1_23.market_type = {}

-- Display: Market Type
tadawul_saudiexchange_xstream_tip_v1_23.market_type.display = function(value)
  if value == "1" then
    return "Market Type: ".."Market (1)"
  end
  return "Market Type: ".."Unknown ("..value..")"
end

-- Dissect: Market Type
tadawul_saudiexchange_xstream_tip_v1_23.market_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Market Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.market_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_type, range, value, display)
  return item, text
end

-- Maturity Date (DMa): Date
-- MaturityDate.
tadawul_saudiexchange_xstream_tip_v1_23.maturity_date = {}

-- Display: Maturity Date
tadawul_saudiexchange_xstream_tip_v1_23.maturity_date.display = function(value)
  if #value == 8 then
    return "Maturity Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Maturity Date: "..value
end

-- Dissect: Maturity Date
tadawul_saudiexchange_xstream_tip_v1_23.maturity_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.maturity_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.maturity_date, range, text, display)
  return item, text
end

-- Maturity High (MAh): Integer
-- Maturity upper limit.
tadawul_saudiexchange_xstream_tip_v1_23.maturity_high = {}

-- Display: Maturity High
tadawul_saudiexchange_xstream_tip_v1_23.maturity_high.display = function(value)
  return "Maturity High: "..value
end

-- Dissect: Maturity High
tadawul_saudiexchange_xstream_tip_v1_23.maturity_high.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Maturity High: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.maturity_high.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.maturity_high, range, value, display)
  return item, text
end

-- Maturity Low (MAl): Integer
-- Maturity lower limit.
tadawul_saudiexchange_xstream_tip_v1_23.maturity_low = {}

-- Display: Maturity Low
tadawul_saudiexchange_xstream_tip_v1_23.maturity_low.display = function(value)
  return "Maturity Low: "..value
end

-- Dissect: Maturity Low
tadawul_saudiexchange_xstream_tip_v1_23.maturity_low.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Maturity Low: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.maturity_low.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.maturity_low, range, value, display)
  return item, text
end

-- Maturity Value (Mv): Float
-- The percentage of which the loan is redeemed. Normally 100%. Real yield loans can have a different (normally higher) value.
tadawul_saudiexchange_xstream_tip_v1_23.maturity_value = {}

-- Display: Maturity Value
tadawul_saudiexchange_xstream_tip_v1_23.maturity_value.display = function(value)
  return "Maturity Value: "..value
end

-- Dissect: Maturity Value
tadawul_saudiexchange_xstream_tip_v1_23.maturity_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Maturity Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.maturity_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.maturity_value, range, value, display)
  return item, text
end

-- Min Holding Amount (MHa): Float
-- Minimum holding amount per account. The minimum volume of a certain bond that must be held in an account.
tadawul_saudiexchange_xstream_tip_v1_23.min_holding_amount = {}

-- Display: Min Holding Amount
tadawul_saudiexchange_xstream_tip_v1_23.min_holding_amount.display = function(value)
  return "Min Holding Amount: "..value
end

-- Dissect: Min Holding Amount
tadawul_saudiexchange_xstream_tip_v1_23.min_holding_amount.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Min Holding Amount: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.min_holding_amount.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.min_holding_amount, range, value, display)
  return item, text
end

-- Minimum Negotiated Deal Value (NDVf): Float
-- Minimum value of the negotiated deal on the order book NDVf stands for 'N'egotiated 'D'eal 'V'alue 'f'loor i.e. the minimum negotiated value
tadawul_saudiexchange_xstream_tip_v1_23.minimum_negotiated_deal_value = {}

-- Display: Minimum Negotiated Deal Value
tadawul_saudiexchange_xstream_tip_v1_23.minimum_negotiated_deal_value.display = function(value)
  return "Minimum Negotiated Deal Value: "..value
end

-- Dissect: Minimum Negotiated Deal Value
tadawul_saudiexchange_xstream_tip_v1_23.minimum_negotiated_deal_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Minimum Negotiated Deal Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.minimum_negotiated_deal_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.minimum_negotiated_deal_value, range, value, display)
  return item, text
end

-- Minus Bids (Bm): Integer
-- Number of decreased best bid prices compared to previous trading day.
tadawul_saudiexchange_xstream_tip_v1_23.minus_bids = {}

-- Display: Minus Bids
tadawul_saudiexchange_xstream_tip_v1_23.minus_bids.display = function(value)
  return "Minus Bids: "..value
end

-- Dissect: Minus Bids
tadawul_saudiexchange_xstream_tip_v1_23.minus_bids.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Minus Bids: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.minus_bids.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.minus_bids, range, value, display)
  return item, text
end

-- Minus Paid (Pm): Integer
-- Number of decreased last prices compared to previous trading day.
tadawul_saudiexchange_xstream_tip_v1_23.minus_paid = {}

-- Display: Minus Paid
tadawul_saudiexchange_xstream_tip_v1_23.minus_paid.display = function(value)
  return "Minus Paid: "..value
end

-- Dissect: Minus Paid
tadawul_saudiexchange_xstream_tip_v1_23.minus_paid.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Minus Paid: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.minus_paid.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.minus_paid, range, value, display)
  return item, text
end

-- Name (NAm): String
-- Name or description.
tadawul_saudiexchange_xstream_tip_v1_23.name = {}

-- Display: Name
tadawul_saudiexchange_xstream_tip_v1_23.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
tadawul_saudiexchange_xstream_tip_v1_23.name.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.name.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.name, range, text, display)
  return item, text
end

-- Name Local (NAl): String
-- Domestic name.
tadawul_saudiexchange_xstream_tip_v1_23.name_local = {}

-- Display: Name Local
tadawul_saudiexchange_xstream_tip_v1_23.name_local.display = function(value)
  return "Name Local: "..value
end

-- Dissect: Name Local
tadawul_saudiexchange_xstream_tip_v1_23.name_local.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.name_local.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.name_local, range, text, display)
  return item, text
end

-- Net Asset Value (NAv): Float
-- Net asset value.
tadawul_saudiexchange_xstream_tip_v1_23.net_asset_value = {}

-- Display: Net Asset Value
tadawul_saudiexchange_xstream_tip_v1_23.net_asset_value.display = function(value)
  return "Net Asset Value: "..value
end

-- Dissect: Net Asset Value
tadawul_saudiexchange_xstream_tip_v1_23.net_asset_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Net Asset Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.net_asset_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.net_asset_value, range, value, display)
  return item, text
end

-- News Id (NWi): Integer
-- Unique message id for current day
tadawul_saudiexchange_xstream_tip_v1_23.news_id = {}

-- Display: News Id
tadawul_saudiexchange_xstream_tip_v1_23.news_id.display = function(value)
  return "News Id: "..value
end

-- Dissect: News Id
tadawul_saudiexchange_xstream_tip_v1_23.news_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "News Id: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.news_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.news_id, range, value, display)
  return item, text
end

-- News Object Type (NOt): NewsObjectType
tadawul_saudiexchange_xstream_tip_v1_23.news_object_type = {}

-- Display: News Object Type
tadawul_saudiexchange_xstream_tip_v1_23.news_object_type.display = function(value)
  if value == "1" then
    return "News Object Type: ".."Exchange (1)"
  end
  if value == "2" then
    return "News Object Type: ".."Market (2)"
  end
  if value == "3" then
    return "News Object Type: ".."Orderbook (3)"
  end
  if value == "4" then
    return "News Object Type: ".."Instrument (4)"
  end
  if value == "5" then
    return "News Object Type: ".."Issuer (5)"
  end
  if value == "6" then
    return "News Object Type: ".."Source (6)"
  end
  return "News Object Type: ".."Unknown ("..value..")"
end

-- Dissect: News Object Type
tadawul_saudiexchange_xstream_tip_v1_23.news_object_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "News Object Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.news_object_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.news_object_type, range, value, display)
  return item, text
end

-- News Type (NTy): NewsType
-- Type of news.
tadawul_saudiexchange_xstream_tip_v1_23.news_type = {}

-- Display: News Type
tadawul_saudiexchange_xstream_tip_v1_23.news_type.display = function(value)
  if value == "1" then
    return "News Type: ".."Trading Related (1)"
  end
  if value == "2" then
    return "News Type: ".."System Related (2)"
  end
  if value == "3" then
    return "News Type: ".."Issuer Related (3)"
  end
  if value == "4" then
    return "News Type: ".."Nat Inst Related (4)"
  end
  if value == "5" then
    return "News Type: ".."Other (5)"
  end
  if value == "6" then
    return "News Type: ".."Auction Results (6)"
  end
  return "News Type: ".."Unknown ("..value..")"
end

-- Dissect: News Type
tadawul_saudiexchange_xstream_tip_v1_23.news_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "News Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.news_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.news_type, range, value, display)
  return item, text
end

-- Next Coupon Date (DNc): Date
-- Next coupon date.
tadawul_saudiexchange_xstream_tip_v1_23.next_coupon_date = {}

-- Display: Next Coupon Date
tadawul_saudiexchange_xstream_tip_v1_23.next_coupon_date.display = function(value)
  if #value == 8 then
    return "Next Coupon Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Next Coupon Date: "..value
end

-- Dissect: Next Coupon Date
tadawul_saudiexchange_xstream_tip_v1_23.next_coupon_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.next_coupon_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.next_coupon_date, range, text, display)
  return item, text
end

-- No Record Days (NRd): Integer
-- Specifies the number of bank days between the record date and the coupon date. Used only if the record day type is specified as standard. Only 0 is applicable.
tadawul_saudiexchange_xstream_tip_v1_23.no_record_days = {}

-- Display: No Record Days
tadawul_saudiexchange_xstream_tip_v1_23.no_record_days.display = function(value)
  return "No Record Days: "..value
end

-- Dissect: No Record Days
tadawul_saudiexchange_xstream_tip_v1_23.no_record_days.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "No Record Days: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.no_record_days.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.no_record_days, range, value, display)
  return item, text
end

-- Nominal Value (NMv): Float
-- Nominal value.
tadawul_saudiexchange_xstream_tip_v1_23.nominal_value = {}

-- Display: Nominal Value
tadawul_saudiexchange_xstream_tip_v1_23.nominal_value.display = function(value)
  return "Nominal Value: "..value
end

-- Dissect: Nominal Value
tadawul_saudiexchange_xstream_tip_v1_23.nominal_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Nominal Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.nominal_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.nominal_value, range, value, display)
  return item, text
end

-- Number Of Cash Flows (NOCf): Integer
-- Number of cash flows remaining for the instrument.
tadawul_saudiexchange_xstream_tip_v1_23.number_of_cash_flows = {}

-- Display: Number Of Cash Flows
tadawul_saudiexchange_xstream_tip_v1_23.number_of_cash_flows.display = function(value)
  return "Number Of Cash Flows: "..value
end

-- Dissect: Number Of Cash Flows
tadawul_saudiexchange_xstream_tip_v1_23.number_of_cash_flows.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Number Of Cash Flows: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.number_of_cash_flows.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.number_of_cash_flows, range, value, display)
  return item, text
end

-- Number Of Periods (NOp): Integer
-- Specifies the period's sequence number starting from 0. An instrument with 36 coupons will result in dissemination of cash flows numbered 1-35.
tadawul_saudiexchange_xstream_tip_v1_23.number_of_periods = {}

-- Display: Number Of Periods
tadawul_saudiexchange_xstream_tip_v1_23.number_of_periods.display = function(value)
  return "Number Of Periods: "..value
end

-- Dissect: Number Of Periods
tadawul_saudiexchange_xstream_tip_v1_23.number_of_periods.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Number Of Periods: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.number_of_periods.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.number_of_periods, range, value, display)
  return item, text
end

-- Number Of Trades (ANt): Integer
-- Number of trades.
tadawul_saudiexchange_xstream_tip_v1_23.number_of_trades = {}

-- Display: Number Of Trades
tadawul_saudiexchange_xstream_tip_v1_23.number_of_trades.display = function(value)
  return "Number Of Trades: "..value
end

-- Dissect: Number Of Trades
tadawul_saudiexchange_xstream_tip_v1_23.number_of_trades.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Number Of Trades: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.number_of_trades.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.number_of_trades, range, value, display)
  return item, text
end

-- Object Type (OBt): ObjectType
-- Object type.
tadawul_saudiexchange_xstream_tip_v1_23.object_type = {}

-- Display: Object Type
tadawul_saudiexchange_xstream_tip_v1_23.object_type.display = function(value)
  if value == "1" then
    return "Object Type: ".."Orderbook (1)"
  end
  if value == "2" then
    return "Object Type: ".."Issuer (2)"
  end
  if value == "3" then
    return "Object Type: ".."ISIN (3)"
  end
  if value == "4" then
    return "Object Type: ".."Market (4)"
  end
  return "Object Type: ".."Unknown ("..value..")"
end

-- Dissect: Object Type
tadawul_saudiexchange_xstream_tip_v1_23.object_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Object Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.object_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.object_type, range, value, display)
  return item, text
end

-- OCP Calc Method (POm): OCPCalcMethod
-- Official closing price calculation method
tadawul_saudiexchange_xstream_tip_v1_23.ocp_calc_method = {}

-- Display: OCP Calc Method
tadawul_saudiexchange_xstream_tip_v1_23.ocp_calc_method.display = function(value)
  if value == "1" then
    return "OCP Calc Method: ".."LTP (1)"
  end
  if value == "2" then
    return "OCP Calc Method: ".."VWAP (2)"
  end
  if value == "3" then
    return "OCP Calc Method: ".."Mid Point CP Orders (3)"
  end
  if value == "4" then
    return "OCP Calc Method: ".."Mid Point CP MM Quotes (4)"
  end
  return "OCP Calc Method: ".."Unknown ("..value..")"
end

-- Dissect: OCP Calc Method
tadawul_saudiexchange_xstream_tip_v1_23.ocp_calc_method.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "OCP Calc Method: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ocp_calc_method.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ocp_calc_method, range, value, display)
  return item, text
end

-- OCP Calc Period (POp): Integer
-- Official closing price calculation period
tadawul_saudiexchange_xstream_tip_v1_23.ocp_calc_period = {}

-- Display: OCP Calc Period
tadawul_saudiexchange_xstream_tip_v1_23.ocp_calc_period.display = function(value)
  return "OCP Calc Period: "..value
end

-- Dissect: OCP Calc Period
tadawul_saudiexchange_xstream_tip_v1_23.ocp_calc_period.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "OCP Calc Period: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.ocp_calc_period.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.ocp_calc_period, range, value, display)
  return item, text
end

-- Official Closing Price (POf): Float
-- Official closing price.
tadawul_saudiexchange_xstream_tip_v1_23.official_closing_price = {}

-- Display: Official Closing Price
tadawul_saudiexchange_xstream_tip_v1_23.official_closing_price.display = function(value)
  return "Official Closing Price: "..value
end

-- Dissect: Official Closing Price
tadawul_saudiexchange_xstream_tip_v1_23.official_closing_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Official Closing Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.official_closing_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.official_closing_price, range, value, display)
  return item, text
end

-- Official Closing Value (OCv): YesNo
-- Indicates if this is an official closing value (i.e last calculated value by X-stream.
tadawul_saudiexchange_xstream_tip_v1_23.official_closing_value = {}

-- Display: Official Closing Value
tadawul_saudiexchange_xstream_tip_v1_23.official_closing_value.display = function(value)
  if value == "Y" then
    return "Official Closing Value: ".."Yes (Y)"
  end
  if value == "N" then
    return "Official Closing Value: ".."No (N)"
  end
  return "Official Closing Value: "..value
end

-- Dissect: Official Closing Value
tadawul_saudiexchange_xstream_tip_v1_23.official_closing_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.official_closing_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.official_closing_value, range, text, display)
  return item, text
end

-- Official Currency Rates (OCr): YesNo
-- Indicates if the currency rates used to convert the closing price and/or market cap are official or not. This field is always provided if the CurrencyList field is communicated.
tadawul_saudiexchange_xstream_tip_v1_23.official_currency_rates = {}

-- Display: Official Currency Rates
tadawul_saudiexchange_xstream_tip_v1_23.official_currency_rates.display = function(value)
  if value == "Y" then
    return "Official Currency Rates: ".."Yes (Y)"
  end
  if value == "N" then
    return "Official Currency Rates: ".."No (N)"
  end
  return "Official Currency Rates: "..value
end

-- Dissect: Official Currency Rates
tadawul_saudiexchange_xstream_tip_v1_23.official_currency_rates.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.official_currency_rates.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.official_currency_rates, range, text, display)
  return item, text
end

-- Official Rate (OFXr): YesNo
-- Indicates if the cross rate is official or not. This field will be present if the CrossRate field is communicated.
tadawul_saudiexchange_xstream_tip_v1_23.official_rate = {}

-- Display: Official Rate
tadawul_saudiexchange_xstream_tip_v1_23.official_rate.display = function(value)
  if value == "Y" then
    return "Official Rate: ".."Yes (Y)"
  end
  if value == "N" then
    return "Official Rate: ".."No (N)"
  end
  return "Official Rate: "..value
end

-- Dissect: Official Rate
tadawul_saudiexchange_xstream_tip_v1_23.official_rate.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.official_rate.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.official_rate, range, text, display)
  return item, text
end

-- Open Interest (Opi): Float
-- The total number of open interests for the derivative instrument at the start of the day.
tadawul_saudiexchange_xstream_tip_v1_23.open_interest = {}

-- Display: Open Interest
tadawul_saudiexchange_xstream_tip_v1_23.open_interest.display = function(value)
  return "Open Interest: "..value
end

-- Dissect: Open Interest
tadawul_saudiexchange_xstream_tip_v1_23.open_interest.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Open Interest: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.open_interest.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.open_interest, range, value, display)
  return item, text
end

-- Order Key (Ok): String
-- Order key. Uniquely identifies an order.
tadawul_saudiexchange_xstream_tip_v1_23.order_key = {}

-- Display: Order Key
tadawul_saudiexchange_xstream_tip_v1_23.order_key.display = function(value)
  return "Order Key: "..value
end

-- Dissect: Order Key
tadawul_saudiexchange_xstream_tip_v1_23.order_key.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.order_key.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.order_key, range, text, display)
  return item, text
end

-- Order Key Prev (POk): String
-- If the order key has been updated, this field contains the order key that the order had before the dissemination of this transaction.
tadawul_saudiexchange_xstream_tip_v1_23.order_key_prev = {}

-- Display: Order Key Prev
tadawul_saudiexchange_xstream_tip_v1_23.order_key_prev.display = function(value)
  return "Order Key Prev: "..value
end

-- Dissect: Order Key Prev
tadawul_saudiexchange_xstream_tip_v1_23.order_key_prev.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.order_key_prev.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.order_key_prev, range, text, display)
  return item, text
end

-- Orderbook Flush (Of): Boolean
-- If this tag is present none of the fields below is present. All previously sent order information regarding this orderbook is cancelled. This tag is sent out for example when a market has closed and X-stream TIP sends out orderbook messages after that.
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_flush = {}

-- Display: Orderbook Flush
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_flush.display = function(value)
  return "Orderbook Flush"
end

-- Dissect: Orderbook Flush
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_flush.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = true
  local display = tadawul_saudiexchange_xstream_tip_v1_23.orderbook_flush.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_flush, range, value, display)
  return item, text
end

-- Orderbook Source Id (OSi): String
-- Object identifier of the tradable security in the source system.
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_source_id = {}

-- Display: Orderbook Source Id
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_source_id.display = function(value)
  return "Orderbook Source Id: "..value
end

-- Dissect: Orderbook Source Id
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_source_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.orderbook_source_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_source_id, range, text, display)
  return item, text
end

-- Orderbook State Code (OSt): OrderbookStateCode
-- Orderbook state code
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_code = {}

-- Display: Orderbook State Code
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_code.display = function(value)
  if value == "1" then
    return "Orderbook State Code: ".."Closed (1)"
  end
  if value == "2" then
    return "Orderbook State Code: ".."Pre Trading (2)"
  end
  if value == "3" then
    return "Orderbook State Code: ".."Pre Call (3)"
  end
  if value == "4" then
    return "Orderbook State Code: ".."Call Interaction (4)"
  end
  if value == "5" then
    return "Orderbook State Code: ".."Reserved1 (5)"
  end
  if value == "6" then
    return "Orderbook State Code: ".."Continuous Trading (6)"
  end
  if value == "7" then
    return "Orderbook State Code: ".."Terminating (7)"
  end
  if value == "8" then
    return "Orderbook State Code: ".."Post Trading (8)"
  end
  if value == "9" then
    return "Orderbook State Code: ".."Issuer Position Modification (9)"
  end
  if value == "10" then
    return "Orderbook State Code: ".."Closing (10)"
  end
  if value == "11" then
    return "Orderbook State Code: ".."Extended Continuous Trading1 (11)"
  end
  if value == "12" then
    return "Orderbook State Code: ".."Extended Continuous Trading2 (12)"
  end
  if value == "32" then
    return "Orderbook State Code: ".."Open (32)"
  end
  if value == "33" then
    return "Orderbook State Code: ".."Trading At Last (33)"
  end
  if value == "34" then
    return "Orderbook State Code: ".."Volatility Auction (34)"
  end
  if value == "35" then
    return "Orderbook State Code: ".."Manual Auction (35)"
  end
  if value == "36" then
    return "Orderbook State Code: ".."Extended Closing (36)"
  end
  if value == "37" then
    return "Orderbook State Code: ".."Extended Pre Trading (37)"
  end
  if value == "38" then
    return "Orderbook State Code: ".."Buy In Start (38)"
  end
  if value == "39" then
    return "Orderbook State Code: ".."Buy In Cut Off (39)"
  end
  if value == "40" then
    return "Orderbook State Code: ".."Buy In End (40)"
  end
  if value == "41" then
    return "Orderbook State Code: ".."Neg Deal Only (41)"
  end
  if value == "42" then
    return "Orderbook State Code: ".."Neg Deal No T Plus0 (42)"
  end
  return "Orderbook State Code: ".."Unknown ("..value..")"
end

-- Dissect: Orderbook State Code
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_code.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Orderbook State Code: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_code.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_state_code, range, value, display)
  return item, text
end

-- Outside Spread (Os): YesNo
-- Outside spread flag.
tadawul_saudiexchange_xstream_tip_v1_23.outside_spread = {}

-- Display: Outside Spread
tadawul_saudiexchange_xstream_tip_v1_23.outside_spread.display = function(value)
  if value == "Y" then
    return "Outside Spread: ".."Yes (Y)"
  end
  if value == "N" then
    return "Outside Spread: ".."No (N)"
  end
  return "Outside Spread: "..value
end

-- Dissect: Outside Spread
tadawul_saudiexchange_xstream_tip_v1_23.outside_spread.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.outside_spread.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.outside_spread, range, text, display)
  return item, text
end

-- Outstanding Amount (AOs): Float
-- Outstanding amount.
tadawul_saudiexchange_xstream_tip_v1_23.outstanding_amount = {}

-- Display: Outstanding Amount
tadawul_saudiexchange_xstream_tip_v1_23.outstanding_amount.display = function(value)
  return "Outstanding Amount: "..value
end

-- Dissect: Outstanding Amount
tadawul_saudiexchange_xstream_tip_v1_23.outstanding_amount.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Outstanding Amount: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.outstanding_amount.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.outstanding_amount, range, value, display)
  return item, text
end

-- Outstanding Amount BB (OAb): Float
-- Outstanding Amount bond book for bonds. This expresses the nominal amount traded in this particular market, if the bond is traded in different markets. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.outstanding_amount_bb = {}

-- Display: Outstanding Amount BB
tadawul_saudiexchange_xstream_tip_v1_23.outstanding_amount_bb.display = function(value)
  return "Outstanding Amount BB: "..value
end

-- Dissect: Outstanding Amount BB
tadawul_saudiexchange_xstream_tip_v1_23.outstanding_amount_bb.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Outstanding Amount BB: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.outstanding_amount_bb.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.outstanding_amount_bb, range, value, display)
  return item, text
end

-- Parent Id (PAi): Id
-- The id of a parent object in a hierarchy.
tadawul_saudiexchange_xstream_tip_v1_23.parent_id = {}

-- Display: Parent Id
tadawul_saudiexchange_xstream_tip_v1_23.parent_id.display = function(value)
  return "Parent Id: "..value
end

-- Dissect: Parent Id
tadawul_saudiexchange_xstream_tip_v1_23.parent_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Parent Id: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.parent_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.parent_id, range, value, display)
  return item, text
end

-- Participant (PAr): String
-- The participant signature which is the buyer or seller in the order.
tadawul_saudiexchange_xstream_tip_v1_23.participant = {}

-- Display: Participant
tadawul_saudiexchange_xstream_tip_v1_23.participant.display = function(value)
  return "Participant: "..value
end

-- Dissect: Participant
tadawul_saudiexchange_xstream_tip_v1_23.participant.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.participant.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.participant, range, text, display)
  return item, text
end

-- Password (PWd): String
-- Password.
tadawul_saudiexchange_xstream_tip_v1_23.password = {}

-- Display: Password
tadawul_saudiexchange_xstream_tip_v1_23.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
tadawul_saudiexchange_xstream_tip_v1_23.password.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.password.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.password, range, text, display)
  return item, text
end

-- Period Start (PSt): Time
-- Start time of the period.
tadawul_saudiexchange_xstream_tip_v1_23.period_start = {}

-- Display: Period Start
tadawul_saudiexchange_xstream_tip_v1_23.period_start.display = function(value)
  if #value == 6 then
    return "Period Start: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Period Start: "..value
end

-- Dissect: Period Start
tadawul_saudiexchange_xstream_tip_v1_23.period_start.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.period_start.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.period_start, range, text, display)
  return item, text
end

-- Period Stop (PSp): Time
-- Stop time of the period.
tadawul_saudiexchange_xstream_tip_v1_23.period_stop = {}

-- Display: Period Stop
tadawul_saudiexchange_xstream_tip_v1_23.period_stop.display = function(value)
  if #value == 6 then
    return "Period Stop: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Period Stop: "..value
end

-- Dissect: Period Stop
tadawul_saudiexchange_xstream_tip_v1_23.period_stop.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.period_stop.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.period_stop, range, text, display)
  return item, text
end

-- Plus Bids (Bp): Integer
-- Number of increased best bid prices compared to previous trading day.
tadawul_saudiexchange_xstream_tip_v1_23.plus_bids = {}

-- Display: Plus Bids
tadawul_saudiexchange_xstream_tip_v1_23.plus_bids.display = function(value)
  return "Plus Bids: "..value
end

-- Dissect: Plus Bids
tadawul_saudiexchange_xstream_tip_v1_23.plus_bids.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Plus Bids: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.plus_bids.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.plus_bids, range, value, display)
  return item, text
end

-- Plus Paid (Pp): Integer
-- Number of increased last prices compared to previous trading day.
tadawul_saudiexchange_xstream_tip_v1_23.plus_paid = {}

-- Display: Plus Paid
tadawul_saudiexchange_xstream_tip_v1_23.plus_paid.display = function(value)
  return "Plus Paid: "..value
end

-- Dissect: Plus Paid
tadawul_saudiexchange_xstream_tip_v1_23.plus_paid.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Plus Paid: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.plus_paid.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.plus_paid, range, value, display)
  return item, text
end

-- Population Type (POt): PopulationType
-- Population type.
tadawul_saudiexchange_xstream_tip_v1_23.population_type = {}

-- Display: Population Type
tadawul_saudiexchange_xstream_tip_v1_23.population_type.display = function(value)
  if value == "1" then
    return "Population Type: ".."Share (1)"
  end
  if value == "2" then
    return "Population Type: ".."Bond (2)"
  end
  if value == "3" then
    return "Population Type: ".."Other (3)"
  end
  return "Population Type: ".."Unknown ("..value..")"
end

-- Dissect: Population Type
tadawul_saudiexchange_xstream_tip_v1_23.population_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Population Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.population_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.population_type, range, value, display)
  return item, text
end

-- Position (Po): Integer
-- The security's position in a list.
tadawul_saudiexchange_xstream_tip_v1_23.position = {}

-- Display: Position
tadawul_saudiexchange_xstream_tip_v1_23.position.display = function(value)
  return "Position: "..value
end

-- Dissect: Position
tadawul_saudiexchange_xstream_tip_v1_23.position.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Position: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.position.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.position, range, value, display)
  return item, text
end

-- Prev Coupon Date (PCOd): Date
-- Date when the previous coupon was paid. Basis for the accrued interest calculation.
tadawul_saudiexchange_xstream_tip_v1_23.prev_coupon_date = {}

-- Display: Prev Coupon Date
tadawul_saudiexchange_xstream_tip_v1_23.prev_coupon_date.display = function(value)
  if #value == 8 then
    return "Prev Coupon Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Prev Coupon Date: "..value
end

-- Dissect: Prev Coupon Date
tadawul_saudiexchange_xstream_tip_v1_23.prev_coupon_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.prev_coupon_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.prev_coupon_date, range, text, display)
  return item, text
end

-- Price (p): Float
-- Price.
tadawul_saudiexchange_xstream_tip_v1_23.price = {}

-- Display: Price
tadawul_saudiexchange_xstream_tip_v1_23.price.display = function(value)
  return "Price: "..value
end

-- Dissect: Price
tadawul_saudiexchange_xstream_tip_v1_23.price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.price, range, value, display)
  return item, text
end

-- Price Earnings Ratio (Pr): Float
-- Ratio between price and earnings.
tadawul_saudiexchange_xstream_tip_v1_23.price_earnings_ratio = {}

-- Display: Price Earnings Ratio
tadawul_saudiexchange_xstream_tip_v1_23.price_earnings_ratio.display = function(value)
  return "Price Earnings Ratio: "..value
end

-- Dissect: Price Earnings Ratio
tadawul_saudiexchange_xstream_tip_v1_23.price_earnings_ratio.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Price Earnings Ratio: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.price_earnings_ratio.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.price_earnings_ratio, range, value, display)
  return item, text
end

-- Price Type (PRt): PriceType
-- Price type (monetary amount or yield).
tadawul_saudiexchange_xstream_tip_v1_23.price_type = {}

-- Display: Price Type
tadawul_saudiexchange_xstream_tip_v1_23.price_type.display = function(value)
  if value == "1" then
    return "Price Type: ".."Monetary Amount (1)"
  end
  if value == "2" then
    return "Price Type: ".."Yield (2)"
  end
  if value == "3" then
    return "Price Type: ".."Percentage (3)"
  end
  return "Price Type: ".."Unknown ("..value..")"
end

-- Dissect: Price Type
tadawul_saudiexchange_xstream_tip_v1_23.price_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Price Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.price_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.price_type, range, value, display)
  return item, text
end

-- Price Yield (Py): Float
-- Price yield. Corresponding price if the orderbook is traded in monetary amount but has a yield corresponding value. If traded in yield the corresponding price is found in the price field.
tadawul_saudiexchange_xstream_tip_v1_23.price_yield = {}

-- Display: Price Yield
tadawul_saudiexchange_xstream_tip_v1_23.price_yield.display = function(value)
  return "Price Yield: "..value
end

-- Dissect: Price Yield
tadawul_saudiexchange_xstream_tip_v1_23.price_yield.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Price Yield: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.price_yield.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.price_yield, range, value, display)
  return item, text
end

-- Primary Dealer (PDe): YesNo
-- Specifies if the bond is to be traded only by participants defined as primary dealers for the issuer of the bond. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.primary_dealer = {}

-- Display: Primary Dealer
tadawul_saudiexchange_xstream_tip_v1_23.primary_dealer.display = function(value)
  if value == "Y" then
    return "Primary Dealer: ".."Yes (Y)"
  end
  if value == "N" then
    return "Primary Dealer: ".."No (N)"
  end
  return "Primary Dealer: "..value
end

-- Dissect: Primary Dealer
tadawul_saudiexchange_xstream_tip_v1_23.primary_dealer.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.primary_dealer.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.primary_dealer, range, text, display)
  return item, text
end

-- Proposed Dividend (PDd): YesNo
-- Specifies is the dividend is a proposal or fixed by the general meeting.
tadawul_saudiexchange_xstream_tip_v1_23.proposed_dividend = {}

-- Display: Proposed Dividend
tadawul_saudiexchange_xstream_tip_v1_23.proposed_dividend.display = function(value)
  if value == "Y" then
    return "Proposed Dividend: ".."Yes (Y)"
  end
  if value == "N" then
    return "Proposed Dividend: ".."No (N)"
  end
  return "Proposed Dividend: "..value
end

-- Dissect: Proposed Dividend
tadawul_saudiexchange_xstream_tip_v1_23.proposed_dividend.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.proposed_dividend.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.proposed_dividend, range, text, display)
  return item, text
end

-- Protocol Version (VEr): String
-- Protocol version.
tadawul_saudiexchange_xstream_tip_v1_23.protocol_version = {}

-- Display: Protocol Version
tadawul_saudiexchange_xstream_tip_v1_23.protocol_version.display = function(value)
  return "Protocol Version: "..value
end

-- Dissect: Protocol Version
tadawul_saudiexchange_xstream_tip_v1_23.protocol_version.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.protocol_version.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.protocol_version, range, text, display)
  return item, text
end

-- Publication Type (PTy): Integer
-- Type of publication. The value set of this field is an extension of the NewsType enumeration, defined by the CDS source.
tadawul_saudiexchange_xstream_tip_v1_23.publication_type = {}

-- Display: Publication Type
tadawul_saudiexchange_xstream_tip_v1_23.publication_type.display = function(value)
  return "Publication Type: "..value
end

-- Dissect: Publication Type
tadawul_saudiexchange_xstream_tip_v1_23.publication_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Publication Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.publication_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.publication_type, range, value, display)
  return item, text
end

-- Rate Adjustment Date (RAd): Date
-- Specifies which date is the first in the period for which the new interest date will be applied. Implies that the rate is valid until the next period begins or the loan matures.
tadawul_saudiexchange_xstream_tip_v1_23.rate_adjustment_date = {}

-- Display: Rate Adjustment Date
tadawul_saudiexchange_xstream_tip_v1_23.rate_adjustment_date.display = function(value)
  if #value == 8 then
    return "Rate Adjustment Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Rate Adjustment Date: "..value
end

-- Dissect: Rate Adjustment Date
tadawul_saudiexchange_xstream_tip_v1_23.rate_adjustment_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.rate_adjustment_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rate_adjustment_date, range, text, display)
  return item, text
end

-- Rate Adjustment Interval (RAi): Float
-- Defines the frequency of adjustment of the interest rate. Specified as no of adjustments per year (2 = half year adjustment, 0.5 = biannual adjustments).
tadawul_saudiexchange_xstream_tip_v1_23.rate_adjustment_interval = {}

-- Display: Rate Adjustment Interval
tadawul_saudiexchange_xstream_tip_v1_23.rate_adjustment_interval.display = function(value)
  return "Rate Adjustment Interval: "..value
end

-- Dissect: Rate Adjustment Interval
tadawul_saudiexchange_xstream_tip_v1_23.rate_adjustment_interval.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Rate Adjustment Interval: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.rate_adjustment_interval.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rate_adjustment_interval, range, value, display)
  return item, text
end

-- Rate Calc Type (RCt): RateCalcType
-- Rate calculation type. Only 1 FixedRate and 4 FloatingRateNote are applicable.
tadawul_saudiexchange_xstream_tip_v1_23.rate_calc_type = {}

-- Display: Rate Calc Type
tadawul_saudiexchange_xstream_tip_v1_23.rate_calc_type.display = function(value)
  if value == "1" then
    return "Rate Calc Type: ".."Fixed Rate (1)"
  end
  if value == "2" then
    return "Rate Calc Type: ".."Perpetual (2)"
  end
  if value == "3" then
    return "Rate Calc Type: ".."Real Yield (3)"
  end
  if value == "4" then
    return "Rate Calc Type: ".."Floating Rate Note (4)"
  end
  if value == "5" then
    return "Rate Calc Type: ".."Variable Rate Note (5)"
  end
  return "Rate Calc Type: ".."Unknown ("..value..")"
end

-- Dissect: Rate Calc Type
tadawul_saudiexchange_xstream_tip_v1_23.rate_calc_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Rate Calc Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.rate_calc_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rate_calc_type, range, value, display)
  return item, text
end

-- Rate Determination Day (RDd): Integer
-- Specifies how many bank or business days before the rate adjustment date that the new coupon rate is determined.
tadawul_saudiexchange_xstream_tip_v1_23.rate_determination_day = {}

-- Display: Rate Determination Day
tadawul_saudiexchange_xstream_tip_v1_23.rate_determination_day.display = function(value)
  return "Rate Determination Day: "..value
end

-- Dissect: Rate Determination Day
tadawul_saudiexchange_xstream_tip_v1_23.rate_determination_day.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Rate Determination Day: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.rate_determination_day.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rate_determination_day, range, value, display)
  return item, text
end

-- Rate Type (RAt): RateType
-- Rate type.
tadawul_saudiexchange_xstream_tip_v1_23.rate_type = {}

-- Display: Rate Type
tadawul_saudiexchange_xstream_tip_v1_23.rate_type.display = function(value)
  if value == "1" then
    return "Rate Type: ".."Currency Rate (1)"
  end
  if value == "2" then
    return "Rate Type: ".."Interest Rate (2)"
  end
  return "Rate Type: ".."Unknown ("..value..")"
end

-- Dissect: Rate Type
tadawul_saudiexchange_xstream_tip_v1_23.rate_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Rate Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.rate_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rate_type, range, value, display)
  return item, text
end

-- Record Date (DRc): Date
-- Record date.
tadawul_saudiexchange_xstream_tip_v1_23.record_date = {}

-- Display: Record Date
tadawul_saudiexchange_xstream_tip_v1_23.record_date.display = function(value)
  if #value == 8 then
    return "Record Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Record Date: "..value
end

-- Dissect: Record Date
tadawul_saudiexchange_xstream_tip_v1_23.record_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.record_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.record_date, range, text, display)
  return item, text
end

-- Record Day (Rd): Integer
-- Specifies which day in any month which is used as the record day. Used only when the record date type is specified as fixed. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.record_day = {}

-- Display: Record Day
tadawul_saudiexchange_xstream_tip_v1_23.record_day.display = function(value)
  return "Record Day: "..value
end

-- Dissect: Record Day
tadawul_saudiexchange_xstream_tip_v1_23.record_day.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Record Day: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.record_day.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.record_day, range, value, display)
  return item, text
end

-- Record Day Type (RDt): RecordDayType
-- Specifies how the record date is decided. Only S Standard is applicable.
tadawul_saudiexchange_xstream_tip_v1_23.record_day_type = {}

-- Display: Record Day Type
tadawul_saudiexchange_xstream_tip_v1_23.record_day_type.display = function(value)
  if value == "S" then
    return "Record Day Type: ".."Standard (S)"
  end
  if value == "F" then
    return "Record Day Type: ".."Fixed (F)"
  end
  if value == "C" then
    return "Record Day Type: ".."Calendar (C)"
  end
  return "Record Day Type: ".."Unknown ("..value..")"
end

-- Dissect: Record Day Type
tadawul_saudiexchange_xstream_tip_v1_23.record_day_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.record_day_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.record_day_type, range, text, display)
  return item, text
end

-- Reference Price (RPr): Float
-- Reference price. The reference price used when performing price checks. If not specified, no price checks will be performed. The price is given in the price type specified on the orderbook. Hence if the price type for an orderbook is specified as yield, the reference price is also declared as yield. Hence no corresponding value is given for reference prices.
tadawul_saudiexchange_xstream_tip_v1_23.reference_price = {}

-- Display: Reference Price
tadawul_saudiexchange_xstream_tip_v1_23.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Dissect: Reference Price
tadawul_saudiexchange_xstream_tip_v1_23.reference_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Reference Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reference_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price, range, value, display)
  return item, text
end

-- Reference Price Date (RPd): Date
-- The date for the reference price change.
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_date = {}

-- Display: Reference Price Date
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_date.display = function(value)
  if #value == 8 then
    return "Reference Price Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Reference Price Date: "..value
end

-- Dissect: Reference Price Date
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reference_price_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price_date, range, text, display)
  return item, text
end

-- Reference Price Lower Limit (RPl): Integer
-- Reference price lower limit. Used to calculate the absolute lower limit of the price range used in price checks. The unit is percentage.
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_lower_limit = {}

-- Display: Reference Price Lower Limit
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_lower_limit.display = function(value)
  return "Reference Price Lower Limit: "..value
end

-- Dissect: Reference Price Lower Limit
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_lower_limit.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Reference Price Lower Limit: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reference_price_lower_limit.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price_lower_limit, range, value, display)
  return item, text
end

-- Reference Price Time (RPt): Time
-- The time for the reference price change.
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_time = {}

-- Display: Reference Price Time
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_time.display = function(value)
  if #value == 6 then
    return "Reference Price Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Reference Price Time: "..value
end

-- Dissect: Reference Price Time
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_time.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reference_price_time.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price_time, range, text, display)
  return item, text
end

-- Reference Price Upper Limit (RPu): Integer
-- Reference price upper limit. Used to calculate the absolute upper limit of the price range used in price checks. The unit is percentage.
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_upper_limit = {}

-- Display: Reference Price Upper Limit
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_upper_limit.display = function(value)
  return "Reference Price Upper Limit: "..value
end

-- Dissect: Reference Price Upper Limit
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_upper_limit.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Reference Price Upper Limit: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reference_price_upper_limit.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price_upper_limit, range, value, display)
  return item, text
end

-- Reference Price Yield (RPRy): Float
-- Reference price in yield.
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_yield = {}

-- Display: Reference Price Yield
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_yield.display = function(value)
  return "Reference Price Yield: "..value
end

-- Dissect: Reference Price Yield
tadawul_saudiexchange_xstream_tip_v1_23.reference_price_yield.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Reference Price Yield: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reference_price_yield.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_price_yield, range, value, display)
  return item, text
end

-- Reference Rate (Rr): Integer
-- Refers to a relevant reference rate (e g LIBOR). This rate, if applicable, defines the base of interest rate used for the bond. Often a margin is added to the value of the reference rate - see below data field MarginRate. SIBOR will be the common value for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.reference_rate = {}

-- Display: Reference Rate
tadawul_saudiexchange_xstream_tip_v1_23.reference_rate.display = function(value)
  return "Reference Rate: "..value
end

-- Dissect: Reference Rate
tadawul_saudiexchange_xstream_tip_v1_23.reference_rate.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Reference Rate: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reference_rate.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_rate, range, value, display)
  return item, text
end

-- Reference Round Trip Classes (RMc): Integerlist
-- Reference currency Round Trip Classes. Each entry in the integer list represents the value of a round trip class for the tradable security in the reference currency. Only round trip classes that can be traded by matching current orders on the bid and ask sides are included in the list.
tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_classes = {}

-- Display: Reference Round Trip Classes
tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_classes.display = function(value)
  return "Reference Round Trip Classes: "..value
end

-- Dissect: Reference Round Trip Classes
tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_classes.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_classes.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_round_trip_classes, range, text, display)
  return item, text
end

-- Reference Round Trip Costs (RMv): Integerlist
-- Reference currency Round Trip Costs. Each entry in the integer list represents the time weigthed round trip cost measure in basis points for the same entry in the ReferenceRoundTripClasses integer list.
tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_costs = {}

-- Display: Reference Round Trip Costs
tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_costs.display = function(value)
  return "Reference Round Trip Costs: "..value
end

-- Dissect: Reference Round Trip Costs
tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_costs.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_costs.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_round_trip_costs, range, text, display)
  return item, text
end

-- Reference Round Trip Coverages (RMg): Floatlist
-- Reference currency Round Trip Coverage. Each entry in the float list represents the coverage for the same entry in the ReferenceRoundTripClasses integer list.
tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_coverages = {}

-- Display: Reference Round Trip Coverages
tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_coverages.display = function(value)
  return "Reference Round Trip Coverages: "..value
end

-- Dissect: Reference Round Trip Coverages
tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_coverages.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_coverages.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reference_round_trip_coverages, range, text, display)
  return item, text
end

-- Release Date (RELd): Date
-- The date the disclosure was released to the market.
tadawul_saudiexchange_xstream_tip_v1_23.release_date = {}

-- Display: Release Date
tadawul_saudiexchange_xstream_tip_v1_23.release_date.display = function(value)
  if #value == 8 then
    return "Release Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Release Date: "..value
end

-- Dissect: Release Date
tadawul_saudiexchange_xstream_tip_v1_23.release_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.release_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.release_date, range, text, display)
  return item, text
end

-- Release Time (REt): Time
-- The time the disclosure was released to the market.
tadawul_saudiexchange_xstream_tip_v1_23.release_time = {}

-- Display: Release Time
tadawul_saudiexchange_xstream_tip_v1_23.release_time.display = function(value)
  if #value == 6 then
    return "Release Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Release Time: "..value
end

-- Dissect: Release Time
tadawul_saudiexchange_xstream_tip_v1_23.release_time.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.release_time.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.release_time, range, text, display)
  return item, text
end

-- Replaced Disclosure (REd): String
-- Previously sent disclosure ID, which this disclosure will replace.
tadawul_saudiexchange_xstream_tip_v1_23.replaced_disclosure = {}

-- Display: Replaced Disclosure
tadawul_saudiexchange_xstream_tip_v1_23.replaced_disclosure.display = function(value)
  return "Replaced Disclosure: "..value
end

-- Dissect: Replaced Disclosure
tadawul_saudiexchange_xstream_tip_v1_23.replaced_disclosure.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.replaced_disclosure.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.replaced_disclosure, range, text, display)
  return item, text
end

-- Reply Code (Rc): Integer
-- Reply code.
tadawul_saudiexchange_xstream_tip_v1_23.reply_code = {}

-- Display: Reply Code
tadawul_saudiexchange_xstream_tip_v1_23.reply_code.display = function(value)
  return "Reply Code: "..value
end

-- Dissect: Reply Code
tadawul_saudiexchange_xstream_tip_v1_23.reply_code.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Reply Code: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reply_code.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reply_code, range, value, display)
  return item, text
end

-- Reply Text (Rx): String
-- Reply text/error message.
tadawul_saudiexchange_xstream_tip_v1_23.reply_text = {}

-- Display: Reply Text
tadawul_saudiexchange_xstream_tip_v1_23.reply_text.display = function(value)
  return "Reply Text: "..value
end

-- Dissect: Reply Text
tadawul_saudiexchange_xstream_tip_v1_23.reply_text.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reply_text.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reply_text, range, text, display)
  return item, text
end

-- Reported Turnover (Rt): Float
-- Reported turnover.
tadawul_saudiexchange_xstream_tip_v1_23.reported_turnover = {}

-- Display: Reported Turnover
tadawul_saudiexchange_xstream_tip_v1_23.reported_turnover.display = function(value)
  return "Reported Turnover: "..value
end

-- Dissect: Reported Turnover
tadawul_saudiexchange_xstream_tip_v1_23.reported_turnover.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Reported Turnover: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reported_turnover.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reported_turnover, range, value, display)
  return item, text
end

-- Reported Volume (Rq): Float
-- Reported volume.
tadawul_saudiexchange_xstream_tip_v1_23.reported_volume = {}

-- Display: Reported Volume
tadawul_saudiexchange_xstream_tip_v1_23.reported_volume.display = function(value)
  return "Reported Volume: "..value
end

-- Dissect: Reported Volume
tadawul_saudiexchange_xstream_tip_v1_23.reported_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Reported Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.reported_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.reported_volume, range, value, display)
  return item, text
end

-- Request Date (QDAy): Date
-- Request date as YYYYMMDD.
tadawul_saudiexchange_xstream_tip_v1_23.request_date = {}

-- Display: Request Date
tadawul_saudiexchange_xstream_tip_v1_23.request_date.display = function(value)
  if #value == 8 then
    return "Request Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Request Date: "..value
end

-- Dissect: Request Date
tadawul_saudiexchange_xstream_tip_v1_23.request_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.request_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.request_date, range, text, display)
  return item, text
end

-- Request From Date (RFd): Date
-- Request basic from date as YYYYMMDD
tadawul_saudiexchange_xstream_tip_v1_23.request_from_date = {}

-- Display: Request From Date
tadawul_saudiexchange_xstream_tip_v1_23.request_from_date.display = function(value)
  if #value == 8 then
    return "Request From Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Request From Date: "..value
end

-- Dissect: Request From Date
tadawul_saudiexchange_xstream_tip_v1_23.request_from_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.request_from_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.request_from_date, range, text, display)
  return item, text
end

-- Request Type (Qt): String
-- Request type (originating message type).
tadawul_saudiexchange_xstream_tip_v1_23.request_type = {}

-- Display: Request Type
tadawul_saudiexchange_xstream_tip_v1_23.request_type.display = function(value)
  return "Request Type: "..value
end

-- Dissect: Request Type
tadawul_saudiexchange_xstream_tip_v1_23.request_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.request_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.request_type, range, text, display)
  return item, text
end

-- Round Lot (LOt): Integer
-- Round lot size.
tadawul_saudiexchange_xstream_tip_v1_23.round_lot = {}

-- Display: Round Lot
tadawul_saudiexchange_xstream_tip_v1_23.round_lot.display = function(value)
  return "Round Lot: "..value
end

-- Dissect: Round Lot
tadawul_saudiexchange_xstream_tip_v1_23.round_lot.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Round Lot: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.round_lot.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.round_lot, range, value, display)
  return item, text
end

-- RTWAS (RWa): Float
-- Relative time weighted average spread.
tadawul_saudiexchange_xstream_tip_v1_23.rtwas = {}

-- Display: RTWAS
tadawul_saudiexchange_xstream_tip_v1_23.rtwas.display = function(value)
  return "RTWAS: "..value
end

-- Dissect: RTWAS
tadawul_saudiexchange_xstream_tip_v1_23.rtwas.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "RTWAS: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.rtwas.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.rtwas, range, value, display)
  return item, text
end

-- Scope (QSCo): Scope
-- Controls which basic data should be included in the feed. If the Updates value is specificed, only the basic data changed compared with the previous trading day will be included.
tadawul_saudiexchange_xstream_tip_v1_23.scope = {}

-- Display: Scope
tadawul_saudiexchange_xstream_tip_v1_23.scope.display = function(value)
  if value == "1" then
    return "Scope: ".."None (1)"
  end
  if value == "2" then
    return "Scope: ".."Updates (2)"
  end
  if value == "3" then
    return "Scope: ".."All (3)"
  end
  return "Scope: ".."Unknown ("..value..")"
end

-- Dissect: Scope
tadawul_saudiexchange_xstream_tip_v1_23.scope.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Scope: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.scope.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.scope, range, value, display)
  return item, text
end

-- Sector Gics Code (SGs): String
-- The Gics code for the sector.
tadawul_saudiexchange_xstream_tip_v1_23.sector_gics_code = {}

-- Display: Sector Gics Code
tadawul_saudiexchange_xstream_tip_v1_23.sector_gics_code.display = function(value)
  return "Sector Gics Code: "..value
end

-- Dissect: Sector Gics Code
tadawul_saudiexchange_xstream_tip_v1_23.sector_gics_code.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.sector_gics_code.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sector_gics_code, range, text, display)
  return item, text
end

-- Sector Id (SId): Id
-- The sector of the issuer. This field refers to the IdCode of the BasicDataSector message.
tadawul_saudiexchange_xstream_tip_v1_23.sector_id = {}

-- Display: Sector Id
tadawul_saudiexchange_xstream_tip_v1_23.sector_id.display = function(value)
  return "Sector Id: "..value
end

-- Dissect: Sector Id
tadawul_saudiexchange_xstream_tip_v1_23.sector_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Sector Id: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.sector_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sector_id, range, value, display)
  return item, text
end

-- Security Group Id (CDi): Id
-- A reference to a connected security group object. A security group can be either list, index or a sector (future use)
tadawul_saudiexchange_xstream_tip_v1_23.security_group_id = {}

-- Display: Security Group Id
tadawul_saudiexchange_xstream_tip_v1_23.security_group_id.display = function(value)
  return "Security Group Id: "..value
end

-- Dissect: Security Group Id
tadawul_saudiexchange_xstream_tip_v1_23.security_group_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Security Group Id: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.security_group_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.security_group_id, range, value, display)
  return item, text
end

-- Sequence Number (n): Integer
-- Sequence number. Starts at 1 within the scope of the vendor session. Hence the sequence number is not tied to any message, but rather to the session. The sequence number is a key value. However, this key value has nothing to do with the object itself. It is primarily used in case of a session recovery. It is possible to perform recovery from a specific sequence number. For more information on session recovery, see section 3.1.2 Streaming mode.
tadawul_saudiexchange_xstream_tip_v1_23.sequence_number = {}

-- Display: Sequence Number
tadawul_saudiexchange_xstream_tip_v1_23.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
tadawul_saudiexchange_xstream_tip_v1_23.sequence_number.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Sequence Number: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.sequence_number.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sequence_number, range, value, display)
  return item, text
end

-- Series (Se): String
-- Series. Related to premium bonds. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.series = {}

-- Display: Series
tadawul_saudiexchange_xstream_tip_v1_23.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
tadawul_saudiexchange_xstream_tip_v1_23.series.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.series.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.series, range, text, display)
  return item, text
end

-- Settlement Amount (SEa): Float
-- Settlement amount is for fixed income trades calculated by X-stream and disseminated through TIP. Volume in nominal amount * clean price + accrued interest until the settlement date.
tadawul_saudiexchange_xstream_tip_v1_23.settlement_amount = {}

-- Display: Settlement Amount
tadawul_saudiexchange_xstream_tip_v1_23.settlement_amount.display = function(value)
  return "Settlement Amount: "..value
end

-- Dissect: Settlement Amount
tadawul_saudiexchange_xstream_tip_v1_23.settlement_amount.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Settlement Amount: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.settlement_amount.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.settlement_amount, range, value, display)
  return item, text
end

-- Settlement Date (STd): Date
-- Specifies the relevant settlement date.
tadawul_saudiexchange_xstream_tip_v1_23.settlement_date = {}

-- Display: Settlement Date
tadawul_saudiexchange_xstream_tip_v1_23.settlement_date.display = function(value)
  if #value == 8 then
    return "Settlement Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Settlement Date: "..value
end

-- Dissect: Settlement Date
tadawul_saudiexchange_xstream_tip_v1_23.settlement_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.settlement_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.settlement_date, range, text, display)
  return item, text
end

-- Settlement Price (SEp): Float
-- Settlement price.
tadawul_saudiexchange_xstream_tip_v1_23.settlement_price = {}

-- Display: Settlement Price
tadawul_saudiexchange_xstream_tip_v1_23.settlement_price.display = function(value)
  return "Settlement Price: "..value
end

-- Dissect: Settlement Price
tadawul_saudiexchange_xstream_tip_v1_23.settlement_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Settlement Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.settlement_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.settlement_price, range, value, display)
  return item, text
end

-- Settlement Price Type (SPt): SettlementPriceTypeValues
-- This field indicates the type of the settlement price for a derivative instrument. The possible values are: “P” – PrevEndOfDay “D” – Daily “F” – Final.
tadawul_saudiexchange_xstream_tip_v1_23.settlement_price_type = {}

-- Display: Settlement Price Type
tadawul_saudiexchange_xstream_tip_v1_23.settlement_price_type.display = function(value)
  if value == "F" then
    return "Settlement Price Type: ".."Final (F)"
  end
  if value == "P" then
    return "Settlement Price Type: ".."Prev End Of Day (P)"
  end
  if value == "D" then
    return "Settlement Price Type: ".."Daily (D)"
  end
  return "Settlement Price Type: ".."Unknown ("..value..")"
end

-- Dissect: Settlement Price Type
tadawul_saudiexchange_xstream_tip_v1_23.settlement_price_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.settlement_price_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.settlement_price_type, range, text, display)
  return item, text
end

-- Settlement Type (SEt): SettlementType
-- Settlement type.
tadawul_saudiexchange_xstream_tip_v1_23.settlement_type = {}

-- Display: Settlement Type
tadawul_saudiexchange_xstream_tip_v1_23.settlement_type.display = function(value)
  if value == "1" then
    return "Settlement Type: ".."Cash (1)"
  end
  if value == "2" then
    return "Settlement Type: ".."Physical (2)"
  end
  if value == "3" then
    return "Settlement Type: ".."Any (3)"
  end
  return "Settlement Type: ".."Unknown ("..value..")"
end

-- Dissect: Settlement Type
tadawul_saudiexchange_xstream_tip_v1_23.settlement_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Settlement Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.settlement_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.settlement_type, range, value, display)
  return item, text
end

-- Share Capital (SHc): Float
-- Share capital.
tadawul_saudiexchange_xstream_tip_v1_23.share_capital = {}

-- Display: Share Capital
tadawul_saudiexchange_xstream_tip_v1_23.share_capital.display = function(value)
  return "Share Capital: "..value
end

-- Dissect: Share Capital
tadawul_saudiexchange_xstream_tip_v1_23.share_capital.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Share Capital: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.share_capital.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.share_capital, range, value, display)
  return item, text
end

-- Shares Listed (LNo): Float
-- Listed number of shares for a specific orderbook.
tadawul_saudiexchange_xstream_tip_v1_23.shares_listed = {}

-- Display: Shares Listed
tadawul_saudiexchange_xstream_tip_v1_23.shares_listed.display = function(value)
  return "Shares Listed: "..value
end

-- Dissect: Shares Listed
tadawul_saudiexchange_xstream_tip_v1_23.shares_listed.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Shares Listed: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.shares_listed.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.shares_listed, range, value, display)
  return item, text
end

-- Short Sell Allowed (SSa): ShortSellType
-- Indicator if short sell is enabled or disable for the security
tadawul_saudiexchange_xstream_tip_v1_23.short_sell_allowed = {}

-- Display: Short Sell Allowed
tadawul_saudiexchange_xstream_tip_v1_23.short_sell_allowed.display = function(value)
  if value == "A" then
    return "Short Sell Allowed: ".."Allowed (A)"
  end
  if value == "N" then
    return "Short Sell Allowed: ".."Not Allowed (N)"
  end
  return "Short Sell Allowed: ".."Unknown ("..value..")"
end

-- Dissect: Short Sell Allowed
tadawul_saudiexchange_xstream_tip_v1_23.short_sell_allowed.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.short_sell_allowed.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.short_sell_allowed, range, text, display)
  return item, text
end

-- Simple Yield (Sy): YesNo
-- Defines whether compound or simple interest should be used for present value calculation. Not applicable for Tadawul.
tadawul_saudiexchange_xstream_tip_v1_23.simple_yield = {}

-- Display: Simple Yield
tadawul_saudiexchange_xstream_tip_v1_23.simple_yield.display = function(value)
  if value == "Y" then
    return "Simple Yield: ".."Yes (Y)"
  end
  if value == "N" then
    return "Simple Yield: ".."No (N)"
  end
  return "Simple Yield: "..value
end

-- Dissect: Simple Yield
tadawul_saudiexchange_xstream_tip_v1_23.simple_yield.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.simple_yield.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.simple_yield, range, text, display)
  return item, text
end

-- Source Id (Si): String
-- Object identity in source system.
tadawul_saudiexchange_xstream_tip_v1_23.source_id = {}

-- Display: Source Id
tadawul_saudiexchange_xstream_tip_v1_23.source_id.display = function(value)
  return "Source Id: "..value
end

-- Dissect: Source Id
tadawul_saudiexchange_xstream_tip_v1_23.source_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.source_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.source_id, range, text, display)
  return item, text
end

-- Source System (s): SourceSystem
-- Source system
tadawul_saudiexchange_xstream_tip_v1_23.source_system = {}

-- Display: Source System
tadawul_saudiexchange_xstream_tip_v1_23.source_system.display = function(value)
  if value == "1" then
    return "Source System: ".."X-stream (1)"
  end
  return "Source System: ".."Unknown ("..value..")"
end

-- Dissect: Source System
tadawul_saudiexchange_xstream_tip_v1_23.source_system.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Source System: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.source_system.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.source_system, range, value, display)
  return item, text
end

-- Start Date (DSt): Date
-- Start date.
tadawul_saudiexchange_xstream_tip_v1_23.start_date = {}

-- Display: Start Date
tadawul_saudiexchange_xstream_tip_v1_23.start_date.display = function(value)
  if #value == 8 then
    return "Start Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Start Date: "..value
end

-- Dissect: Start Date
tadawul_saudiexchange_xstream_tip_v1_23.start_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.start_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.start_date, range, text, display)
  return item, text
end

-- Start Sequence Number (Sn): Integer
-- Start sequence number.
tadawul_saudiexchange_xstream_tip_v1_23.start_sequence_number = {}

-- Display: Start Sequence Number
tadawul_saudiexchange_xstream_tip_v1_23.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
tadawul_saudiexchange_xstream_tip_v1_23.start_sequence_number.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Start Sequence Number: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.start_sequence_number.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.start_sequence_number, range, value, display)
  return item, text
end

-- Start Value (VSt): Float
-- Start value.
tadawul_saudiexchange_xstream_tip_v1_23.start_value = {}

-- Display: Start Value
tadawul_saudiexchange_xstream_tip_v1_23.start_value.display = function(value)
  return "Start Value: "..value
end

-- Dissect: Start Value
tadawul_saudiexchange_xstream_tip_v1_23.start_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Start Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.start_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.start_value, range, value, display)
  return item, text
end

-- Start Value12 Month (SSt): Float
-- Start value last 12 month.
tadawul_saudiexchange_xstream_tip_v1_23.start_value12_month = {}

-- Display: Start Value12 Month
tadawul_saudiexchange_xstream_tip_v1_23.start_value12_month.display = function(value)
  return "Start Value12 Month: "..value
end

-- Dissect: Start Value12 Month
tadawul_saudiexchange_xstream_tip_v1_23.start_value12_month.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Start Value12 Month: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.start_value12_month.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.start_value12_month, range, value, display)
  return item, text
end

-- Start Value Year (YSt): Float
-- Start value during the year.
tadawul_saudiexchange_xstream_tip_v1_23.start_value_year = {}

-- Display: Start Value Year
tadawul_saudiexchange_xstream_tip_v1_23.start_value_year.display = function(value)
  return "Start Value Year: "..value
end

-- Dissect: Start Value Year
tadawul_saudiexchange_xstream_tip_v1_23.start_value_year.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Start Value Year: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.start_value_year.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.start_value_year, range, value, display)
  return item, text
end

-- Static Reference Price (SRPr): Float
-- Static reference price. The static reference price used when performing price checks. If not specified, no price checks will be performed.
tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price = {}

-- Display: Static Reference Price
tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price.display = function(value)
  return "Static Reference Price: "..value
end

-- Dissect: Static Reference Price
tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Static Reference Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.static_reference_price, range, value, display)
  return item, text
end

-- Static Reference Price Lower Limit (SRPl): Integer
-- Static reference price lower limit. Used to calculate the absolute lower limit of the price range used in price checks. The unit is percentage.
tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price_lower_limit = {}

-- Display: Static Reference Price Lower Limit
tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price_lower_limit.display = function(value)
  return "Static Reference Price Lower Limit: "..value
end

-- Dissect: Static Reference Price Lower Limit
tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price_lower_limit.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Static Reference Price Lower Limit: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price_lower_limit.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.static_reference_price_lower_limit, range, value, display)
  return item, text
end

-- Static Reference Price Upper Limit (SRPu): Integer
-- Static reference price upper limit. Used to calculate the absolute upper limit of the price range used in price checks. The unit is percentage.
tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price_upper_limit = {}

-- Display: Static Reference Price Upper Limit
tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price_upper_limit.display = function(value)
  return "Static Reference Price Upper Limit: "..value
end

-- Dissect: Static Reference Price Upper Limit
tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price_upper_limit.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Static Reference Price Upper Limit: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price_upper_limit.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.static_reference_price_upper_limit, range, value, display)
  return item, text
end

-- Stop Codes (STc): Integerlist
-- Currently active stop codes. Each list entry in this field refers to the IdCode of a BasicDataTableEntry, which provides a mapping to the source specific information.
tadawul_saudiexchange_xstream_tip_v1_23.stop_codes = {}

-- Display: Stop Codes
tadawul_saudiexchange_xstream_tip_v1_23.stop_codes.display = function(value)
  return "Stop Codes: "..value
end

-- Dissect: Stop Codes
tadawul_saudiexchange_xstream_tip_v1_23.stop_codes.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.stop_codes.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.stop_codes, range, text, display)
  return item, text
end

-- Strike Price (STp): Float
-- Strike price
tadawul_saudiexchange_xstream_tip_v1_23.strike_price = {}

-- Display: Strike Price
tadawul_saudiexchange_xstream_tip_v1_23.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Dissect: Strike Price
tadawul_saudiexchange_xstream_tip_v1_23.strike_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Strike Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.strike_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.strike_price, range, value, display)
  return item, text
end

-- Sukuk Type (SKTy): SukukType
-- Tradable bond type. Sukuk/conventional.
tadawul_saudiexchange_xstream_tip_v1_23.sukuk_type = {}

-- Display: Sukuk Type
tadawul_saudiexchange_xstream_tip_v1_23.sukuk_type.display = function(value)
  if value == "1" then
    return "Sukuk Type: ".."Sukuk (1)"
  end
  if value == "2" then
    return "Sukuk Type: ".."Conventional Bond (2)"
  end
  return "Sukuk Type: ".."Unknown ("..value..")"
end

-- Dissect: Sukuk Type
tadawul_saudiexchange_xstream_tip_v1_23.sukuk_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Sukuk Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.sukuk_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sukuk_type, range, value, display)
  return item, text
end

-- Susp Resume (SRe): SuspResume
-- Suspend / Resume indicator
tadawul_saudiexchange_xstream_tip_v1_23.susp_resume = {}

-- Display: Susp Resume
tadawul_saudiexchange_xstream_tip_v1_23.susp_resume.display = function(value)
  if value == "1" then
    return "Susp Resume: ".."Suspended (1)"
  end
  if value == "2" then
    return "Susp Resume: ".."Resumed (2)"
  end
  return "Susp Resume: ".."Unknown ("..value..")"
end

-- Dissect: Susp Resume
tadawul_saudiexchange_xstream_tip_v1_23.susp_resume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Susp Resume: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.susp_resume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.susp_resume, range, value, display)
  return item, text
end

-- Symbol (SYm): String
-- Ticker symbol, code or abbreviated name.
tadawul_saudiexchange_xstream_tip_v1_23.symbol = {}

-- Display: Symbol
tadawul_saudiexchange_xstream_tip_v1_23.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
tadawul_saudiexchange_xstream_tip_v1_23.symbol.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.symbol.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.symbol, range, text, display)
  return item, text
end

-- Sys Date (SYd): Date
-- System date in heartbeat message.
tadawul_saudiexchange_xstream_tip_v1_23.sys_date = {}

-- Display: Sys Date
tadawul_saudiexchange_xstream_tip_v1_23.sys_date.display = function(value)
  if #value == 8 then
    return "Sys Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Sys Date: "..value
end

-- Dissect: Sys Date
tadawul_saudiexchange_xstream_tip_v1_23.sys_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.sys_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sys_date, range, text, display)
  return item, text
end

-- Sys Time (SYt): Time
-- System time in heartbeat message.
tadawul_saudiexchange_xstream_tip_v1_23.sys_time = {}

-- Display: Sys Time
tadawul_saudiexchange_xstream_tip_v1_23.sys_time.display = function(value)
  if #value == 6 then
    return "Sys Time: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Sys Time: "..value
end

-- Dissect: Sys Time
tadawul_saudiexchange_xstream_tip_v1_23.sys_time.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.sys_time.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sys_time, range, text, display)
  return item, text
end

-- Sys Time Offset (STo): Time
-- System time in heartbeat message.
tadawul_saudiexchange_xstream_tip_v1_23.sys_time_offset = {}

-- Display: Sys Time Offset
tadawul_saudiexchange_xstream_tip_v1_23.sys_time_offset.display = function(value)
  if #value == 6 then
    return "Sys Time Offset: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Sys Time Offset: "..value
end

-- Dissect: Sys Time Offset
tadawul_saudiexchange_xstream_tip_v1_23.sys_time_offset.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.sys_time_offset.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.sys_time_offset, range, text, display)
  return item, text
end

-- Table Entry Type (TEt): TableEntryType
-- Defines the type of the table entry.
tadawul_saudiexchange_xstream_tip_v1_23.table_entry_type = {}

-- Display: Table Entry Type
tadawul_saudiexchange_xstream_tip_v1_23.table_entry_type.display = function(value)
  if value == "1" then
    return "Table Entry Type: ".."Stop Code (1)"
  end
  if value == "4" then
    return "Table Entry Type: ".."Trade Type (4)"
  end
  return "Table Entry Type: ".."Unknown ("..value..")"
end

-- Dissect: Table Entry Type
tadawul_saudiexchange_xstream_tip_v1_23.table_entry_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Table Entry Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.table_entry_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.table_entry_type, range, value, display)
  return item, text
end

-- Tax Value (TXv): Float
-- Taxation value per share.
tadawul_saudiexchange_xstream_tip_v1_23.tax_value = {}

-- Display: Tax Value
tadawul_saudiexchange_xstream_tip_v1_23.tax_value.display = function(value)
  return "Tax Value: "..value
end

-- Dissect: Tax Value
tadawul_saudiexchange_xstream_tip_v1_23.tax_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Tax Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tax_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tax_value, range, value, display)
  return item, text
end

-- Tax Year (TXy): Integer
-- Year of assessment.
tadawul_saudiexchange_xstream_tip_v1_23.tax_year = {}

-- Display: Tax Year
tadawul_saudiexchange_xstream_tip_v1_23.tax_year.display = function(value)
  return "Tax Year: "..value
end

-- Dissect: Tax Year
tadawul_saudiexchange_xstream_tip_v1_23.tax_year.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Tax Year: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tax_year.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tax_year, range, value, display)
  return item, text
end

-- Text (TEx): String
-- The text body.
tadawul_saudiexchange_xstream_tip_v1_23.text = {}

-- Display: Text
tadawul_saudiexchange_xstream_tip_v1_23.text.display = function(value)
  return "Text: "..value
end

-- Dissect: Text
tadawul_saudiexchange_xstream_tip_v1_23.text.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.text.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.text, range, text, display)
  return item, text
end

-- Text Fragments (TXf): Integer
-- Number of text messages.
tadawul_saudiexchange_xstream_tip_v1_23.text_fragments = {}

-- Display: Text Fragments
tadawul_saudiexchange_xstream_tip_v1_23.text_fragments.display = function(value)
  return "Text Fragments: "..value
end

-- Dissect: Text Fragments
tadawul_saudiexchange_xstream_tip_v1_23.text_fragments.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Text Fragments: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.text_fragments.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.text_fragments, range, value, display)
  return item, text
end

-- Text Length (TXl): Integer
-- Total text length for all text messages, including escape characters.
tadawul_saudiexchange_xstream_tip_v1_23.text_length = {}

-- Display: Text Length
tadawul_saudiexchange_xstream_tip_v1_23.text_length.display = function(value)
  return "Text Length: "..value
end

-- Dissect: Text Length
tadawul_saudiexchange_xstream_tip_v1_23.text_length.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Text Length: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.text_length.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.text_length, range, value, display)
  return item, text
end

-- Time Exec (Tx): Time
-- Time, execution time.
tadawul_saudiexchange_xstream_tip_v1_23.time_exec = {}

-- Display: Time Exec
tadawul_saudiexchange_xstream_tip_v1_23.time_exec.display = function(value)
  if #value == 6 then
    return "Time Exec: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Time Exec: "..value
end

-- Dissect: Time Exec
tadawul_saudiexchange_xstream_tip_v1_23.time_exec.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.time_exec.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.time_exec, range, text, display)
  return item, text
end

-- Time Exec Us (TXu): Time
-- Fractional part of execution time, microsecond precision.
tadawul_saudiexchange_xstream_tip_v1_23.time_exec_us = {}

-- Display: Time Exec Us
tadawul_saudiexchange_xstream_tip_v1_23.time_exec_us.display = function(value)
  if #value == 6 then
    return "Time Exec Us: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Time Exec Us: "..value
end

-- Dissect: Time Exec Us
tadawul_saudiexchange_xstream_tip_v1_23.time_exec_us.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.time_exec_us.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.time_exec_us, range, text, display)
  return item, text
end

-- Time Offset UTC (TOUt): String
-- Time offset from UTC.
tadawul_saudiexchange_xstream_tip_v1_23.time_offset_utc = {}

-- Display: Time Offset UTC
tadawul_saudiexchange_xstream_tip_v1_23.time_offset_utc.display = function(value)
  return "Time Offset UTC: "..value
end

-- Dissect: Time Offset UTC
tadawul_saudiexchange_xstream_tip_v1_23.time_offset_utc.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.time_offset_utc.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.time_offset_utc, range, text, display)
  return item, text
end

-- Time Offset UTC Targin (TOTa): String
-- UTC offset, in hours and minutes, for the connected distributed X-stream TIP dissemination server, used for the Heartbeat message.
tadawul_saudiexchange_xstream_tip_v1_23.time_offset_utc_targin = {}

-- Display: Time Offset UTC Targin
tadawul_saudiexchange_xstream_tip_v1_23.time_offset_utc_targin.display = function(value)
  return "Time Offset UTC Targin: "..value
end

-- Dissect: Time Offset UTC Targin
tadawul_saudiexchange_xstream_tip_v1_23.time_offset_utc_targin.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.time_offset_utc_targin.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.time_offset_utc_targin, range, text, display)
  return item, text
end

-- Timestamp Agreement (Ta): Time
-- Agreement time.
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_agreement = {}

-- Display: Timestamp Agreement
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_agreement.display = function(value)
  if #value == 6 then
    return "Timestamp Agreement: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Timestamp Agreement: "..value
end

-- Dissect: Timestamp Agreement
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_agreement.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.timestamp_agreement.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.timestamp_agreement, range, text, display)
  return item, text
end

-- Timestamp Cancel (TMc): Time
-- The timestamp at order cancel.
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_cancel = {}

-- Display: Timestamp Cancel
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_cancel.display = function(value)
  if #value == 6 then
    return "Timestamp Cancel: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Timestamp Cancel: "..value
end

-- Dissect: Timestamp Cancel
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_cancel.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.timestamp_cancel.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.timestamp_cancel, range, text, display)
  return item, text
end

-- Timestamp Dissemination (TDi): Time
-- Time when the trade was made public in the source system. In X-stream, this is immediate, so time of trade.
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_dissemination = {}

-- Display: Timestamp Dissemination
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_dissemination.display = function(value)
  if #value == 6 then
    return "Timestamp Dissemination: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Timestamp Dissemination: "..value
end

-- Dissect: Timestamp Dissemination
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_dissemination.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.timestamp_dissemination.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.timestamp_dissemination, range, text, display)
  return item, text
end

-- Timestamp Insert (TMp): Time
-- The timestamp at order insert.
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_insert = {}

-- Display: Timestamp Insert
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_insert.display = function(value)
  if #value == 6 then
    return "Timestamp Insert: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Timestamp Insert: "..value
end

-- Dissect: Timestamp Insert
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_insert.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.timestamp_insert.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.timestamp_insert, range, text, display)
  return item, text
end

-- Timestamp Update (TMu): Time
-- The timestamp at order update.
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_update = {}

-- Display: Timestamp Update
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_update.display = function(value)
  if #value == 6 then
    return "Timestamp Update: "..value:sub(1, 2)..":"..value:sub(3, 4)..":"..value:sub(5, 6)
  end
  return "Timestamp Update: "..value
end

-- Dissect: Timestamp Update
tadawul_saudiexchange_xstream_tip_v1_23.timestamp_update.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.timestamp_update.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.timestamp_update, range, text, display)
  return item, text
end

-- Title (TIt): String
-- The title of the disclosure. Character code is taken from the CharacterCode field.
tadawul_saudiexchange_xstream_tip_v1_23.title = {}

-- Display: Title
tadawul_saudiexchange_xstream_tip_v1_23.title.display = function(value)
  return "Title: "..value
end

-- Dissect: Title
tadawul_saudiexchange_xstream_tip_v1_23.title.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.title.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.title, range, text, display)
  return item, text
end

-- TNOA (ABm): Float
-- Time weighted total mid-point number of orders.
tadawul_saudiexchange_xstream_tip_v1_23.tnoa = {}

-- Display: TNOA
tadawul_saudiexchange_xstream_tip_v1_23.tnoa.display = function(value)
  return "TNOA: "..value
end

-- Dissect: TNOA
tadawul_saudiexchange_xstream_tip_v1_23.tnoa.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TNOA: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tnoa.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnoa, range, value, display)
  return item, text
end

-- TNOA Ask (ABa): Float
-- Time weighted total ask side number of orders.
tadawul_saudiexchange_xstream_tip_v1_23.tnoa_ask = {}

-- Display: TNOA Ask
tadawul_saudiexchange_xstream_tip_v1_23.tnoa_ask.display = function(value)
  return "TNOA Ask: "..value
end

-- Dissect: TNOA Ask
tadawul_saudiexchange_xstream_tip_v1_23.tnoa_ask.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TNOA Ask: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tnoa_ask.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnoa_ask, range, value, display)
  return item, text
end

-- TNOA Bid (ABb): Float
-- Time weighted total bid side number of orders.
tadawul_saudiexchange_xstream_tip_v1_23.tnoa_bid = {}

-- Display: TNOA Bid
tadawul_saudiexchange_xstream_tip_v1_23.tnoa_bid.display = function(value)
  return "TNOA Bid: "..value
end

-- Dissect: TNOA Bid
tadawul_saudiexchange_xstream_tip_v1_23.tnoa_bid.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TNOA Bid: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tnoa_bid.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnoa_bid, range, value, display)
  return item, text
end

-- TNOB (NBm): Float
-- Time weighted number of orders at best mid-point price.
tadawul_saudiexchange_xstream_tip_v1_23.tnob = {}

-- Display: TNOB
tadawul_saudiexchange_xstream_tip_v1_23.tnob.display = function(value)
  return "TNOB: "..value
end

-- Dissect: TNOB
tadawul_saudiexchange_xstream_tip_v1_23.tnob.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TNOB: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tnob.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnob, range, value, display)
  return item, text
end

-- TNOB Ask (NBa): Float
-- Time weighted number of orders at best ask price.
tadawul_saudiexchange_xstream_tip_v1_23.tnob_ask = {}

-- Display: TNOB Ask
tadawul_saudiexchange_xstream_tip_v1_23.tnob_ask.display = function(value)
  return "TNOB Ask: "..value
end

-- Dissect: TNOB Ask
tadawul_saudiexchange_xstream_tip_v1_23.tnob_ask.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TNOB Ask: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tnob_ask.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnob_ask, range, value, display)
  return item, text
end

-- TNOB Bid (NBb): Float
-- Time weighted number of orders at best bid price.
tadawul_saudiexchange_xstream_tip_v1_23.tnob_bid = {}

-- Display: TNOB Bid
tadawul_saudiexchange_xstream_tip_v1_23.tnob_bid.display = function(value)
  return "TNOB Bid: "..value
end

-- Dissect: TNOB Bid
tadawul_saudiexchange_xstream_tip_v1_23.tnob_bid.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TNOB Bid: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tnob_bid.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tnob_bid, range, value, display)
  return item, text
end

-- Total Issue (TIs): Float
-- Total issue.
tadawul_saudiexchange_xstream_tip_v1_23.total_issue = {}

-- Display: Total Issue
tadawul_saudiexchange_xstream_tip_v1_23.total_issue.display = function(value)
  return "Total Issue: "..value
end

-- Dissect: Total Issue
tadawul_saudiexchange_xstream_tip_v1_23.total_issue.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Total Issue: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.total_issue.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.total_issue, range, value, display)
  return item, text
end

-- Total Order Coverage (OCt): Float
-- Percentage of period time when the tradable security has had both bid and ask prices simulateously.
tadawul_saudiexchange_xstream_tip_v1_23.total_order_coverage = {}

-- Display: Total Order Coverage
tadawul_saudiexchange_xstream_tip_v1_23.total_order_coverage.display = function(value)
  return "Total Order Coverage: "..value
end

-- Dissect: Total Order Coverage
tadawul_saudiexchange_xstream_tip_v1_23.total_order_coverage.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Total Order Coverage: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.total_order_coverage.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.total_order_coverage, range, value, display)
  return item, text
end

-- Total Traded (TOt): Integer
-- The number of orderbooks in the list with trade activity during the current day.
tadawul_saudiexchange_xstream_tip_v1_23.total_traded = {}

-- Display: Total Traded
tadawul_saudiexchange_xstream_tip_v1_23.total_traded.display = function(value)
  return "Total Traded: "..value
end

-- Dissect: Total Traded
tadawul_saudiexchange_xstream_tip_v1_23.total_traded.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Total Traded: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.total_traded.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.total_traded, range, value, display)
  return item, text
end

-- Total Volume Ask (TVs): Float
-- Total time weighted volume of all orders on ask side.
tadawul_saudiexchange_xstream_tip_v1_23.total_volume_ask = {}

-- Display: Total Volume Ask
tadawul_saudiexchange_xstream_tip_v1_23.total_volume_ask.display = function(value)
  return "Total Volume Ask: "..value
end

-- Dissect: Total Volume Ask
tadawul_saudiexchange_xstream_tip_v1_23.total_volume_ask.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Total Volume Ask: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.total_volume_ask.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.total_volume_ask, range, value, display)
  return item, text
end

-- Total Volume Bid (TVb): Float
-- Total time weighted volume of all orders on buy side.
tadawul_saudiexchange_xstream_tip_v1_23.total_volume_bid = {}

-- Display: Total Volume Bid
tadawul_saudiexchange_xstream_tip_v1_23.total_volume_bid.display = function(value)
  return "Total Volume Bid: "..value
end

-- Dissect: Total Volume Bid
tadawul_saudiexchange_xstream_tip_v1_23.total_volume_bid.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Total Volume Bid: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.total_volume_bid.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.total_volume_bid, range, value, display)
  return item, text
end

-- Trade Buyer (Tb): String
-- Buyer name.
tadawul_saudiexchange_xstream_tip_v1_23.trade_buyer = {}

-- Display: Trade Buyer
tadawul_saudiexchange_xstream_tip_v1_23.trade_buyer.display = function(value)
  return "Trade Buyer: "..value
end

-- Dissect: Trade Buyer
tadawul_saudiexchange_xstream_tip_v1_23.trade_buyer.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.trade_buyer.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_buyer, range, text, display)
  return item, text
end

-- Trade Number (Tn): Integer
-- Trade number.
tadawul_saudiexchange_xstream_tip_v1_23.trade_number = {}

-- Display: Trade Number
tadawul_saudiexchange_xstream_tip_v1_23.trade_number.display = function(value)
  return "Trade Number: "..value
end

-- Dissect: Trade Number
tadawul_saudiexchange_xstream_tip_v1_23.trade_number.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Trade Number: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.trade_number.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_number, range, value, display)
  return item, text
end

-- Trade Report Type (TRt): Id
-- A trade resulting from automatic matching does not have a trade report type value. The trade report types available in Click are disseminated via the BasicDataTableEntry transaction. This field hence references the IdCode field of the table entry.
tadawul_saudiexchange_xstream_tip_v1_23.trade_report_type = {}

-- Display: Trade Report Type
tadawul_saudiexchange_xstream_tip_v1_23.trade_report_type.display = function(value)
  return "Trade Report Type: "..value
end

-- Dissect: Trade Report Type
tadawul_saudiexchange_xstream_tip_v1_23.trade_report_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Trade Report Type: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.trade_report_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_report_type, range, value, display)
  return item, text
end

-- Trade Seller (Ts): String
-- Seller.
tadawul_saudiexchange_xstream_tip_v1_23.trade_seller = {}

-- Display: Trade Seller
tadawul_saudiexchange_xstream_tip_v1_23.trade_seller.display = function(value)
  return "Trade Seller: "..value
end

-- Dissect: Trade Seller
tadawul_saudiexchange_xstream_tip_v1_23.trade_seller.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.trade_seller.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_seller, range, text, display)
  return item, text
end

-- Trade Type (Tt): Id
-- Trade type. Trade types are disseminated via the basic data table entry transaction.
tadawul_saudiexchange_xstream_tip_v1_23.trade_type = {}

-- Display: Trade Type
tadawul_saudiexchange_xstream_tip_v1_23.trade_type.display = function(value)
  return "Trade Type: "..value
end

-- Dissect: Trade Type
tadawul_saudiexchange_xstream_tip_v1_23.trade_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Trade Type: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.trade_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_type, range, value, display)
  return item, text
end

-- Trade Updates Average (Ua): YesNo
-- Trade updates average price.
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_average = {}

-- Display: Trade Updates Average
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_average.display = function(value)
  if value == "Y" then
    return "Trade Updates Average: ".."Yes (Y)"
  end
  if value == "N" then
    return "Trade Updates Average: ".."No (N)"
  end
  return "Trade Updates Average: "..value
end

-- Dissect: Trade Updates Average
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_average.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_average.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_updates_average, range, text, display)
  return item, text
end

-- Trade Updates High Low (Uh): YesNo
-- Trade updates high/low.
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_high_low = {}

-- Display: Trade Updates High Low
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_high_low.display = function(value)
  if value == "Y" then
    return "Trade Updates High Low: ".."Yes (Y)"
  end
  if value == "N" then
    return "Trade Updates High Low: ".."No (N)"
  end
  return "Trade Updates High Low: "..value
end

-- Dissect: Trade Updates High Low
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_high_low.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_high_low.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_updates_high_low, range, text, display)
  return item, text
end

-- Trade Updates Last Paid (Ul): YesNo
-- Trade updates last paid on orderbook.
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_last_paid = {}

-- Display: Trade Updates Last Paid
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_last_paid.display = function(value)
  if value == "Y" then
    return "Trade Updates Last Paid: ".."Yes (Y)"
  end
  if value == "N" then
    return "Trade Updates Last Paid: ".."No (N)"
  end
  return "Trade Updates Last Paid: "..value
end

-- Dissect: Trade Updates Last Paid
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_last_paid.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_last_paid.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_updates_last_paid, range, text, display)
  return item, text
end

-- Trade Updates Turnover (Uv): YesNo
-- Trade updates turnover for an orderbook.
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_turnover = {}

-- Display: Trade Updates Turnover
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_turnover.display = function(value)
  if value == "Y" then
    return "Trade Updates Turnover: ".."Yes (Y)"
  end
  if value == "N" then
    return "Trade Updates Turnover: ".."No (N)"
  end
  return "Trade Updates Turnover: "..value
end

-- Dissect: Trade Updates Turnover
tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_turnover.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_turnover.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_updates_turnover, range, text, display)
  return item, text
end

-- Traded Price (Tp): Float
-- Traded price.
tadawul_saudiexchange_xstream_tip_v1_23.traded_price = {}

-- Display: Traded Price
tadawul_saudiexchange_xstream_tip_v1_23.traded_price.display = function(value)
  return "Traded Price: "..value
end

-- Dissect: Traded Price
tadawul_saudiexchange_xstream_tip_v1_23.traded_price.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Traded Price: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.traded_price.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.traded_price, range, value, display)
  return item, text
end

-- Traded Quantity (Tq): Float
-- Traded quantity.
tadawul_saudiexchange_xstream_tip_v1_23.traded_quantity = {}

-- Display: Traded Quantity
tadawul_saudiexchange_xstream_tip_v1_23.traded_quantity.display = function(value)
  return "Traded Quantity: "..value
end

-- Dissect: Traded Quantity
tadawul_saudiexchange_xstream_tip_v1_23.traded_quantity.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Traded Quantity: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.traded_quantity.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.traded_quantity, range, value, display)
  return item, text
end

-- Traded Through Date (TTd): Date
-- The date the security will be de-listed.
tadawul_saudiexchange_xstream_tip_v1_23.traded_through_date = {}

-- Display: Traded Through Date
tadawul_saudiexchange_xstream_tip_v1_23.traded_through_date.display = function(value)
  if #value == 8 then
    return "Traded Through Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
  end
  return "Traded Through Date: "..value
end

-- Dissect: Traded Through Date
tadawul_saudiexchange_xstream_tip_v1_23.traded_through_date.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.traded_through_date.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.traded_through_date, range, text, display)
  return item, text
end

-- Traded Yield (Ty): Float
-- Traded yield.
tadawul_saudiexchange_xstream_tip_v1_23.traded_yield = {}

-- Display: Traded Yield
tadawul_saudiexchange_xstream_tip_v1_23.traded_yield.display = function(value)
  return "Traded Yield: "..value
end

-- Dissect: Traded Yield
tadawul_saudiexchange_xstream_tip_v1_23.traded_yield.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Traded Yield: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.traded_yield.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.traded_yield, range, value, display)
  return item, text
end

-- Trading Currency (CUt): String
-- Trading currency.
tadawul_saudiexchange_xstream_tip_v1_23.trading_currency = {}

-- Display: Trading Currency
tadawul_saudiexchange_xstream_tip_v1_23.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
tadawul_saudiexchange_xstream_tip_v1_23.trading_currency.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.trading_currency.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trading_currency, range, text, display)
  return item, text
end

-- Turnover Calculation Enabled (TCe): YesNo
-- Indicates if turnover calculation is enabled or not
tadawul_saudiexchange_xstream_tip_v1_23.turnover_calculation_enabled = {}

-- Display: Turnover Calculation Enabled
tadawul_saudiexchange_xstream_tip_v1_23.turnover_calculation_enabled.display = function(value)
  if value == "Y" then
    return "Turnover Calculation Enabled: ".."Yes (Y)"
  end
  if value == "N" then
    return "Turnover Calculation Enabled: ".."No (N)"
  end
  return "Turnover Calculation Enabled: "..value
end

-- Dissect: Turnover Calculation Enabled
tadawul_saudiexchange_xstream_tip_v1_23.turnover_calculation_enabled.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.turnover_calculation_enabled.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.turnover_calculation_enabled, range, text, display)
  return item, text
end

-- TVOA Ask Value (AAu): Float
-- Time weighted value total ask side.
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_ask_value = {}

-- Display: TVOA Ask Value
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_ask_value.display = function(value)
  return "TVOA Ask Value: "..value
end

-- Dissect: TVOA Ask Value
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_ask_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOA Ask Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_ask_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_ask_value, range, value, display)
  return item, text
end

-- TVOA Ask Volume (AAv): Float
-- Time weighted volume total ask side.
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_ask_volume = {}

-- Display: TVOA Ask Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_ask_volume.display = function(value)
  return "TVOA Ask Volume: "..value
end

-- Dissect: TVOA Ask Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_ask_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOA Ask Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_ask_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_ask_volume, range, value, display)
  return item, text
end

-- TVOA Bid Value (ABu): Float
-- Time weighted value total bid side.
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_bid_value = {}

-- Display: TVOA Bid Value
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_bid_value.display = function(value)
  return "TVOA Bid Value: "..value
end

-- Dissect: TVOA Bid Value
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_bid_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOA Bid Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_bid_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_bid_value, range, value, display)
  return item, text
end

-- TVOA Bid Volume (ABv): Float
-- Time weighted volume total bid side.
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_bid_volume = {}

-- Display: TVOA Bid Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_bid_volume.display = function(value)
  return "TVOA Bid Volume: "..value
end

-- Dissect: TVOA Bid Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_bid_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOA Bid Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_bid_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_bid_volume, range, value, display)
  return item, text
end

-- TVOA Value (AMu): Float
-- Time weighted value total mid-point.
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_value = {}

-- Display: TVOA Value
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_value.display = function(value)
  return "TVOA Value: "..value
end

-- Dissect: TVOA Value
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOA Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_value, range, value, display)
  return item, text
end

-- TVOA Volume (AMv): Float
-- Time weighted volume total mid-point.
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_volume = {}

-- Display: TVOA Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_volume.display = function(value)
  return "TVOA Volume: "..value
end

-- Dissect: TVOA Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvoa_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOA Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvoa_volume, range, value, display)
  return item, text
end

-- TVOB Ask Value (BAu): Float
-- Time weighted best ask price value.
tadawul_saudiexchange_xstream_tip_v1_23.tvob_ask_value = {}

-- Display: TVOB Ask Value
tadawul_saudiexchange_xstream_tip_v1_23.tvob_ask_value.display = function(value)
  return "TVOB Ask Value: "..value
end

-- Dissect: TVOB Ask Value
tadawul_saudiexchange_xstream_tip_v1_23.tvob_ask_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOB Ask Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvob_ask_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_ask_value, range, value, display)
  return item, text
end

-- TVOB Ask Volume (BAv): Float
-- Time weighted best ask price volume.
tadawul_saudiexchange_xstream_tip_v1_23.tvob_ask_volume = {}

-- Display: TVOB Ask Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvob_ask_volume.display = function(value)
  return "TVOB Ask Volume: "..value
end

-- Dissect: TVOB Ask Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvob_ask_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOB Ask Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvob_ask_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_ask_volume, range, value, display)
  return item, text
end

-- TVOB Bid Value (BBu): Float
-- Time weighted best bid price value.
tadawul_saudiexchange_xstream_tip_v1_23.tvob_bid_value = {}

-- Display: TVOB Bid Value
tadawul_saudiexchange_xstream_tip_v1_23.tvob_bid_value.display = function(value)
  return "TVOB Bid Value: "..value
end

-- Dissect: TVOB Bid Value
tadawul_saudiexchange_xstream_tip_v1_23.tvob_bid_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOB Bid Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvob_bid_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_bid_value, range, value, display)
  return item, text
end

-- TVOB Bid Volume (BBv): Float
-- Time weighted best bid price volume.
tadawul_saudiexchange_xstream_tip_v1_23.tvob_bid_volume = {}

-- Display: TVOB Bid Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvob_bid_volume.display = function(value)
  return "TVOB Bid Volume: "..value
end

-- Dissect: TVOB Bid Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvob_bid_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOB Bid Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvob_bid_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_bid_volume, range, value, display)
  return item, text
end

-- TVOB Value (BMu): Float
-- Time weighted best mid-point price value.
tadawul_saudiexchange_xstream_tip_v1_23.tvob_value = {}

-- Display: TVOB Value
tadawul_saudiexchange_xstream_tip_v1_23.tvob_value.display = function(value)
  return "TVOB Value: "..value
end

-- Dissect: TVOB Value
tadawul_saudiexchange_xstream_tip_v1_23.tvob_value.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOB Value: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvob_value.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_value, range, value, display)
  return item, text
end

-- TVOB Volume (BMv): Float
-- Time weighted best bid-point price volume.
tadawul_saudiexchange_xstream_tip_v1_23.tvob_volume = {}

-- Display: TVOB Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvob_volume.display = function(value)
  return "TVOB Volume: "..value
end

-- Dissect: TVOB Volume
tadawul_saudiexchange_xstream_tip_v1_23.tvob_volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVOB Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvob_volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvob_volume, range, value, display)
  return item, text
end

-- TVWAQ (WVq): Float
-- Time and value weighted average quotation.
tadawul_saudiexchange_xstream_tip_v1_23.tvwaq = {}

-- Display: TVWAQ
tadawul_saudiexchange_xstream_tip_v1_23.tvwaq.display = function(value)
  return "TVWAQ: "..value
end

-- Dissect: TVWAQ
tadawul_saudiexchange_xstream_tip_v1_23.tvwaq.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TVWAQ: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.tvwaq.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tvwaq, range, value, display)
  return item, text
end

-- TWAB Ask (WBa): Float
-- Time weighted average best ask price.
tadawul_saudiexchange_xstream_tip_v1_23.twab_ask = {}

-- Display: TWAB Ask
tadawul_saudiexchange_xstream_tip_v1_23.twab_ask.display = function(value)
  return "TWAB Ask: "..value
end

-- Dissect: TWAB Ask
tadawul_saudiexchange_xstream_tip_v1_23.twab_ask.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TWAB Ask: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.twab_ask.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.twab_ask, range, value, display)
  return item, text
end

-- TWAB Bid (WBb): Float
-- Time weighted average best bid price.
tadawul_saudiexchange_xstream_tip_v1_23.twab_bid = {}

-- Display: TWAB Bid
tadawul_saudiexchange_xstream_tip_v1_23.twab_bid.display = function(value)
  return "TWAB Bid: "..value
end

-- Dissect: TWAB Bid
tadawul_saudiexchange_xstream_tip_v1_23.twab_bid.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TWAB Bid: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.twab_bid.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.twab_bid, range, value, display)
  return item, text
end

-- TWAP (TWAp): Float
-- Time Weighted Average Price
tadawul_saudiexchange_xstream_tip_v1_23.twap = {}

-- Display: TWAP
tadawul_saudiexchange_xstream_tip_v1_23.twap.display = function(value)
  return "TWAP: "..value
end

-- Dissect: TWAP
tadawul_saudiexchange_xstream_tip_v1_23.twap.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TWAP: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.twap.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.twap, range, value, display)
  return item, text
end

-- TWAS (WAs): Float
-- Time weighted average spread.
tadawul_saudiexchange_xstream_tip_v1_23.twas = {}

-- Display: TWAS
tadawul_saudiexchange_xstream_tip_v1_23.twas.display = function(value)
  return "TWAS: "..value
end

-- Dissect: TWAS
tadawul_saudiexchange_xstream_tip_v1_23.twas.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "TWAS: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.twas.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.twas, range, value, display)
  return item, text
end

-- Unchanged Bids (Bu): Integer
-- Number of unchanged best bid prices compared to previous trading day.
tadawul_saudiexchange_xstream_tip_v1_23.unchanged_bids = {}

-- Display: Unchanged Bids
tadawul_saudiexchange_xstream_tip_v1_23.unchanged_bids.display = function(value)
  return "Unchanged Bids: "..value
end

-- Dissect: Unchanged Bids
tadawul_saudiexchange_xstream_tip_v1_23.unchanged_bids.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Unchanged Bids: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.unchanged_bids.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.unchanged_bids, range, value, display)
  return item, text
end

-- Unchanged Paid (Pu): Integer
-- Number of unchanged last prices compared to previous trading day.
tadawul_saudiexchange_xstream_tip_v1_23.unchanged_paid = {}

-- Display: Unchanged Paid
tadawul_saudiexchange_xstream_tip_v1_23.unchanged_paid.display = function(value)
  return "Unchanged Paid: "..value
end

-- Dissect: Unchanged Paid
tadawul_saudiexchange_xstream_tip_v1_23.unchanged_paid.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Unchanged Paid: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.unchanged_paid.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.unchanged_paid, range, value, display)
  return item, text
end

-- Underlying Id (ULi): Id
-- Refers to the idCode of the underlying tradable security.
tadawul_saudiexchange_xstream_tip_v1_23.underlying_id = {}

-- Display: Underlying Id
tadawul_saudiexchange_xstream_tip_v1_23.underlying_id.display = function(value)
  return "Underlying Id: "..value
end

-- Dissect: Underlying Id
tadawul_saudiexchange_xstream_tip_v1_23.underlying_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Underlying Id: not a number: "..text)
    return
  end
  value = UInt64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.underlying_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.underlying_id, range, value, display)
  return item, text
end

-- Underlying Instrument Type (ULt): UnderlyingInstrumentType
-- Underlying instrument type.
tadawul_saudiexchange_xstream_tip_v1_23.underlying_instrument_type = {}

-- Display: Underlying Instrument Type
tadawul_saudiexchange_xstream_tip_v1_23.underlying_instrument_type.display = function(value)
  if value == "1" then
    return "Underlying Instrument Type: ".."Share (1)"
  end
  if value == "2" then
    return "Underlying Instrument Type: ".."Derivative (2)"
  end
  if value == "3" then
    return "Underlying Instrument Type: ".."Right (3)"
  end
  if value == "4" then
    return "Underlying Instrument Type: ".."Bond (4)"
  end
  if value == "5" then
    return "Underlying Instrument Type: ".."Unit Trust Certificate (5)"
  end
  if value == "6" then
    return "Underlying Instrument Type: ".."Exchange Traded Fund (6)"
  end
  if value == "7" then
    return "Underlying Instrument Type: ".."Rate (7)"
  end
  if value == "8" then
    return "Underlying Instrument Type: ".."Standard Combination (8)"
  end
  if value == "9" then
    return "Underlying Instrument Type: ".."Miscellaneous (9)"
  end
  if value == "10" then
    return "Underlying Instrument Type: ".."Index (10)"
  end
  return "Underlying Instrument Type: ".."Unknown ("..value..")"
end

-- Dissect: Underlying Instrument Type
tadawul_saudiexchange_xstream_tip_v1_23.underlying_instrument_type.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Underlying Instrument Type: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.underlying_instrument_type.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.underlying_instrument_type, range, value, display)
  return item, text
end

-- Units Outstanding (UOs): Float
-- No. of units outstanding.
tadawul_saudiexchange_xstream_tip_v1_23.units_outstanding = {}

-- Display: Units Outstanding
tadawul_saudiexchange_xstream_tip_v1_23.units_outstanding.display = function(value)
  return "Units Outstanding: "..value
end

-- Dissect: Units Outstanding
tadawul_saudiexchange_xstream_tip_v1_23.units_outstanding.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Units Outstanding: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.units_outstanding.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.units_outstanding, range, value, display)
  return item, text
end

-- Update Code (Uc): UpdateCode
-- Update code. The update code declares how the data has been modified. For Basic Data the data will be stated as unchanged if no update, insert, or delete was made during the last trading day in the source system from which the information is received by X-stream TIP. Note that if the update codes is Delete (3), the mandatory fields may not all be adequate/relevant.
tadawul_saudiexchange_xstream_tip_v1_23.update_code = {}

-- Display: Update Code
tadawul_saudiexchange_xstream_tip_v1_23.update_code.display = function(value)
  if value == "1" then
    return "Update Code: ".."Insert (1)"
  end
  if value == "2" then
    return "Update Code: ".."Update (2)"
  end
  if value == "3" then
    return "Update Code: ".."Deleted (3)"
  end
  if value == "4" then
    return "Update Code: ".."Unchanged (4)"
  end
  return "Update Code: ".."Unknown ("..value..")"
end

-- Dissect: Update Code
tadawul_saudiexchange_xstream_tip_v1_23.update_code.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Update Code: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.update_code.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.update_code, range, value, display)
  return item, text
end

-- Urgency (Ur): Urgency
-- Message urgency
tadawul_saudiexchange_xstream_tip_v1_23.urgency = {}

-- Display: Urgency
tadawul_saudiexchange_xstream_tip_v1_23.urgency.display = function(value)
  if value == "1" then
    return "Urgency: ".."Normal (1)"
  end
  if value == "2" then
    return "Urgency: ".."Flash (2)"
  end
  return "Urgency: ".."Unknown ("..value..")"
end

-- Dissect: Urgency
tadawul_saudiexchange_xstream_tip_v1_23.urgency.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Urgency: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.urgency.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.urgency, range, value, display)
  return item, text
end

-- URL (URl): String
-- An URL to additional information.
tadawul_saudiexchange_xstream_tip_v1_23.url = {}

-- Display: URL
tadawul_saudiexchange_xstream_tip_v1_23.url.display = function(value)
  return "URL: "..value
end

-- Dissect: URL
tadawul_saudiexchange_xstream_tip_v1_23.url.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.url.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.url, range, text, display)
  return item, text
end

-- User Id (UId): String
-- Customer account id.
tadawul_saudiexchange_xstream_tip_v1_23.user_id = {}

-- Display: User Id
tadawul_saudiexchange_xstream_tip_v1_23.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
tadawul_saudiexchange_xstream_tip_v1_23.user_id.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.user_id.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.user_id, range, text, display)
  return item, text
end

-- Value Currency (CUv): String
-- The currency in the dividend (cross curency rates)
tadawul_saudiexchange_xstream_tip_v1_23.value_currency = {}

-- Display: Value Currency
tadawul_saudiexchange_xstream_tip_v1_23.value_currency.display = function(value)
  return "Value Currency: "..value
end

-- Dissect: Value Currency
tadawul_saudiexchange_xstream_tip_v1_23.value_currency.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.value_currency.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.value_currency, range, text, display)
  return item, text
end

-- Value Ratio (VRa): Integer
-- Ratio for value currency.
tadawul_saudiexchange_xstream_tip_v1_23.value_ratio = {}

-- Display: Value Ratio
tadawul_saudiexchange_xstream_tip_v1_23.value_ratio.display = function(value)
  return "Value Ratio: "..value
end

-- Dissect: Value Ratio
tadawul_saudiexchange_xstream_tip_v1_23.value_ratio.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Value Ratio: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.value_ratio.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.value_ratio, range, value, display)
  return item, text
end

-- Volume (v): Float
-- Volume.
tadawul_saudiexchange_xstream_tip_v1_23.volume = {}

-- Display: Volume
tadawul_saudiexchange_xstream_tip_v1_23.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
tadawul_saudiexchange_xstream_tip_v1_23.volume.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Volume: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.volume.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.volume, range, value, display)
  return item, text
end

-- Volume Dimension (VOd): VolumeDimension
-- Volume dimension
tadawul_saudiexchange_xstream_tip_v1_23.volume_dimension = {}

-- Display: Volume Dimension
tadawul_saudiexchange_xstream_tip_v1_23.volume_dimension.display = function(value)
  if value == "1" then
    return "Volume Dimension: ".."Quantity (1)"
  end
  if value == "2" then
    return "Volume Dimension: ".."Nominal (2)"
  end
  return "Volume Dimension: ".."Unknown ("..value..")"
end

-- Dissect: Volume Dimension
tadawul_saudiexchange_xstream_tip_v1_23.volume_dimension.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Volume Dimension: not a number: "..text)
    return
  end
  value = Int64.new(value)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.volume_dimension.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.volume_dimension, range, value, display)
  return item, text
end

-- Voting Power (VPo): Float
-- Voting power.
tadawul_saudiexchange_xstream_tip_v1_23.voting_power = {}

-- Display: Voting Power
tadawul_saudiexchange_xstream_tip_v1_23.voting_power.display = function(value)
  return "Voting Power: "..value
end

-- Dissect: Voting Power
tadawul_saudiexchange_xstream_tip_v1_23.voting_power.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Voting Power: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.voting_power.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.voting_power, range, value, display)
  return item, text
end

-- XML Data Exists (XMl): YesNo
-- XML disclosure is transmitted if this tag is present.
tadawul_saudiexchange_xstream_tip_v1_23.xml_data_exists = {}

-- Display: XML Data Exists
tadawul_saudiexchange_xstream_tip_v1_23.xml_data_exists.display = function(value)
  if value == "Y" then
    return "XML Data Exists: ".."Yes (Y)"
  end
  if value == "N" then
    return "XML Data Exists: ".."No (N)"
  end
  return "XML Data Exists: "..value
end

-- Dissect: XML Data Exists
tadawul_saudiexchange_xstream_tip_v1_23.xml_data_exists.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xml_data_exists.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xml_data_exists, range, text, display)
  return item, text
end

-- Yearly Coupon Frequence (YCf): Float
-- Defines the frequency of coupons (the cash flow or capitalization of interest). Specified as no of coupons per year (2 = half year coupons, 0.5 biannual coupons).
tadawul_saudiexchange_xstream_tip_v1_23.yearly_coupon_frequence = {}

-- Display: Yearly Coupon Frequence
tadawul_saudiexchange_xstream_tip_v1_23.yearly_coupon_frequence.display = function(value)
  return "Yearly Coupon Frequence: "..value
end

-- Dissect: Yearly Coupon Frequence
tadawul_saudiexchange_xstream_tip_v1_23.yearly_coupon_frequence.dissect = function(buffer, offset, size, packet, parent)
  local range = buffer(offset, size)
  local text = tadawul_saudiexchange_xstream_tip_v1_23.tip_text(range)
  local value = tonumber(text)
  if value == nil then
    parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.invalid_value, range, "Yearly Coupon Frequence: not a number: "..text)
    return
  end
  local display = tadawul_saudiexchange_xstream_tip_v1_23.yearly_coupon_frequence.display(text)
  local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.yearly_coupon_frequence, range, value, display)
  return item, text
end

-- Tag dispatch: wire code to tag
tadawul_saudiexchange_xstream_tip_v1_23.tags = {
  ["AAu"] = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_ask_value,
  ["AAv"] = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_ask_volume,
  ["ABa"] = tadawul_saudiexchange_xstream_tip_v1_23.tnoa_ask,
  ["ABb"] = tadawul_saudiexchange_xstream_tip_v1_23.tnoa_bid,
  ["ABm"] = tadawul_saudiexchange_xstream_tip_v1_23.tnoa,
  ["ABu"] = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_bid_value,
  ["ABv"] = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_bid_volume,
  ["ACp"] = tadawul_saudiexchange_xstream_tip_v1_23.adjusted_closing_price,
  ["AIa"] = tadawul_saudiexchange_xstream_tip_v1_23.accrued_interest_amount,
  ["AIn"] = tadawul_saudiexchange_xstream_tip_v1_23.accrued_interest,
  ["AIs"] = tadawul_saudiexchange_xstream_tip_v1_23.issued_amount,
  ["AMu"] = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_value,
  ["AMv"] = tadawul_saudiexchange_xstream_tip_v1_23.tvoa_volume,
  ["ANt"] = tadawul_saudiexchange_xstream_tip_v1_23.number_of_trades,
  ["AOs"] = tadawul_saudiexchange_xstream_tip_v1_23.outstanding_amount,
  ["APl"] = tadawul_saudiexchange_xstream_tip_v1_23.ask_price_at_level1,
  ["AYa"] = tadawul_saudiexchange_xstream_tip_v1_23.ask_yield_at_level1,
  ["Am"] = tadawul_saudiexchange_xstream_tip_v1_23.amount,
  ["Aq"] = tadawul_saudiexchange_xstream_tip_v1_23.accumulated_volume,
  ["At"] = tadawul_saudiexchange_xstream_tip_v1_23.accumulated_turnover,
  ["Av"] = tadawul_saudiexchange_xstream_tip_v1_23.average_volume,
  ["BAa"] = tadawul_saudiexchange_xstream_tip_v1_23.bai_all,
  ["BAb"] = tadawul_saudiexchange_xstream_tip_v1_23.bai_best,
  ["BAu"] = tadawul_saudiexchange_xstream_tip_v1_23.tvob_ask_value,
  ["BAv"] = tadawul_saudiexchange_xstream_tip_v1_23.tvob_ask_volume,
  ["BBu"] = tadawul_saudiexchange_xstream_tip_v1_23.tvob_bid_value,
  ["BBv"] = tadawul_saudiexchange_xstream_tip_v1_23.tvob_bid_volume,
  ["BIc"] = tadawul_saudiexchange_xstream_tip_v1_23.bic_code,
  ["BLi"] = tadawul_saudiexchange_xstream_tip_v1_23.block_id,
  ["BMu"] = tadawul_saudiexchange_xstream_tip_v1_23.tvob_value,
  ["BMv"] = tadawul_saudiexchange_xstream_tip_v1_23.tvob_volume,
  ["BPr"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_price_at_level1,
  ["BRa"] = tadawul_saudiexchange_xstream_tip_v1_23.base_ratio,
  ["BSEl"] = tadawul_saudiexchange_xstream_tip_v1_23.buy_or_sell,
  ["BTy"] = tadawul_saudiexchange_xstream_tip_v1_23.bond_type,
  ["BWb"] = tadawul_saudiexchange_xstream_tip_v1_23.bevwap_bid,
  ["BWs"] = tadawul_saudiexchange_xstream_tip_v1_23.bevwap_ask,
  ["BYd"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_diff,
  ["BYl"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_at_level1,
  ["Bm"] = tadawul_saudiexchange_xstream_tip_v1_23.minus_bids,
  ["Bp"] = tadawul_saudiexchange_xstream_tip_v1_23.plus_bids,
  ["Br"] = tadawul_saudiexchange_xstream_tip_v1_23.book_ratio,
  ["Bu"] = tadawul_saudiexchange_xstream_tip_v1_23.unchanged_bids,
  ["CAp"] = tadawul_saudiexchange_xstream_tip_v1_23.market_cap,
  ["CAv"] = tadawul_saudiexchange_xstream_tip_v1_23.current_adjusted_value,
  ["CCCp"] = tadawul_saudiexchange_xstream_tip_v1_23.currency_converted_closing_price,
  ["CCMc"] = tadawul_saudiexchange_xstream_tip_v1_23.currency_converted_market_cap,
  ["CCo"] = tadawul_saudiexchange_xstream_tip_v1_23.cash_component,
  ["CDLv"] = tadawul_saudiexchange_xstream_tip_v1_23.code_level,
  ["CDi"] = tadawul_saudiexchange_xstream_tip_v1_23.security_group_id,
  ["CFIc"] = tadawul_saudiexchange_xstream_tip_v1_23.cfi_code,
  ["CFq"] = tadawul_saudiexchange_xstream_tip_v1_23.coupon_frequency,
  ["CHc"] = tadawul_saudiexchange_xstream_tip_v1_23.character_code,
  ["CIa"] = tadawul_saudiexchange_xstream_tip_v1_23.ci_ask,
  ["CIb"] = tadawul_saudiexchange_xstream_tip_v1_23.ci_bid,
  ["CLi"] = tadawul_saudiexchange_xstream_tip_v1_23.currency_list,
  ["CNy"] = tadawul_saudiexchange_xstream_tip_v1_23.country,
  ["CPFr"] = tadawul_saudiexchange_xstream_tip_v1_23.calc_price_from_rate,
  ["CRd"] = tadawul_saudiexchange_xstream_tip_v1_23.coupon_record_date,
  ["CSRc"] = tadawul_saudiexchange_xstream_tip_v1_23.calc_source,
  ["CSz"] = tadawul_saudiexchange_xstream_tip_v1_23.contract_size,
  ["CUb"] = tadawul_saudiexchange_xstream_tip_v1_23.base_currency,
  ["CUi"] = tadawul_saudiexchange_xstream_tip_v1_23.issue_currency,
  ["CUt"] = tadawul_saudiexchange_xstream_tip_v1_23.trading_currency,
  ["CUv"] = tadawul_saudiexchange_xstream_tip_v1_23.value_currency,
  ["CUx"] = tadawul_saudiexchange_xstream_tip_v1_23.index_currency,
  ["CVp"] = tadawul_saudiexchange_xstream_tip_v1_23.conversion_price,
  ["Cc"] = tadawul_saudiexchange_xstream_tip_v1_23.calc_convention,
  ["Cf"] = tadawul_saudiexchange_xstream_tip_v1_23.correction_factor,
  ["DCm"] = tadawul_saudiexchange_xstream_tip_v1_23.day_count_method,
  ["DDIs"] = tadawul_saudiexchange_xstream_tip_v1_23.disclosure_text,
  ["DDn"] = tadawul_saudiexchange_xstream_tip_v1_23.diff_day_nom,
  ["DFc"] = tadawul_saudiexchange_xstream_tip_v1_23.days_to_first_cash_flow,
  ["DFp"] = tadawul_saudiexchange_xstream_tip_v1_23.days_in_first_period,
  ["DFy"] = tadawul_saudiexchange_xstream_tip_v1_23.dividend_from_year,
  ["DIOp"] = tadawul_saudiexchange_xstream_tip_v1_23.days_in_odd_period,
  ["DIc"] = tadawul_saudiexchange_xstream_tip_v1_23.dividend_currency,
  ["DId"] = tadawul_saudiexchange_xstream_tip_v1_23.dividend_date,
  ["DIl"] = tadawul_saudiexchange_xstream_tip_v1_23.dividend,
  ["DIs"] = tadawul_saudiexchange_xstream_tip_v1_23.date_of_issue,
  ["DIt"] = tadawul_saudiexchange_xstream_tip_v1_23.disclosure_type,
  ["DLo"] = tadawul_saudiexchange_xstream_tip_v1_23.lottery_date,
  ["DMa"] = tadawul_saudiexchange_xstream_tip_v1_23.maturity_date,
  ["DMn"] = tadawul_saudiexchange_xstream_tip_v1_23.diff12_mon_nom,
  ["DNc"] = tadawul_saudiexchange_xstream_tip_v1_23.next_coupon_date,
  ["DRc"] = tadawul_saudiexchange_xstream_tip_v1_23.record_date,
  ["DSId"] = tadawul_saudiexchange_xstream_tip_v1_23.disclosure_id,
  ["DSt"] = tadawul_saudiexchange_xstream_tip_v1_23.start_date,
  ["DTa"] = tadawul_saudiexchange_xstream_tip_v1_23.dividend_date_announcement,
  ["DTo"] = tadawul_saudiexchange_xstream_tip_v1_23.days_to_odd,
  ["DTp"] = tadawul_saudiexchange_xstream_tip_v1_23.dividend_payment_date,
  ["DTr"] = tadawul_saudiexchange_xstream_tip_v1_23.dividend_date_record,
  ["DTy"] = tadawul_saudiexchange_xstream_tip_v1_23.derivative_type,
  ["DXMl"] = tadawul_saudiexchange_xstream_tip_v1_23.disclosure_xml,
  ["DXt"] = tadawul_saudiexchange_xstream_tip_v1_23.exercise_type,
  ["DYn"] = tadawul_saudiexchange_xstream_tip_v1_23.diff_year_nom,
  ["Dd"] = tadawul_saudiexchange_xstream_tip_v1_23.diff_day_per,
  ["Dm"] = tadawul_saudiexchange_xstream_tip_v1_23.diff12_mon_per,
  ["Dt"] = tadawul_saudiexchange_xstream_tip_v1_23.date,
  ["Du"] = tadawul_saudiexchange_xstream_tip_v1_23.duration,
  ["Dx"] = tadawul_saudiexchange_xstream_tip_v1_23.date_exec,
  ["Dy"] = tadawul_saudiexchange_xstream_tip_v1_23.diff_year_per,
  ["ELm"] = tadawul_saudiexchange_xstream_tip_v1_23.early_late_maturity,
  ["EOd"] = tadawul_saudiexchange_xstream_tip_v1_23.end_of_day,
  ["EXt"] = tadawul_saudiexchange_xstream_tip_v1_23.expected_release_time,
  ["En"] = tadawul_saudiexchange_xstream_tip_v1_23.end_sequence_number,
  ["FDt"] = tadawul_saudiexchange_xstream_tip_v1_23.fixing_date,
  ["FIx"] = tadawul_saudiexchange_xstream_tip_v1_23.fixing,
  ["FSd"] = tadawul_saudiexchange_xstream_tip_v1_23.forward_settlement_date,
  ["FXRt"] = tadawul_saudiexchange_xstream_tip_v1_23.cross_rate,
  ["Fv"] = tadawul_saudiexchange_xstream_tip_v1_23.face_value,
  ["GSi"] = tadawul_saudiexchange_xstream_tip_v1_23.group_source_id,
  ["HPLd"] = tadawul_saudiexchange_xstream_tip_v1_23.high_price_life_date,
  ["HPMd"] = tadawul_saudiexchange_xstream_tip_v1_23.high_price_month_date,
  ["HPYd"] = tadawul_saudiexchange_xstream_tip_v1_23.high_price_year_date,
  ["HPl"] = tadawul_saudiexchange_xstream_tip_v1_23.high_price_life,
  ["HPm"] = tadawul_saudiexchange_xstream_tip_v1_23.high_price_month,
  ["HPw"] = tadawul_saudiexchange_xstream_tip_v1_23.high_price52_week,
  ["HPy"] = tadawul_saudiexchange_xstream_tip_v1_23.high_price_year,
  ["HYl"] = tadawul_saudiexchange_xstream_tip_v1_23.high_yield_life,
  ["HYm"] = tadawul_saudiexchange_xstream_tip_v1_23.high_yield_month,
  ["HYy"] = tadawul_saudiexchange_xstream_tip_v1_23.high_yield_year,
  ["Ha"] = tadawul_saudiexchange_xstream_tip_v1_23.has_amortization,
  ["IBb"] = tadawul_saudiexchange_xstream_tip_v1_23.is_basic_bond,
  ["ICa"] = tadawul_saudiexchange_xstream_tip_v1_23.index_coupon_adjustment,
  ["IDXFm"] = tadawul_saudiexchange_xstream_tip_v1_23.index_factor_multiplier,
  ["IDXf"] = tadawul_saudiexchange_xstream_tip_v1_23.index_factor,
  ["IDo"] = tadawul_saudiexchange_xstream_tip_v1_23.id_orderbook,
  ["IDt"] = tadawul_saudiexchange_xstream_tip_v1_23.interest_day_type,
  ["IFd"] = tadawul_saudiexchange_xstream_tip_v1_23.interest_from_date,
  ["INi"] = tadawul_saudiexchange_xstream_tip_v1_23.instrument_source_id,
  ["INn"] = tadawul_saudiexchange_xstream_tip_v1_23.instrument_name,
  ["ISOc"] = tadawul_saudiexchange_xstream_tip_v1_23.is_official_closing_price,
  ["ISOt"] = tadawul_saudiexchange_xstream_tip_v1_23.is_official_closing_turnover,
  ["ISi"] = tadawul_saudiexchange_xstream_tip_v1_23.issuer_id,
  ["ISn"] = tadawul_saudiexchange_xstream_tip_v1_23.isin,
  ["ISs"] = tadawul_saudiexchange_xstream_tip_v1_23.issuer_sign,
  ["ISu"] = tadawul_saudiexchange_xstream_tip_v1_23.instrument_identifier_type,
  ["IUs"] = tadawul_saudiexchange_xstream_tip_v1_23.isin_used,
  ["Ib"] = tadawul_saudiexchange_xstream_tip_v1_23.is_benchmark,
  ["LAc"] = tadawul_saudiexchange_xstream_tip_v1_23.language_code,
  ["LAn"] = tadawul_saudiexchange_xstream_tip_v1_23.language,
  ["LCOd"] = tadawul_saudiexchange_xstream_tip_v1_23.last_coupon_date,
  ["LCd"] = tadawul_saudiexchange_xstream_tip_v1_23.listed_change_date,
  ["LCy"] = tadawul_saudiexchange_xstream_tip_v1_23.list_currency,
  ["LDa"] = tadawul_saudiexchange_xstream_tip_v1_23.listing_date,
  ["LDb"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_level_deleted,
  ["LDs"] = tadawul_saudiexchange_xstream_tip_v1_23.ask_level_deleted,
  ["LLd"] = tadawul_saudiexchange_xstream_tip_v1_23.last_login_date,
  ["LMc"] = tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_classes,
  ["LMg"] = tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_coverages,
  ["LMv"] = tadawul_saudiexchange_xstream_tip_v1_23.local_round_trip_costs,
  ["LNk"] = tadawul_saudiexchange_xstream_tip_v1_23.links,
  ["LNo"] = tadawul_saudiexchange_xstream_tip_v1_23.shares_listed,
  ["LOp"] = tadawul_saudiexchange_xstream_tip_v1_23.low_price,
  ["LOt"] = tadawul_saudiexchange_xstream_tip_v1_23.round_lot,
  ["LPLd"] = tadawul_saudiexchange_xstream_tip_v1_23.low_price_life_date,
  ["LPMd"] = tadawul_saudiexchange_xstream_tip_v1_23.low_price_month_date,
  ["LPYd"] = tadawul_saudiexchange_xstream_tip_v1_23.low_price_year_date,
  ["LPd"] = tadawul_saudiexchange_xstream_tip_v1_23.last_paid_date,
  ["LPl"] = tadawul_saudiexchange_xstream_tip_v1_23.low_price_life,
  ["LPm"] = tadawul_saudiexchange_xstream_tip_v1_23.low_price_month,
  ["LPw"] = tadawul_saudiexchange_xstream_tip_v1_23.low_price52_week,
  ["LPy"] = tadawul_saudiexchange_xstream_tip_v1_23.low_price_year,
  ["LTRp"] = tadawul_saudiexchange_xstream_tip_v1_23.last_trade_report_price,
  ["LTRq"] = tadawul_saudiexchange_xstream_tip_v1_23.last_trade_report_quantity,
  ["LTd"] = tadawul_saudiexchange_xstream_tip_v1_23.last_traded_date,
  ["LTv"] = tadawul_saudiexchange_xstream_tip_v1_23.last_trade_volume,
  ["LTy"] = tadawul_saudiexchange_xstream_tip_v1_23.loan_type,
  ["LYl"] = tadawul_saudiexchange_xstream_tip_v1_23.low_yield_life,
  ["LYm"] = tadawul_saudiexchange_xstream_tip_v1_23.low_yield_month,
  ["LYy"] = tadawul_saudiexchange_xstream_tip_v1_23.low_yield_year,
  ["Ln"] = tadawul_saudiexchange_xstream_tip_v1_23.loan_number,
  ["Lt"] = tadawul_saudiexchange_xstream_tip_v1_23.is_latest_trade,
  ["MAh"] = tadawul_saudiexchange_xstream_tip_v1_23.maturity_high,
  ["MAl"] = tadawul_saudiexchange_xstream_tip_v1_23.maturity_low,
  ["MCa"] = tadawul_saudiexchange_xstream_tip_v1_23.market_capital,
  ["MHa"] = tadawul_saudiexchange_xstream_tip_v1_23.min_holding_amount,
  ["MKTt"] = tadawul_saudiexchange_xstream_tip_v1_23.market_type,
  ["MSt"] = tadawul_saudiexchange_xstream_tip_v1_23.market_state_code,
  ["Mr"] = tadawul_saudiexchange_xstream_tip_v1_23.margin_rate,
  ["Mv"] = tadawul_saudiexchange_xstream_tip_v1_23.maturity_value,
  ["NAl"] = tadawul_saudiexchange_xstream_tip_v1_23.name_local,
  ["NAm"] = tadawul_saudiexchange_xstream_tip_v1_23.name,
  ["NAv"] = tadawul_saudiexchange_xstream_tip_v1_23.net_asset_value,
  ["NBa"] = tadawul_saudiexchange_xstream_tip_v1_23.tnob_ask,
  ["NBb"] = tadawul_saudiexchange_xstream_tip_v1_23.tnob_bid,
  ["NBm"] = tadawul_saudiexchange_xstream_tip_v1_23.tnob,
  ["NDVf"] = tadawul_saudiexchange_xstream_tip_v1_23.minimum_negotiated_deal_value,
  ["NHl"] = tadawul_saudiexchange_xstream_tip_v1_23.head_line,
  ["NMv"] = tadawul_saudiexchange_xstream_tip_v1_23.nominal_value,
  ["NOCf"] = tadawul_saudiexchange_xstream_tip_v1_23.number_of_cash_flows,
  ["NOp"] = tadawul_saudiexchange_xstream_tip_v1_23.number_of_periods,
  ["NOt"] = tadawul_saudiexchange_xstream_tip_v1_23.news_object_type,
  ["NRd"] = tadawul_saudiexchange_xstream_tip_v1_23.no_record_days,
  ["NTy"] = tadawul_saudiexchange_xstream_tip_v1_23.news_type,
  ["NWi"] = tadawul_saudiexchange_xstream_tip_v1_23.news_id,
  ["Na"] = tadawul_saudiexchange_xstream_tip_v1_23.ask_orders_at_level,
  ["Nb"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_orders_at_level,
  ["OAb"] = tadawul_saudiexchange_xstream_tip_v1_23.outstanding_amount_bb,
  ["OBt"] = tadawul_saudiexchange_xstream_tip_v1_23.object_type,
  ["OCa"] = tadawul_saudiexchange_xstream_tip_v1_23.ask_order_coverage,
  ["OCb"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_order_coverage,
  ["OCr"] = tadawul_saudiexchange_xstream_tip_v1_23.official_currency_rates,
  ["OCt"] = tadawul_saudiexchange_xstream_tip_v1_23.total_order_coverage,
  ["OCv"] = tadawul_saudiexchange_xstream_tip_v1_23.official_closing_value,
  ["OFXr"] = tadawul_saudiexchange_xstream_tip_v1_23.official_rate,
  ["OSi"] = tadawul_saudiexchange_xstream_tip_v1_23.orderbook_source_id,
  ["OSt"] = tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_code,
  ["Of"] = tadawul_saudiexchange_xstream_tip_v1_23.orderbook_flush,
  ["Ok"] = tadawul_saudiexchange_xstream_tip_v1_23.order_key,
  ["Opi"] = tadawul_saudiexchange_xstream_tip_v1_23.open_interest,
  ["Os"] = tadawul_saudiexchange_xstream_tip_v1_23.outside_spread,
  ["PAi"] = tadawul_saudiexchange_xstream_tip_v1_23.parent_id,
  ["PAr"] = tadawul_saudiexchange_xstream_tip_v1_23.participant,
  ["PCOd"] = tadawul_saudiexchange_xstream_tip_v1_23.prev_coupon_date,
  ["PDd"] = tadawul_saudiexchange_xstream_tip_v1_23.proposed_dividend,
  ["PDe"] = tadawul_saudiexchange_xstream_tip_v1_23.primary_dealer,
  ["PLp"] = tadawul_saudiexchange_xstream_tip_v1_23.diff_last_price_percent,
  ["POf"] = tadawul_saudiexchange_xstream_tip_v1_23.official_closing_price,
  ["POk"] = tadawul_saudiexchange_xstream_tip_v1_23.order_key_prev,
  ["POm"] = tadawul_saudiexchange_xstream_tip_v1_23.ocp_calc_method,
  ["POp"] = tadawul_saudiexchange_xstream_tip_v1_23.ocp_calc_period,
  ["POt"] = tadawul_saudiexchange_xstream_tip_v1_23.population_type,
  ["PRt"] = tadawul_saudiexchange_xstream_tip_v1_23.price_type,
  ["PSp"] = tadawul_saudiexchange_xstream_tip_v1_23.period_stop,
  ["PSt"] = tadawul_saudiexchange_xstream_tip_v1_23.period_start,
  ["PTy"] = tadawul_saudiexchange_xstream_tip_v1_23.publication_type,
  ["PWd"] = tadawul_saudiexchange_xstream_tip_v1_23.password,
  ["Pa"] = tadawul_saudiexchange_xstream_tip_v1_23.average_price,
  ["Pd"] = tadawul_saudiexchange_xstream_tip_v1_23.diff_last_price,
  ["Pf"] = tadawul_saudiexchange_xstream_tip_v1_23.first_price,
  ["Ph"] = tadawul_saudiexchange_xstream_tip_v1_23.high_price,
  ["Pl"] = tadawul_saudiexchange_xstream_tip_v1_23.last_price,
  ["Pm"] = tadawul_saudiexchange_xstream_tip_v1_23.minus_paid,
  ["Po"] = tadawul_saudiexchange_xstream_tip_v1_23.position,
  ["Pp"] = tadawul_saudiexchange_xstream_tip_v1_23.plus_paid,
  ["Pr"] = tadawul_saudiexchange_xstream_tip_v1_23.price_earnings_ratio,
  ["Pu"] = tadawul_saudiexchange_xstream_tip_v1_23.unchanged_paid,
  ["Py"] = tadawul_saudiexchange_xstream_tip_v1_23.price_yield,
  ["QDAy"] = tadawul_saudiexchange_xstream_tip_v1_23.request_date,
  ["QSCo"] = tadawul_saudiexchange_xstream_tip_v1_23.scope,
  ["Qt"] = tadawul_saudiexchange_xstream_tip_v1_23.request_type,
  ["RAd"] = tadawul_saudiexchange_xstream_tip_v1_23.rate_adjustment_date,
  ["RAi"] = tadawul_saudiexchange_xstream_tip_v1_23.rate_adjustment_interval,
  ["RAt"] = tadawul_saudiexchange_xstream_tip_v1_23.rate_type,
  ["RCp"] = tadawul_saudiexchange_xstream_tip_v1_23.coupon_rate,
  ["RCt"] = tadawul_saudiexchange_xstream_tip_v1_23.rate_calc_type,
  ["RDd"] = tadawul_saudiexchange_xstream_tip_v1_23.rate_determination_day,
  ["RDt"] = tadawul_saudiexchange_xstream_tip_v1_23.record_day_type,
  ["RELd"] = tadawul_saudiexchange_xstream_tip_v1_23.release_date,
  ["REd"] = tadawul_saudiexchange_xstream_tip_v1_23.replaced_disclosure,
  ["REt"] = tadawul_saudiexchange_xstream_tip_v1_23.release_time,
  ["RFd"] = tadawul_saudiexchange_xstream_tip_v1_23.request_from_date,
  ["RMc"] = tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_classes,
  ["RMg"] = tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_coverages,
  ["RMv"] = tadawul_saudiexchange_xstream_tip_v1_23.reference_round_trip_costs,
  ["RPRy"] = tadawul_saudiexchange_xstream_tip_v1_23.reference_price_yield,
  ["RPd"] = tadawul_saudiexchange_xstream_tip_v1_23.reference_price_date,
  ["RPl"] = tadawul_saudiexchange_xstream_tip_v1_23.reference_price_lower_limit,
  ["RPr"] = tadawul_saudiexchange_xstream_tip_v1_23.reference_price,
  ["RPt"] = tadawul_saudiexchange_xstream_tip_v1_23.reference_price_time,
  ["RPu"] = tadawul_saudiexchange_xstream_tip_v1_23.reference_price_upper_limit,
  ["RWa"] = tadawul_saudiexchange_xstream_tip_v1_23.rtwas,
  ["Rc"] = tadawul_saudiexchange_xstream_tip_v1_23.reply_code,
  ["Rd"] = tadawul_saudiexchange_xstream_tip_v1_23.record_day,
  ["Ri"] = tadawul_saudiexchange_xstream_tip_v1_23.interest_rate,
  ["Rq"] = tadawul_saudiexchange_xstream_tip_v1_23.reported_volume,
  ["Rr"] = tadawul_saudiexchange_xstream_tip_v1_23.reference_rate,
  ["Rt"] = tadawul_saudiexchange_xstream_tip_v1_23.reported_turnover,
  ["Rx"] = tadawul_saudiexchange_xstream_tip_v1_23.reply_text,
  ["SEa"] = tadawul_saudiexchange_xstream_tip_v1_23.settlement_amount,
  ["SEp"] = tadawul_saudiexchange_xstream_tip_v1_23.settlement_price,
  ["SEt"] = tadawul_saudiexchange_xstream_tip_v1_23.settlement_type,
  ["SGs"] = tadawul_saudiexchange_xstream_tip_v1_23.sector_gics_code,
  ["SHc"] = tadawul_saudiexchange_xstream_tip_v1_23.share_capital,
  ["SId"] = tadawul_saudiexchange_xstream_tip_v1_23.sector_id,
  ["SKTy"] = tadawul_saudiexchange_xstream_tip_v1_23.sukuk_type,
  ["SNm"] = tadawul_saudiexchange_xstream_tip_v1_23.abbreviated_name,
  ["SPt"] = tadawul_saudiexchange_xstream_tip_v1_23.settlement_price_type,
  ["SRPl"] = tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price_lower_limit,
  ["SRPr"] = tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price,
  ["SRPu"] = tadawul_saudiexchange_xstream_tip_v1_23.static_reference_price_upper_limit,
  ["SRe"] = tadawul_saudiexchange_xstream_tip_v1_23.susp_resume,
  ["SSa"] = tadawul_saudiexchange_xstream_tip_v1_23.short_sell_allowed,
  ["SSt"] = tadawul_saudiexchange_xstream_tip_v1_23.start_value12_month,
  ["STc"] = tadawul_saudiexchange_xstream_tip_v1_23.stop_codes,
  ["STd"] = tadawul_saudiexchange_xstream_tip_v1_23.settlement_date,
  ["STo"] = tadawul_saudiexchange_xstream_tip_v1_23.sys_time_offset,
  ["STp"] = tadawul_saudiexchange_xstream_tip_v1_23.strike_price,
  ["SYd"] = tadawul_saudiexchange_xstream_tip_v1_23.sys_date,
  ["SYm"] = tadawul_saudiexchange_xstream_tip_v1_23.symbol,
  ["SYt"] = tadawul_saudiexchange_xstream_tip_v1_23.sys_time,
  ["Se"] = tadawul_saudiexchange_xstream_tip_v1_23.series,
  ["Si"] = tadawul_saudiexchange_xstream_tip_v1_23.source_id,
  ["Sn"] = tadawul_saudiexchange_xstream_tip_v1_23.start_sequence_number,
  ["Sy"] = tadawul_saudiexchange_xstream_tip_v1_23.simple_yield,
  ["TCe"] = tadawul_saudiexchange_xstream_tip_v1_23.turnover_calculation_enabled,
  ["TDi"] = tadawul_saudiexchange_xstream_tip_v1_23.timestamp_dissemination,
  ["TEt"] = tadawul_saudiexchange_xstream_tip_v1_23.table_entry_type,
  ["TEx"] = tadawul_saudiexchange_xstream_tip_v1_23.text,
  ["TIs"] = tadawul_saudiexchange_xstream_tip_v1_23.total_issue,
  ["TIt"] = tadawul_saudiexchange_xstream_tip_v1_23.title,
  ["TMc"] = tadawul_saudiexchange_xstream_tip_v1_23.timestamp_cancel,
  ["TMp"] = tadawul_saudiexchange_xstream_tip_v1_23.timestamp_insert,
  ["TMu"] = tadawul_saudiexchange_xstream_tip_v1_23.timestamp_update,
  ["TOTa"] = tadawul_saudiexchange_xstream_tip_v1_23.time_offset_utc_targin,
  ["TOUt"] = tadawul_saudiexchange_xstream_tip_v1_23.time_offset_utc,
  ["TOp"] = tadawul_saudiexchange_xstream_tip_v1_23.indicative_price,
  ["TOt"] = tadawul_saudiexchange_xstream_tip_v1_23.total_traded,
  ["TOv"] = tadawul_saudiexchange_xstream_tip_v1_23.indicative_volume,
  ["TRt"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_report_type,
  ["TTd"] = tadawul_saudiexchange_xstream_tip_v1_23.traded_through_date,
  ["TVb"] = tadawul_saudiexchange_xstream_tip_v1_23.total_volume_bid,
  ["TVs"] = tadawul_saudiexchange_xstream_tip_v1_23.total_volume_ask,
  ["TWAp"] = tadawul_saudiexchange_xstream_tip_v1_23.twap,
  ["TXf"] = tadawul_saudiexchange_xstream_tip_v1_23.text_fragments,
  ["TXl"] = tadawul_saudiexchange_xstream_tip_v1_23.text_length,
  ["TXu"] = tadawul_saudiexchange_xstream_tip_v1_23.time_exec_us,
  ["TXv"] = tadawul_saudiexchange_xstream_tip_v1_23.tax_value,
  ["TXy"] = tadawul_saudiexchange_xstream_tip_v1_23.tax_year,
  ["TYc"] = tadawul_saudiexchange_xstream_tip_v1_23.calculation_type,
  ["TYm"] = tadawul_saudiexchange_xstream_tip_v1_23.calculation_method,
  ["Ta"] = tadawul_saudiexchange_xstream_tip_v1_23.timestamp_agreement,
  ["Tb"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_buyer,
  ["Tn"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_number,
  ["Tp"] = tadawul_saudiexchange_xstream_tip_v1_23.traded_price,
  ["Tq"] = tadawul_saudiexchange_xstream_tip_v1_23.traded_quantity,
  ["Ts"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_seller,
  ["Tt"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_type,
  ["Tx"] = tadawul_saudiexchange_xstream_tip_v1_23.time_exec,
  ["Ty"] = tadawul_saudiexchange_xstream_tip_v1_23.traded_yield,
  ["UId"] = tadawul_saudiexchange_xstream_tip_v1_23.user_id,
  ["ULi"] = tadawul_saudiexchange_xstream_tip_v1_23.underlying_id,
  ["ULt"] = tadawul_saudiexchange_xstream_tip_v1_23.underlying_instrument_type,
  ["UOs"] = tadawul_saudiexchange_xstream_tip_v1_23.units_outstanding,
  ["URl"] = tadawul_saudiexchange_xstream_tip_v1_23.url,
  ["Ua"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_average,
  ["Uc"] = tadawul_saudiexchange_xstream_tip_v1_23.update_code,
  ["Uh"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_high_low,
  ["Ul"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_last_paid,
  ["Ur"] = tadawul_saudiexchange_xstream_tip_v1_23.urgency,
  ["Uv"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_updates_turnover,
  ["VAl"] = tadawul_saudiexchange_xstream_tip_v1_23.ask_volume_at_level1,
  ["VBl"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_volume_at_level1,
  ["VEr"] = tadawul_saudiexchange_xstream_tip_v1_23.protocol_version,
  ["VOd"] = tadawul_saudiexchange_xstream_tip_v1_23.volume_dimension,
  ["VPo"] = tadawul_saudiexchange_xstream_tip_v1_23.voting_power,
  ["VRa"] = tadawul_saudiexchange_xstream_tip_v1_23.value_ratio,
  ["VSt"] = tadawul_saudiexchange_xstream_tip_v1_23.start_value,
  ["Va"] = tadawul_saudiexchange_xstream_tip_v1_23.ask_volume_at_level,
  ["Vb"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_volume_at_level,
  ["Vc"] = tadawul_saudiexchange_xstream_tip_v1_23.current_value,
  ["Vf"] = tadawul_saudiexchange_xstream_tip_v1_23.first_value,
  ["Vh"] = tadawul_saudiexchange_xstream_tip_v1_23.high_value,
  ["Vi"] = tadawul_saudiexchange_xstream_tip_v1_23.initial_value,
  ["Vl"] = tadawul_saudiexchange_xstream_tip_v1_23.low_value,
  ["WAs"] = tadawul_saudiexchange_xstream_tip_v1_23.twas,
  ["WBa"] = tadawul_saudiexchange_xstream_tip_v1_23.twab_ask,
  ["WBb"] = tadawul_saudiexchange_xstream_tip_v1_23.twab_bid,
  ["WVq"] = tadawul_saudiexchange_xstream_tip_v1_23.tvwaq,
  ["XMl"] = tadawul_saudiexchange_xstream_tip_v1_23.xml_data_exists,
  ["YCf"] = tadawul_saudiexchange_xstream_tip_v1_23.yearly_coupon_frequence,
  ["YSt"] = tadawul_saudiexchange_xstream_tip_v1_23.start_value_year,
  ["Ya"] = tadawul_saudiexchange_xstream_tip_v1_23.ask_yield_at_level,
  ["Yb"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_yield_at_level,
  ["Yd"] = tadawul_saudiexchange_xstream_tip_v1_23.diff_last_yield,
  ["Yf"] = tadawul_saudiexchange_xstream_tip_v1_23.first_yield,
  ["Yh"] = tadawul_saudiexchange_xstream_tip_v1_23.high_yield,
  ["Yl"] = tadawul_saudiexchange_xstream_tip_v1_23.last_yield,
  ["Yo"] = tadawul_saudiexchange_xstream_tip_v1_23.low_yield,
  ["Yv"] = tadawul_saudiexchange_xstream_tip_v1_23.average_yield,
  ["a"] = tadawul_saudiexchange_xstream_tip_v1_23.ask_price_at_level,
  ["b"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_price_at_level,
  ["d"] = tadawul_saudiexchange_xstream_tip_v1_23.bid_price_diff,
  ["i"] = tadawul_saudiexchange_xstream_tip_v1_23.id_code,
  ["m"] = tadawul_saudiexchange_xstream_tip_v1_23.market_id,
  ["n"] = tadawul_saudiexchange_xstream_tip_v1_23.sequence_number,
  ["p"] = tadawul_saudiexchange_xstream_tip_v1_23.price,
  ["s"] = tadawul_saudiexchange_xstream_tip_v1_23.source_system,
  ["v"] = tadawul_saudiexchange_xstream_tip_v1_23.volume,
  ["x"] = tadawul_saudiexchange_xstream_tip_v1_23.exchange_id,
}


-----------------------------------------------------------------------
-- Tip Records
-----------------------------------------------------------------------

-- Record preferences: one per record, as the binary dissectors name theirs; off, the record is neither kept nor looked up
omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.record_basic_data_exchange_message = Pref.bool("Lookup Basic Data Exchange Message", true, "Cache records and resolve cross-packet lookups")
omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.record_basic_data_issuer_message = Pref.bool("Lookup Basic Data Issuer Message", true, "Cache records and resolve cross-packet lookups")
omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs.record_basic_data_market_message = Pref.bool("Lookup Basic Data Market Message", true, "Cache records and resolve cross-packet lookups")

-- Records: per flow, each record message's instances by key, holding the fields its Record keeps
tadawul_saudiexchange_xstream_tip_v1_23.tip_records = {}

-- Flow of a packet: one direction of one connection, which records and the lookups into them share
tadawul_saudiexchange_xstream_tip_v1_23.tip_flow = function(packet)
  return tostring(packet.src)..":"..tostring(packet.src_port)..">"..tostring(packet.dst)..":"..tostring(packet.dst_port)
end

-- A key from its parts: one field's value, or each part's text - a field's value, a literal, or the looked-up value - joined by "|"; nil when a part has no value
tadawul_saudiexchange_xstream_tip_v1_23.tip_key = function(key, values, value)
  if type(key) ~= "table" then
    return values[key]
  end
  local composed = nil
  for _, part in ipairs(key) do
    local text = nil
    if part.data ~= nil then
      text = part.data
    elseif part.code ~= nil then
      text = values[part.code]
    else
      text = value
    end
    if text == nil then
      return nil
    end
    composed = composed and (composed.."|"..tostring(text)) or tostring(text)
  end
  return composed
end

-- Store a record message's kept fields under its key
tadawul_saudiexchange_xstream_tip_v1_23.tip_store = function(packet, record, values)
  local key = tadawul_saudiexchange_xstream_tip_v1_23.tip_key(record.key, values)
  if key == nil or not omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs["record_"..record.name] then
    return
  end
  local flow = tadawul_saudiexchange_xstream_tip_v1_23.tip_flow(packet)
  local flows = tadawul_saudiexchange_xstream_tip_v1_23.tip_records
  flows[flow] = flows[flow] or {}
  flows[flow][record.name] = flows[flow][record.name] or {}
  local kept = {}
  for _, code in ipairs(record.fields) do
    kept[code] = values[code]
  end
  flows[flow][record.name][key] = kept
end

-- The field a lookup shows of the record its value keys into, or nil
tadawul_saudiexchange_xstream_tip_v1_23.tip_lookup = function(packet, lookup, value)
  if not omi_tadawul_saudiexchange_xstream_tip_v1_23.prefs["record_"..lookup.record] then
    return nil
  end
  local flow = tadawul_saudiexchange_xstream_tip_v1_23.tip_records[tadawul_saudiexchange_xstream_tip_v1_23.tip_flow(packet)]
  local records = flow and flow[lookup.record]
  local key = value
  if lookup.key then
    key = tadawul_saudiexchange_xstream_tip_v1_23.tip_key(lookup.key, {}, value)
  end
  local record = records and key ~= nil and records[key]
  return record and record[lookup.field]
end


-----------------------------------------------------------------------
-- Tip Messages
-----------------------------------------------------------------------

-- Dissect the tags of a tip message: a tag the message does not carry, and a mandatory tag it lacks, are flagged; an unknown tag is skipped. A field with a lookup shows what its record keeps; a record message is kept once dissected.
tadawul_saudiexchange_xstream_tip_v1_23.tip_fields = function(buffer, packet, parent, tokens, message)
  local seen = {}
  local values = {}
  for index = 2, #tokens do
    local token = tokens[index]
    local code = tadawul_saudiexchange_xstream_tip_v1_23.tip_code(buffer, token)
    local tag = code and tadawul_saudiexchange_xstream_tip_v1_23.tags[code]
    if tag == nil then
      parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.unknown_tag, buffer(token.offset, token.length), "Unknown tip tag: "..buffer(token.offset, token.length):string())
    else
      if not message.codes[code] then
        parent:add_tvb_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.unexpected_tag, buffer(token.offset, token.length), "Tag "..code.." is not a field of "..message.name)
      end
      local item, text = tag.dissect(buffer, token.offset + #code, token.length - #code, packet, parent)
      if text ~= nil then
        values[code] = text
      end
      local lookup = message.lookups and message.lookups[code]
      if lookup and item and text then
        local shown = tadawul_saudiexchange_xstream_tip_v1_23.tip_lookup(packet, lookup, text)
        if shown then
          tree.append_text(item, " ("..shown..")")
        end
      end
      seen[code] = true
    end
  end
  for _, code in ipairs(message.mandatory) do
    if not seen[code] then
      parent:add_proto_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.missing_tag, "Mandatory tag "..code.." missing from "..message.name)
    end
  end
  if message.record and not packet.visited then
    tadawul_saudiexchange_xstream_tip_v1_23.tip_store(packet, message.record, values)
  end
end

-- Basic Data Bond Message (BDBo): Basic Data Tradable Securities (Orderbooks)
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), UpdateCode (Uc), ExchangeId (x), MarketId (m), InstrumentSourceId (INi), Symbol (SYm), Name (NAm), Isin (ISn), InstrumentIdentifierType (ISu), IssueCurrency (CUi), TradingCurrency (CUt), PriceType (PRt), RoundLot (LOt), ListingDate (LDa), BondType (BTy), NumberOfCashFlows (NOCf), CouponFrequency (CFq), DaysToFirstCashFlow (DFc), DaysInFirstPeriod (DFp), AccruedInterest (AIn), OCPCalcMethod (POm)
-- optional: IssuerId (ISi), IssuerSign (ISs), CorrectionFactor (Cf), StopCodes (STc), TradedThroughDate (TTd), IssuedAmount (AIs), DateOfIssue (DIs), OutstandingAmount (AOs), MaturityDate (DMa), CouponRate (RCp), NextCouponDate (DNc), NominalValue (NMv), RateCalcType (RCt), DayCountMethod (DCm), EarlyLateMaturity (ELm), MaturityValue (Mv), YearlyCouponFrequence (YCf), PrevCouponDate (PCOd), LastCouponDate (LCOd), CouponRecordDate (CRd), FaceValue (Fv), SettlementDate (STd), NameLocal (NAl), OCPCalcPeriod (POp), CFICode (CFIc), SukukType (SKTy), MinimumNegotiatedDealValue (NDVf)
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_bond_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_bond_message.name = "Basic Data Bond Message"

-- Codes: Basic Data Bond Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_bond_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Uc"] = true, ["x"] = true, ["m"] = true, ["INi"] = true, ["SYm"] = true, ["NAm"] = true, ["ISn"] = true, ["ISu"] = true, ["ISi"] = true, ["ISs"] = true, ["CUi"] = true, ["CUt"] = true, ["PRt"] = true, ["LOt"] = true, ["LDa"] = true, ["Cf"] = true, ["STc"] = true, ["TTd"] = true, ["BTy"] = true, ["AIs"] = true, ["DIs"] = true, ["AOs"] = true, ["DMa"] = true, ["RCp"] = true, ["DNc"] = true, ["NMv"] = true, ["RCt"] = true, ["DCm"] = true, ["ELm"] = true, ["Mv"] = true, ["YCf"] = true, ["PCOd"] = true, ["LCOd"] = true, ["CRd"] = true, ["Fv"] = true, ["STd"] = true, ["NOCf"] = true, ["CFq"] = true, ["DFc"] = true, ["DFp"] = true, ["AIn"] = true, ["NAl"] = true, ["POm"] = true, ["POp"] = true, ["CFIc"] = true, ["SKTy"] = true, ["NDVf"] = true }

-- Lookups: Basic Data Bond Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_bond_message.lookups = { ["x"] = { record = "basic_data_exchange_message", field = "NAm" }, ["m"] = { record = "basic_data_market_message", field = "NAm" }, ["ISi"] = { record = "basic_data_issuer_message", field = "NAm" } }

-- Mandatory: Basic Data Bond Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_bond_message.mandatory = { "n", "i", "Si", "s", "Uc", "x", "m", "INi", "SYm", "NAm", "ISn", "ISu", "CUi", "CUt", "PRt", "LOt", "LDa", "BTy", "NOCf", "CFq", "DFc", "DFp", "AIn", "POm" }

-- Dissect: Basic Data Bond Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_bond_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_bond_message, buffer(offset, size), "BDBo")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_bond_message)
  return offset + size
end

-- Basic Data Cash Flow Message (BDCf): Basic Data (Miscellaneous)
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), UpdateCode (Uc), Amount (Am), NumberOfPeriods (NOp)
-- optional: none
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_cash_flow_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_cash_flow_message.name = "Basic Data Cash Flow Message"

-- Codes: Basic Data Cash Flow Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_cash_flow_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Uc"] = true, ["Am"] = true, ["NOp"] = true }

-- Mandatory: Basic Data Cash Flow Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_cash_flow_message.mandatory = { "n", "i", "Si", "s", "Uc", "Am", "NOp" }

-- Dissect: Basic Data Cash Flow Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_cash_flow_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_cash_flow_message, buffer(offset, size), "BDCf")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_cash_flow_message)
  return offset + size
end

-- Basic Data Derivative Message (BDDe): Basic Data Tradable Securities (Orderbooks)
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), UpdateCode (Uc), ExchangeId (x), MarketId (m), Symbol (SYm), Isin (ISn), InstrumentIdentifierType (ISu), PriceType (PRt), DerivativeType (DTy)
-- optional: InstrumentSourceId (INi), Name (NAm), IssuerId (ISi), IssuerSign (ISs), IssueCurrency (CUi), TradingCurrency (CUt), VolumeDimension (VOd), RoundLot (LOt), ListingDate (LDa), CorrectionFactor (Cf), ReferencePrice (RPr), ReferencePriceYield (RPRy), ReferencePriceUpperLimit (RPu), ReferencePriceLowerLimit (RPl), StopCodes (STc), TradedThroughDate (TTd), IssuedAmount (AIs), ExerciseType (DXt), UnderlyingId (ULi), UnderlyingInstrumentType (ULt), StrikePrice (STp), ContractSize (CSz), SettlementType (SEt), SettlementDate (STd), OpenInterest (Opi), CFICode (CFIc), MinimumNegotiatedDealValue (NDVf)
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_derivative_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_derivative_message.name = "Basic Data Derivative Message"

-- Codes: Basic Data Derivative Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_derivative_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Uc"] = true, ["x"] = true, ["m"] = true, ["INi"] = true, ["SYm"] = true, ["NAm"] = true, ["ISn"] = true, ["ISu"] = true, ["ISi"] = true, ["ISs"] = true, ["CUi"] = true, ["CUt"] = true, ["PRt"] = true, ["VOd"] = true, ["LOt"] = true, ["LDa"] = true, ["Cf"] = true, ["RPr"] = true, ["RPRy"] = true, ["RPu"] = true, ["RPl"] = true, ["STc"] = true, ["TTd"] = true, ["DTy"] = true, ["AIs"] = true, ["DXt"] = true, ["ULi"] = true, ["ULt"] = true, ["STp"] = true, ["CSz"] = true, ["SEt"] = true, ["STd"] = true, ["Opi"] = true, ["CFIc"] = true, ["NDVf"] = true }

-- Lookups: Basic Data Derivative Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_derivative_message.lookups = { ["x"] = { record = "basic_data_exchange_message", field = "NAm" }, ["m"] = { record = "basic_data_market_message", field = "NAm" }, ["ISi"] = { record = "basic_data_issuer_message", field = "NAm" } }

-- Mandatory: Basic Data Derivative Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_derivative_message.mandatory = { "n", "i", "Si", "s", "Uc", "x", "m", "SYm", "ISn", "ISu", "PRt", "DTy" }

-- Dissect: Basic Data Derivative Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_derivative_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_derivative_message, buffer(offset, size), "BDDe")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_derivative_message)
  return offset + size
end

-- Basic Data Exchange Message (BDx): Basic Data - Exchange and Market Hierarchy Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), UpdateCode (Uc), Name (NAm)
-- optional: none
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_exchange_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_exchange_message.name = "Basic Data Exchange Message"

-- Codes: Basic Data Exchange Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_exchange_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Uc"] = true, ["NAm"] = true }

-- Record: Basic Data Exchange Message, kept by i
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_exchange_message.record = { name = "basic_data_exchange_message", key = "i", fields = { "i", "NAm" } }

-- Mandatory: Basic Data Exchange Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_exchange_message.mandatory = { "n", "i", "Si", "s", "Uc", "NAm" }

-- Dissect: Basic Data Exchange Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_exchange_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_exchange_message, buffer(offset, size), "BDx")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_exchange_message)
  return offset + size
end

-- Basic Data Index Member Message (BDIm): Basic Data Index, Lists, and Sectors: Security Groups
-- mandatory: SequenceNumber (n), IdOrderbook (IDo), SecurityGroupId (CDi), SourceSystem (s), OrderbookSourceId (OSi), GroupSourceId (GSi), UpdateCode (Uc)
-- optional: none
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_member_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_member_message.name = "Basic Data Index Member Message"

-- Codes: Basic Data Index Member Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_member_message.codes = { ["n"] = true, ["IDo"] = true, ["CDi"] = true, ["s"] = true, ["OSi"] = true, ["GSi"] = true, ["Uc"] = true }

-- Mandatory: Basic Data Index Member Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_member_message.mandatory = { "n", "IDo", "CDi", "s", "OSi", "GSi", "Uc" }

-- Dissect: Basic Data Index Member Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_member_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_index_member_message, buffer(offset, size), "BDIm")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_member_message)
  return offset + size
end

-- Basic Data Index Message (BDIn): Basic Data Index, Lists, and Sectors: Security Groups
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), UpdateCode (Uc), ExchangeId (x), Name (NAm), IndexCurrency (CUx)
-- optional: Symbol (SYm), NameLocal (NAl), Isin (ISn), PopulationType (POt), StartDate (DSt), StartValue (VSt), CalculationMethod (TYm)
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_message.name = "Basic Data Index Message"

-- Codes: Basic Data Index Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Uc"] = true, ["x"] = true, ["SYm"] = true, ["NAm"] = true, ["NAl"] = true, ["ISn"] = true, ["CUx"] = true, ["POt"] = true, ["DSt"] = true, ["VSt"] = true, ["TYm"] = true }

-- Lookups: Basic Data Index Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_message.lookups = { ["x"] = { record = "basic_data_exchange_message", field = "NAm" } }

-- Mandatory: Basic Data Index Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_message.mandatory = { "n", "i", "Si", "s", "Uc", "x", "NAm", "CUx" }

-- Dissect: Basic Data Index Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_index_message, buffer(offset, size), "BDIn")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_message)
  return offset + size
end

-- Basic Data Issuer Message (BDIs): Basic Data (Miscellaneous)
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), IssuerSign (ISs), Name (NAm), UpdateCode (Uc)
-- optional: none
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_issuer_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_issuer_message.name = "Basic Data Issuer Message"

-- Codes: Basic Data Issuer Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_issuer_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["ISs"] = true, ["NAm"] = true, ["Uc"] = true }

-- Record: Basic Data Issuer Message, kept by i
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_issuer_message.record = { name = "basic_data_issuer_message", key = "i", fields = { "i", "NAm" } }

-- Mandatory: Basic Data Issuer Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_issuer_message.mandatory = { "n", "i", "Si", "s", "ISs", "NAm", "Uc" }

-- Dissect: Basic Data Issuer Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_issuer_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_issuer_message, buffer(offset, size), "BDIs")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_issuer_message)
  return offset + size
end

-- Basic Data List Member Message (BDLm): Basic Data Index, Lists, and Sectors: Security Groups
-- mandatory: SequenceNumber (n), IdOrderbook (IDo), SecurityGroupId (CDi), SourceSystem (s), OrderbookSourceId (OSi), GroupSourceId (GSi), UpdateCode (Uc)
-- optional: Position (Po)
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_member_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_member_message.name = "Basic Data List Member Message"

-- Codes: Basic Data List Member Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_member_message.codes = { ["n"] = true, ["IDo"] = true, ["CDi"] = true, ["s"] = true, ["OSi"] = true, ["GSi"] = true, ["Uc"] = true, ["Po"] = true }

-- Mandatory: Basic Data List Member Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_member_message.mandatory = { "n", "IDo", "CDi", "s", "OSi", "GSi", "Uc" }

-- Dissect: Basic Data List Member Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_member_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_list_member_message, buffer(offset, size), "BDLm")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_member_message)
  return offset + size
end

-- Basic Data List Message (BDLi): Basic Data Index, Lists, and Sectors: Security Groups
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), UpdateCode (Uc), ExchangeId (x), Name (NAm)
-- optional: Symbol (SYm), ListCurrency (LCy), NameLocal (NAl)
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_message.name = "Basic Data List Message"

-- Codes: Basic Data List Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Uc"] = true, ["x"] = true, ["SYm"] = true, ["NAm"] = true, ["LCy"] = true, ["NAl"] = true }

-- Lookups: Basic Data List Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_message.lookups = { ["x"] = { record = "basic_data_exchange_message", field = "NAm" } }

-- Mandatory: Basic Data List Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_message.mandatory = { "n", "i", "Si", "s", "Uc", "x", "NAm" }

-- Dissect: Basic Data List Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_list_message, buffer(offset, size), "BDLi")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_message)
  return offset + size
end

-- Basic Data Market Message (BDm): Basic Data - Exchange and Market Hierarchy Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), MarketType (MKTt), UpdateCode (Uc), ExchangeId (x), Name (NAm)
-- optional: NameLocal (NAl)
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_market_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_market_message.name = "Basic Data Market Message"

-- Codes: Basic Data Market Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_market_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["MKTt"] = true, ["Uc"] = true, ["x"] = true, ["NAm"] = true, ["NAl"] = true }

-- Record: Basic Data Market Message, kept by i
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_market_message.record = { name = "basic_data_market_message", key = "i", fields = { "i", "NAm" } }

-- Lookups: Basic Data Market Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_market_message.lookups = { ["x"] = { record = "basic_data_exchange_message", field = "NAm" } }

-- Mandatory: Basic Data Market Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_market_message.mandatory = { "n", "i", "Si", "s", "MKTt", "Uc", "x", "NAm" }

-- Dissect: Basic Data Market Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_market_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_market_message, buffer(offset, size), "BDm")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_market_message)
  return offset + size
end

-- Basic Data Request Message (BDa): Request Messages
-- mandatory: Scope (QSCo)
-- optional: RequestDate (QDAy), RequestFromDate (RFd)
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_request_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_request_message.name = "Basic Data Request Message"

-- Codes: Basic Data Request Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_request_message.codes = { ["QDAy"] = true, ["RFd"] = true, ["QSCo"] = true }

-- Mandatory: Basic Data Request Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_request_message.mandatory = { "QSCo" }

-- Dissect: Basic Data Request Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_request_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_request_message, buffer(offset, size), "BDa")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_request_message)
  return offset + size
end

-- Basic Data Right Message (BDRi): Basic Data Tradable Securities (Orderbooks)
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), UpdateCode (Uc), ExchangeId (x), MarketId (m), InstrumentSourceId (INi), Symbol (SYm), Name (NAm), Isin (ISn), InstrumentIdentifierType (ISu), IssueCurrency (CUi), TradingCurrency (CUt), RoundLot (LOt), ListingDate (LDa), ContractSize (CSz), OCPCalcMethod (POm)
-- optional: IssuerId (ISi), IssuerSign (ISs), CorrectionFactor (Cf), ReferencePrice (RPr), ReferencePriceUpperLimit (RPu), ReferencePriceLowerLimit (RPl), StopCodes (STc), TradedThroughDate (TTd), UnderlyingId (ULi), UnderlyingInstrumentType (ULt), NameLocal (NAl), OCPCalcPeriod (POp), CFICode (CFIc), MinimumNegotiatedDealValue (NDVf)
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_right_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_right_message.name = "Basic Data Right Message"

-- Codes: Basic Data Right Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_right_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Uc"] = true, ["x"] = true, ["m"] = true, ["INi"] = true, ["SYm"] = true, ["NAm"] = true, ["ISn"] = true, ["ISu"] = true, ["ISi"] = true, ["ISs"] = true, ["CUi"] = true, ["CUt"] = true, ["LOt"] = true, ["LDa"] = true, ["Cf"] = true, ["RPr"] = true, ["RPu"] = true, ["RPl"] = true, ["STc"] = true, ["TTd"] = true, ["ULi"] = true, ["ULt"] = true, ["CSz"] = true, ["NAl"] = true, ["POm"] = true, ["POp"] = true, ["CFIc"] = true, ["NDVf"] = true }

-- Lookups: Basic Data Right Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_right_message.lookups = { ["x"] = { record = "basic_data_exchange_message", field = "NAm" }, ["m"] = { record = "basic_data_market_message", field = "NAm" }, ["ISi"] = { record = "basic_data_issuer_message", field = "NAm" } }

-- Mandatory: Basic Data Right Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_right_message.mandatory = { "n", "i", "Si", "s", "Uc", "x", "m", "INi", "SYm", "NAm", "ISn", "ISu", "CUi", "CUt", "LOt", "LDa", "CSz", "POm" }

-- Dissect: Basic Data Right Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_right_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_right_message, buffer(offset, size), "BDRi")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_right_message)
  return offset + size
end

-- Basic Data Share Message (BDSh): Basic Data Tradable Securities (Orderbooks)
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), UpdateCode (Uc), ExchangeId (x), MarketId (m), InstrumentSourceId (INi), Symbol (SYm), Name (NAm), Isin (ISn), InstrumentIdentifierType (ISu), IssueCurrency (CUi), TradingCurrency (CUt), RoundLot (LOt), ListingDate (LDa), OCPCalcMethod (POm)
-- optional: IssuerId (ISi), IssuerSign (ISs), CorrectionFactor (Cf), ReferencePrice (RPr), ReferencePriceUpperLimit (RPu), ReferencePriceLowerLimit (RPl), StopCodes (STc), TradedThroughDate (TTd), SharesListed (LNo), TotalIssue (TIs), NominalValue (NMv), ShareCapital (SHc), Dividend (DIl), DividendDate (DId), DividendCurrency (DIc), AbbreviatedName (SNm), NameLocal (NAl), OCPCalcPeriod (POp), CFICode (CFIc), MinimumNegotiatedDealValue (NDVf)
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_share_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_share_message.name = "Basic Data Share Message"

-- Codes: Basic Data Share Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_share_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Uc"] = true, ["x"] = true, ["m"] = true, ["INi"] = true, ["SYm"] = true, ["NAm"] = true, ["ISn"] = true, ["ISu"] = true, ["ISi"] = true, ["ISs"] = true, ["CUi"] = true, ["CUt"] = true, ["LOt"] = true, ["LDa"] = true, ["Cf"] = true, ["RPr"] = true, ["RPu"] = true, ["RPl"] = true, ["STc"] = true, ["TTd"] = true, ["LNo"] = true, ["TIs"] = true, ["NMv"] = true, ["SHc"] = true, ["DIl"] = true, ["DId"] = true, ["DIc"] = true, ["SNm"] = true, ["NAl"] = true, ["POm"] = true, ["POp"] = true, ["CFIc"] = true, ["NDVf"] = true }

-- Lookups: Basic Data Share Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_share_message.lookups = { ["x"] = { record = "basic_data_exchange_message", field = "NAm" }, ["m"] = { record = "basic_data_market_message", field = "NAm" }, ["ISi"] = { record = "basic_data_issuer_message", field = "NAm" } }

-- Mandatory: Basic Data Share Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_share_message.mandatory = { "n", "i", "Si", "s", "Uc", "x", "m", "INi", "SYm", "NAm", "ISn", "ISu", "CUi", "CUt", "LOt", "LDa", "POm" }

-- Dissect: Basic Data Share Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_share_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_share_message, buffer(offset, size), "BDSh")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_share_message)
  return offset + size
end

-- Basic Data Table Entry Message (BDTe): Basic Data (Miscellaneous)
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), UpdateCode (Uc), TableEntryType (TEt), Name (NAm)
-- optional: Symbol (SYm)
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_table_entry_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_table_entry_message.name = "Basic Data Table Entry Message"

-- Codes: Basic Data Table Entry Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_table_entry_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Uc"] = true, ["TEt"] = true, ["SYm"] = true, ["NAm"] = true }

-- Mandatory: Basic Data Table Entry Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_table_entry_message.mandatory = { "n", "i", "Si", "s", "Uc", "TEt", "NAm" }

-- Dissect: Basic Data Table Entry Message
tadawul_saudiexchange_xstream_tip_v1_23.basic_data_table_entry_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.basic_data_table_entry_message, buffer(offset, size), "BDTe")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.basic_data_table_entry_message)
  return offset + size
end

-- End Of Stream Message (EOs): Reply messages
-- mandatory: ReplyCode (Rc), RequestType (Qt), ReplyText (Rx)
-- optional: none
tadawul_saudiexchange_xstream_tip_v1_23.end_of_stream_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.end_of_stream_message.name = "End Of Stream Message"

-- Codes: End Of Stream Message
tadawul_saudiexchange_xstream_tip_v1_23.end_of_stream_message.codes = { ["Rc"] = true, ["Qt"] = true, ["Rx"] = true }

-- Mandatory: End Of Stream Message
tadawul_saudiexchange_xstream_tip_v1_23.end_of_stream_message.mandatory = { "Rc", "Qt", "Rx" }

-- Dissect: End Of Stream Message
tadawul_saudiexchange_xstream_tip_v1_23.end_of_stream_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.end_of_stream_message, buffer(offset, size), "EOs")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.end_of_stream_message)
  return offset + size
end

-- General Reply Message (GEn): Reply messages
-- mandatory: ReplyCode (Rc), RequestType (Qt), ReplyText (Rx)
-- optional: ProtocolVersion (VEr), TimeOffsetUTCTargin (TOTa), LastLoginDate (LLd)
tadawul_saudiexchange_xstream_tip_v1_23.general_reply_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.general_reply_message.name = "General Reply Message"

-- Codes: General Reply Message
tadawul_saudiexchange_xstream_tip_v1_23.general_reply_message.codes = { ["Rc"] = true, ["Qt"] = true, ["Rx"] = true, ["VEr"] = true, ["TOTa"] = true, ["LLd"] = true }

-- Mandatory: General Reply Message
tadawul_saudiexchange_xstream_tip_v1_23.general_reply_message.mandatory = { "Rc", "Qt", "Rx" }

-- Dissect: General Reply Message
tadawul_saudiexchange_xstream_tip_v1_23.general_reply_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.general_reply_message, buffer(offset, size), "GEn")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.general_reply_message)
  return offset + size
end

-- Heartbeat Message (HBt): Reply messages
-- mandatory: SysDate (SYd), SysTime (SYt)
-- optional: none
tadawul_saudiexchange_xstream_tip_v1_23.heartbeat_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.heartbeat_message.name = "Heartbeat Message"

-- Codes: Heartbeat Message
tadawul_saudiexchange_xstream_tip_v1_23.heartbeat_message.codes = { ["SYd"] = true, ["SYt"] = true }

-- Mandatory: Heartbeat Message
tadawul_saudiexchange_xstream_tip_v1_23.heartbeat_message.mandatory = { "SYd", "SYt" }

-- Dissect: Heartbeat Message
tadawul_saudiexchange_xstream_tip_v1_23.heartbeat_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.heartbeat_message, buffer(offset, size), "HBt")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.heartbeat_message)
  return offset + size
end

-- Index Summary Message (INs): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s)
-- optional: TimeExec (Tx), Date (Dt), CurrentValue (Vc), StartValueYear (YSt), StartValue12Month (SSt), CurrentAdjustedValue (CAv), HighValue (Vh), LowValue (Vl), TradedQuantity (Tq), AccumulatedTurnover (At), DiffDayPer (Dd), DiffDayNom (DDn), InitialValue (Vi), OfficialClosingValue (OCv), FirstValue (Vf)
tadawul_saudiexchange_xstream_tip_v1_23.index_summary_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.index_summary_message.name = "Index Summary Message"

-- Codes: Index Summary Message
tadawul_saudiexchange_xstream_tip_v1_23.index_summary_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tx"] = true, ["Dt"] = true, ["Vc"] = true, ["YSt"] = true, ["SSt"] = true, ["CAv"] = true, ["Vh"] = true, ["Vl"] = true, ["Tq"] = true, ["At"] = true, ["Dd"] = true, ["DDn"] = true, ["Vi"] = true, ["OCv"] = true, ["Vf"] = true }

-- Mandatory: Index Summary Message
tadawul_saudiexchange_xstream_tip_v1_23.index_summary_message.mandatory = { "n", "i", "Si", "s" }

-- Dissect: Index Summary Message
tadawul_saudiexchange_xstream_tip_v1_23.index_summary_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_summary_message, buffer(offset, size), "INs")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.index_summary_message)
  return offset + size
end

-- Index Update Message (INd): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s)
-- optional: TimeExec (Tx), FirstValue (Vf), CurrentValue (Vc), HighValue (Vh), LowValue (Vl), AccumulatedTurnover (At), DiffDayPer (Dd), DiffYearPer (Dy), Diff12MonPer (Dm), DiffDayNom (DDn), DiffYearNom (DYn), Diff12MonNom (DMn), TradedQuantity (Tq), TimeExecUs (TXu)
tadawul_saudiexchange_xstream_tip_v1_23.index_update_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.index_update_message.name = "Index Update Message"

-- Codes: Index Update Message
tadawul_saudiexchange_xstream_tip_v1_23.index_update_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tx"] = true, ["Vf"] = true, ["Vc"] = true, ["Vh"] = true, ["Vl"] = true, ["At"] = true, ["Dd"] = true, ["Dy"] = true, ["Dm"] = true, ["DDn"] = true, ["DYn"] = true, ["DMn"] = true, ["Tq"] = true, ["TXu"] = true }

-- Mandatory: Index Update Message
tadawul_saudiexchange_xstream_tip_v1_23.index_update_message.mandatory = { "n", "i", "Si", "s" }

-- Dissect: Index Update Message
tadawul_saudiexchange_xstream_tip_v1_23.index_update_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.index_update_message, buffer(offset, size), "INd")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.index_update_message)
  return offset + size
end

-- Indicative Opening Message (INo): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), TimeExec (Tx), IndicativePrice (TOp), IndicativeVolume (TOv), TimeExecUs (TXu)
-- optional: none
tadawul_saudiexchange_xstream_tip_v1_23.indicative_opening_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.indicative_opening_message.name = "Indicative Opening Message"

-- Codes: Indicative Opening Message
tadawul_saudiexchange_xstream_tip_v1_23.indicative_opening_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tx"] = true, ["TOp"] = true, ["TOv"] = true, ["TXu"] = true }

-- Mandatory: Indicative Opening Message
tadawul_saudiexchange_xstream_tip_v1_23.indicative_opening_message.mandatory = { "n", "i", "Si", "s", "Tx", "TOp", "TOv", "TXu" }

-- Dissect: Indicative Opening Message
tadawul_saudiexchange_xstream_tip_v1_23.indicative_opening_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.indicative_opening_message, buffer(offset, size), "INo")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.indicative_opening_message)
  return offset + size
end

-- Logoff Message (LGf): Request Messages
-- mandatory: none
-- optional: none
tadawul_saudiexchange_xstream_tip_v1_23.logoff_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.logoff_message.name = "Logoff Message"

-- Codes: Logoff Message
tadawul_saudiexchange_xstream_tip_v1_23.logoff_message.codes = {  }

-- Mandatory: Logoff Message
tadawul_saudiexchange_xstream_tip_v1_23.logoff_message.mandatory = {  }

-- Dissect: Logoff Message
tadawul_saudiexchange_xstream_tip_v1_23.logoff_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.logoff_message, buffer(offset, size), "LGf")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.logoff_message)
  return offset + size
end

-- Logon Message (LGn): Request Messages
-- mandatory: UserId (UId), Password (PWd)
-- optional: ProtocolVersion (VEr)
tadawul_saudiexchange_xstream_tip_v1_23.logon_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.logon_message.name = "Logon Message"

-- Codes: Logon Message
tadawul_saudiexchange_xstream_tip_v1_23.logon_message.codes = { ["UId"] = true, ["PWd"] = true, ["VEr"] = true }

-- Mandatory: Logon Message
tadawul_saudiexchange_xstream_tip_v1_23.logon_message.mandatory = { "UId", "PWd" }

-- Dissect: Logon Message
tadawul_saudiexchange_xstream_tip_v1_23.logon_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.logon_message, buffer(offset, size), "LGn")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.logon_message)
  return offset + size
end

-- Market State Message (STa): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), MarketStateCode (MSt)
-- optional: TimeExec (Tx), TimeExecUs (TXu)
tadawul_saudiexchange_xstream_tip_v1_23.market_state_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.market_state_message.name = "Market State Message"

-- Codes: Market State Message
tadawul_saudiexchange_xstream_tip_v1_23.market_state_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tx"] = true, ["MSt"] = true, ["TXu"] = true }

-- Mandatory: Market State Message
tadawul_saudiexchange_xstream_tip_v1_23.market_state_message.mandatory = { "n", "i", "Si", "s", "MSt" }

-- Dissect: Market State Message
tadawul_saudiexchange_xstream_tip_v1_23.market_state_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.market_state_message, buffer(offset, size), "STa")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.market_state_message)
  return offset + size
end

-- News Message (NEw): Real-Time Messages
-- mandatory: SequenceNumber (n), SourceSystem (s), NewsId (NWi), NewsObjectType (NOt)
-- optional: SourceId (Si), IdCode (i), TimeExec (Tx), Urgency (Ur), NewsType (NTy), URL (URl), HeadLine (NHl), LanguageCode (LAc), Text (TEx)
tadawul_saudiexchange_xstream_tip_v1_23.news_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.news_message.name = "News Message"

-- Codes: News Message
tadawul_saudiexchange_xstream_tip_v1_23.news_message.codes = { ["n"] = true, ["Si"] = true, ["s"] = true, ["i"] = true, ["NWi"] = true, ["NOt"] = true, ["Tx"] = true, ["Ur"] = true, ["NTy"] = true, ["URl"] = true, ["NHl"] = true, ["LAc"] = true, ["TEx"] = true }

-- Mandatory: News Message
tadawul_saudiexchange_xstream_tip_v1_23.news_message.mandatory = { "n", "s", "NWi", "NOt" }

-- Dissect: News Message
tadawul_saudiexchange_xstream_tip_v1_23.news_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.news_message, buffer(offset, size), "NEw")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.news_message)
  return offset + size
end

-- Order Depth Snapshot Message (ODs): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s)
-- optional: TimeExec (Tx), OrderbookFlush (Of), BidLevelDeleted (LDb), AskLevelDeleted (LDs), BidPriceDiff (d), BidPriceAtLevel (b), BidYieldDiff (BYd), BidYieldAtLevel (Yb), BidVolumeAtLevel (Vb), AskPriceAtLevel (a), AskYieldAtLevel (Ya), AskVolumeAtLevel (Va), DateExec (Dx), TimeExecUs (TXu)
tadawul_saudiexchange_xstream_tip_v1_23.order_depth_snapshot_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.order_depth_snapshot_message.name = "Order Depth Snapshot Message"

-- Codes: Order Depth Snapshot Message
tadawul_saudiexchange_xstream_tip_v1_23.order_depth_snapshot_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tx"] = true, ["Of"] = true, ["LDb"] = true, ["LDs"] = true, ["d"] = true, ["b"] = true, ["BYd"] = true, ["Yb"] = true, ["Vb"] = true, ["a"] = true, ["Ya"] = true, ["Va"] = true, ["Dx"] = true, ["TXu"] = true }

-- Mandatory: Order Depth Snapshot Message
tadawul_saudiexchange_xstream_tip_v1_23.order_depth_snapshot_message.mandatory = { "n", "i", "Si", "s" }

-- Dissect: Order Depth Snapshot Message
tadawul_saudiexchange_xstream_tip_v1_23.order_depth_snapshot_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.order_depth_snapshot_message, buffer(offset, size), "ODs")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.order_depth_snapshot_message)
  return offset + size
end

-- Orderbook Message (OBk): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s)
-- optional: TimeExec (Tx), OrderbookFlush (Of), BidLevelDeleted (LDb), AskLevelDeleted (LDs), BidPriceDiff (d), BidPriceAtLevel (b), BidYieldDiff (BYd), BidYieldAtLevel (Yb), BidVolumeAtLevel (Vb), BidOrdersAtLevel (Nb), AskPriceAtLevel (a), AskYieldAtLevel (Ya), AskVolumeAtLevel (Va), AskOrdersAtLevel (Na), DateExec (Dx), TimeExecUs (TXu)
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_message.name = "Orderbook Message"

-- Codes: Orderbook Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tx"] = true, ["Of"] = true, ["LDb"] = true, ["LDs"] = true, ["d"] = true, ["b"] = true, ["BYd"] = true, ["Yb"] = true, ["Vb"] = true, ["Nb"] = true, ["a"] = true, ["Ya"] = true, ["Va"] = true, ["Na"] = true, ["Dx"] = true, ["TXu"] = true }

-- Mandatory: Orderbook Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_message.mandatory = { "n", "i", "Si", "s" }

-- Dissect: Orderbook Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_message, buffer(offset, size), "OBk")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.orderbook_message)
  return offset + size
end

-- Orderbook Reference Price Message (OBRf): Real-Time Messages
-- mandatory: SequenceNumber (n), SourceId (Si), SourceSystem (s), IdCode (i), UpdateCode (Uc), ReferencePriceDate (RPd), ReferencePriceTime (RPt)
-- optional: ReferencePrice (RPr), ReferencePriceYield (RPRy), ReferencePriceUpperLimit (RPu), ReferencePriceLowerLimit (RPl), StaticReferencePrice (SRPr), StaticReferencePriceUpperLimit (SRPu), StaticReferencePriceLowerLimit (SRPl), SettlementPrice (SEp), SettlementPriceType (SPt), ShortSellAllowed (SSa)
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_reference_price_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_reference_price_message.name = "Orderbook Reference Price Message"

-- Codes: Orderbook Reference Price Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_reference_price_message.codes = { ["n"] = true, ["Si"] = true, ["s"] = true, ["i"] = true, ["Uc"] = true, ["RPr"] = true, ["RPRy"] = true, ["RPu"] = true, ["RPl"] = true, ["RPd"] = true, ["RPt"] = true, ["SRPr"] = true, ["SRPu"] = true, ["SRPl"] = true, ["SEp"] = true, ["SPt"] = true, ["SSa"] = true }

-- Mandatory: Orderbook Reference Price Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_reference_price_message.mandatory = { "n", "Si", "s", "i", "Uc", "RPd", "RPt" }

-- Dissect: Orderbook Reference Price Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_reference_price_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_reference_price_message, buffer(offset, size), "OBRf")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.orderbook_reference_price_message)
  return offset + size
end

-- Orderbook State Message (OKs): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), OrderbookStateCode (OSt)
-- optional: TimeExec (Tx), TimeExecUs (TXu)
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_message.name = "Orderbook State Message"

-- Codes: Orderbook State Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tx"] = true, ["OSt"] = true, ["TXu"] = true }

-- Mandatory: Orderbook State Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_message.mandatory = { "n", "i", "Si", "s", "OSt" }

-- Dissect: Orderbook State Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_state_message, buffer(offset, size), "OKs")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_message)
  return offset + size
end

-- Orderbook Summary Message (OBs): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), TimeExec (Tx), Date (Dt)
-- optional: OrderbookStateCode (OSt), IsOfficialClosingPrice (ISOc), IsOfficialClosingTurnover (ISOt), BidPriceDiff (d), BidPriceAtLevel1 (BPr), AskPriceAtLevel1 (APl), FirstPrice (Pf), LastPrice (Pl), HighPrice (Ph), LowPrice (LOp), AveragePrice (Pa), DiffLastPrice (Pd), BidYieldDiff (BYd), BidYieldAtLevel1 (BYl), AskYieldAtLevel1 (AYa), FirstYield (Yf), LastYield (Yl), HighYield (Yh), LowYield (Yo), AverageYield (Yv), DiffLastYield (Yd), NumberOfTrades (ANt), AccumulatedVolume (Aq), ReportedVolume (Rq), AccumulatedTurnover (At), ReportedTurnover (Rt), HighPriceMonth (HPm), HighYieldMonth (HYm), HighPriceMonthDate (HPMd), LowPriceMonth (LPm), LowYieldMonth (LYm), LowPriceMonthDate (LPMd), HighPriceYear (HPy), HighYieldYear (HYy), HighPriceYearDate (HPYd), LowPriceYear (LPy), LowYieldYear (LYy), LowPriceYearDate (LPYd), HighPriceLife (HPl), HighYieldLife (HYl), HighPriceLifeDate (HPLd), LowPriceLife (LPl), LowYieldLife (LYl), LowPriceLifeDate (LPLd), LastTradedDate (LTd), LastPaidDate (LPd), MarketCapital (MCa), AdjustedClosingPrice (ACp), LastTradeVolume (LTv), HighPrice52Week (HPw), LowPrice52Week (LPw), AskVolumeAtLevel1 (VAl), BidVolumeAtLevel1 (VBl), OfficialClosingPrice (POf), TWAP (TWAp)
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_summary_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_summary_message.name = "Orderbook Summary Message"

-- Codes: Orderbook Summary Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_summary_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tx"] = true, ["Dt"] = true, ["OSt"] = true, ["ISOc"] = true, ["ISOt"] = true, ["d"] = true, ["BPr"] = true, ["APl"] = true, ["Pf"] = true, ["Pl"] = true, ["Ph"] = true, ["LOp"] = true, ["Pa"] = true, ["Pd"] = true, ["BYd"] = true, ["BYl"] = true, ["AYa"] = true, ["Yf"] = true, ["Yl"] = true, ["Yh"] = true, ["Yo"] = true, ["Yv"] = true, ["Yd"] = true, ["ANt"] = true, ["Aq"] = true, ["Rq"] = true, ["At"] = true, ["Rt"] = true, ["HPm"] = true, ["HYm"] = true, ["HPMd"] = true, ["LPm"] = true, ["LYm"] = true, ["LPMd"] = true, ["HPy"] = true, ["HYy"] = true, ["HPYd"] = true, ["LPy"] = true, ["LYy"] = true, ["LPYd"] = true, ["HPl"] = true, ["HYl"] = true, ["HPLd"] = true, ["LPl"] = true, ["LYl"] = true, ["LPLd"] = true, ["LTd"] = true, ["LPd"] = true, ["MCa"] = true, ["ACp"] = true, ["LTv"] = true, ["HPw"] = true, ["LPw"] = true, ["VAl"] = true, ["VBl"] = true, ["POf"] = true, ["TWAp"] = true }

-- Mandatory: Orderbook Summary Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_summary_message.mandatory = { "n", "i", "Si", "s", "Tx", "Dt" }

-- Dissect: Orderbook Summary Message
tadawul_saudiexchange_xstream_tip_v1_23.orderbook_summary_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.orderbook_summary_message, buffer(offset, size), "OBs")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.orderbook_summary_message)
  return offset + size
end

-- Periodic Indicators Message (PEr): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), PeriodStart (PSt), PeriodStop (PSp), EndOfDay (EOd)
-- optional: TWAS (WAs), RTWAS (RWa), TWABBid (WBb), TWABAsk (WBa), TVWAQ (WVq), BEVWAPAsk (BWs), BEVWAPBid (BWb), TotalVolumeAsk (TVs), TotalVolumeBid (TVb), TVOBAskVolume (BAv), TVOBAskValue (BAu), TNOBAsk (NBa), TVOAAskVolume (AAv), TVOAAskValue (AAu), TNOAAsk (ABa), TVOBBidVolume (BBv), TVOBBidValue (BBu), TNOBBid (NBb), TVOABidVolume (ABv), TVOABidValue (ABu), TNOABid (ABb), TVOBVolume (BMv), TVOBValue (BMu), TNOB (NBm), TVOAVolume (AMv), TVOAValue (AMu), TNOA (ABm), TotalOrderCoverage (OCt), BidOrderCoverage (OCb), AskOrderCoverage (OCa), BAIBest (BAb), BAIAll (BAa), CIBid (CIb), CIAsk (CIa), LocalRoundTripClasses (LMc), LocalRoundTripCosts (LMv), LocalRoundTripCoverages (LMg), ReferenceRoundTripClasses (RMc), ReferenceRoundTripCosts (RMv), ReferenceRoundTripCoverages (RMg)
tadawul_saudiexchange_xstream_tip_v1_23.periodic_indicators_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.periodic_indicators_message.name = "Periodic Indicators Message"

-- Codes: Periodic Indicators Message
tadawul_saudiexchange_xstream_tip_v1_23.periodic_indicators_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["PSt"] = true, ["PSp"] = true, ["EOd"] = true, ["WAs"] = true, ["RWa"] = true, ["WBb"] = true, ["WBa"] = true, ["WVq"] = true, ["BWs"] = true, ["BWb"] = true, ["TVs"] = true, ["TVb"] = true, ["BAv"] = true, ["BAu"] = true, ["NBa"] = true, ["AAv"] = true, ["AAu"] = true, ["ABa"] = true, ["BBv"] = true, ["BBu"] = true, ["NBb"] = true, ["ABv"] = true, ["ABu"] = true, ["ABb"] = true, ["BMv"] = true, ["BMu"] = true, ["NBm"] = true, ["AMv"] = true, ["AMu"] = true, ["ABm"] = true, ["OCt"] = true, ["OCb"] = true, ["OCa"] = true, ["BAb"] = true, ["BAa"] = true, ["CIb"] = true, ["CIa"] = true, ["LMc"] = true, ["LMv"] = true, ["LMg"] = true, ["RMc"] = true, ["RMv"] = true, ["RMg"] = true }

-- Mandatory: Periodic Indicators Message
tadawul_saudiexchange_xstream_tip_v1_23.periodic_indicators_message.mandatory = { "n", "i", "Si", "s", "PSt", "PSp", "EOd" }

-- Dissect: Periodic Indicators Message
tadawul_saudiexchange_xstream_tip_v1_23.periodic_indicators_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.periodic_indicators_message, buffer(offset, size), "PEr")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.periodic_indicators_message)
  return offset + size
end

-- Realtime Request Message (RTr): Request Messages
-- mandatory: Scope (QSCo)
-- optional: StartSequenceNumber (Sn), RequestDate (QDAy), EndSequenceNumber (En)
tadawul_saudiexchange_xstream_tip_v1_23.realtime_request_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.realtime_request_message.name = "Realtime Request Message"

-- Codes: Realtime Request Message
tadawul_saudiexchange_xstream_tip_v1_23.realtime_request_message.codes = { ["Sn"] = true, ["QDAy"] = true, ["En"] = true, ["QSCo"] = true }

-- Mandatory: Realtime Request Message
tadawul_saudiexchange_xstream_tip_v1_23.realtime_request_message.mandatory = { "QSCo" }

-- Dissect: Realtime Request Message
tadawul_saudiexchange_xstream_tip_v1_23.realtime_request_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.realtime_request_message, buffer(offset, size), "RTr")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.realtime_request_message)
  return offset + size
end

-- Trade Halt Message (TRh): Real-Time Messages
-- mandatory: SequenceNumber (n), SourceId (Si), SourceSystem (s), ObjectType (OBt)
-- optional: IdCode (i), TimeExec (Tx), SuspResume (SRe), StopCodes (STc), TimeExecUs (TXu)
tadawul_saudiexchange_xstream_tip_v1_23.trade_halt_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.trade_halt_message.name = "Trade Halt Message"

-- Codes: Trade Halt Message
tadawul_saudiexchange_xstream_tip_v1_23.trade_halt_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tx"] = true, ["OBt"] = true, ["SRe"] = true, ["STc"] = true, ["TXu"] = true }

-- Mandatory: Trade Halt Message
tadawul_saudiexchange_xstream_tip_v1_23.trade_halt_message.mandatory = { "n", "Si", "s", "OBt" }

-- Dissect: Trade Halt Message
tadawul_saudiexchange_xstream_tip_v1_23.trade_halt_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_halt_message, buffer(offset, size), "TRh")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.trade_halt_message)
  return offset + size
end

-- Trade Message (TRd): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), TradedQuantity (Tq)
-- optional: TradeNumber (Tn), TimeExec (Tx), TimestampAgreement (Ta), TimestampDissemination (TDi), SettlementDate (STd), TradedPrice (Tp), TradedYield (Ty), TradeBuyer (Tb), TradeSeller (Ts), TradeType (Tt), TradeUpdatesLastPaid (Ul), TradeUpdatesHighLow (Uh), TradeUpdatesAverage (Ua), TradeUpdatesTurnover (Uv), IsLatestTrade (Lt), OutsideSpread (Os), SettlementAmount (SEa), AccruedInterestAmount (AIa), TimeExecUs (TXu)
tadawul_saudiexchange_xstream_tip_v1_23.trade_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.trade_message.name = "Trade Message"

-- Codes: Trade Message
tadawul_saudiexchange_xstream_tip_v1_23.trade_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tn"] = true, ["Tx"] = true, ["Ta"] = true, ["TDi"] = true, ["STd"] = true, ["Tp"] = true, ["Ty"] = true, ["Tq"] = true, ["Tb"] = true, ["Ts"] = true, ["Tt"] = true, ["Ul"] = true, ["Uh"] = true, ["Ua"] = true, ["Uv"] = true, ["Lt"] = true, ["Os"] = true, ["SEa"] = true, ["AIa"] = true, ["TXu"] = true }

-- Mandatory: Trade Message
tadawul_saudiexchange_xstream_tip_v1_23.trade_message.mandatory = { "n", "i", "Si", "s", "Tq" }

-- Dissect: Trade Message
tadawul_saudiexchange_xstream_tip_v1_23.trade_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_message, buffer(offset, size), "TRd")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.trade_message)
  return offset + size
end

-- Trade Statistics Message (TSt): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s)
-- optional: FirstPrice (Pf), LastPrice (Pl), HighPrice (Ph), LowPrice (LOp), AveragePrice (Pa), DiffLastPrice (Pd), FirstYield (Yf), LastYield (Yl), HighYield (Yh), LowYield (Yo), AverageYield (Yv), DiffLastYield (Yd), NumberOfTrades (ANt), AccumulatedVolume (Aq), ReportedVolume (Rq), AccumulatedTurnover (At), ReportedTurnover (Rt), LastTradeReportPrice (LTRp), LastTradeReportQuantity (LTRq), DiffLastPricePercent (PLp), BookRatio (Br), MarketCap (CAp), PriceEarningsRatio (Pr), AverageVolume (Av), LastTradeVolume (LTv), TWAP (TWAp)
tadawul_saudiexchange_xstream_tip_v1_23.trade_statistics_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.trade_statistics_message.name = "Trade Statistics Message"

-- Codes: Trade Statistics Message
tadawul_saudiexchange_xstream_tip_v1_23.trade_statistics_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Pf"] = true, ["Pl"] = true, ["Ph"] = true, ["LOp"] = true, ["Pa"] = true, ["Pd"] = true, ["Yf"] = true, ["Yl"] = true, ["Yh"] = true, ["Yo"] = true, ["Yv"] = true, ["Yd"] = true, ["ANt"] = true, ["Aq"] = true, ["Rq"] = true, ["At"] = true, ["Rt"] = true, ["LTRp"] = true, ["LTRq"] = true, ["PLp"] = true, ["Br"] = true, ["CAp"] = true, ["Pr"] = true, ["Av"] = true, ["LTv"] = true, ["TWAp"] = true }

-- Mandatory: Trade Statistics Message
tadawul_saudiexchange_xstream_tip_v1_23.trade_statistics_message.mandatory = { "n", "i", "Si", "s" }

-- Dissect: Trade Statistics Message
tadawul_saudiexchange_xstream_tip_v1_23.trade_statistics_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.trade_statistics_message, buffer(offset, size), "TSt")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.trade_statistics_message)
  return offset + size
end

-- Turnover List Update Message (TLu): Real-Time Messages
-- mandatory: SequenceNumber (n), IdCode (i), SourceId (Si), SourceSystem (s), TimeExec (Tx), TimeExecUs (TXu)
-- optional: AccumulatedTurnover (At), TradedQuantity (Tq), UnchangedBids (Bu), PlusBids (Bp), MinusBids (Bm), UnchangedPaid (Pu), PlusPaid (Pp), MinusPaid (Pm), NumberOfTrades (ANt), TotalTraded (TOt)
tadawul_saudiexchange_xstream_tip_v1_23.turnover_list_update_message = {}
tadawul_saudiexchange_xstream_tip_v1_23.turnover_list_update_message.name = "Turnover List Update Message"

-- Codes: Turnover List Update Message
tadawul_saudiexchange_xstream_tip_v1_23.turnover_list_update_message.codes = { ["n"] = true, ["i"] = true, ["Si"] = true, ["s"] = true, ["Tx"] = true, ["At"] = true, ["Tq"] = true, ["Bu"] = true, ["Bp"] = true, ["Bm"] = true, ["Pu"] = true, ["Pp"] = true, ["Pm"] = true, ["ANt"] = true, ["TOt"] = true, ["TXu"] = true }

-- Mandatory: Turnover List Update Message
tadawul_saudiexchange_xstream_tip_v1_23.turnover_list_update_message.mandatory = { "n", "i", "Si", "s", "Tx", "TXu" }

-- Dissect: Turnover List Update Message
tadawul_saudiexchange_xstream_tip_v1_23.turnover_list_update_message.dissect = function(buffer, offset, size, packet, parent, tokens)
  parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.turnover_list_update_message, buffer(offset, size), "TLu")
  tadawul_saudiexchange_xstream_tip_v1_23.tip_fields(buffer, packet, parent, tokens, tadawul_saudiexchange_xstream_tip_v1_23.turnover_list_update_message)
  return offset + size
end

-- Message dispatch: type token to message
tadawul_saudiexchange_xstream_tip_v1_23.messages = {
  ["BDBo"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_bond_message,
  ["BDCf"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_cash_flow_message,
  ["BDDe"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_derivative_message,
  ["BDIm"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_member_message,
  ["BDIn"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_index_message,
  ["BDIs"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_issuer_message,
  ["BDLi"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_message,
  ["BDLm"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_list_member_message,
  ["BDRi"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_right_message,
  ["BDSh"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_share_message,
  ["BDTe"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_table_entry_message,
  ["BDa"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_request_message,
  ["BDm"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_market_message,
  ["BDx"] = tadawul_saudiexchange_xstream_tip_v1_23.basic_data_exchange_message,
  ["EOs"] = tadawul_saudiexchange_xstream_tip_v1_23.end_of_stream_message,
  ["GEn"] = tadawul_saudiexchange_xstream_tip_v1_23.general_reply_message,
  ["HBt"] = tadawul_saudiexchange_xstream_tip_v1_23.heartbeat_message,
  ["INd"] = tadawul_saudiexchange_xstream_tip_v1_23.index_update_message,
  ["INo"] = tadawul_saudiexchange_xstream_tip_v1_23.indicative_opening_message,
  ["INs"] = tadawul_saudiexchange_xstream_tip_v1_23.index_summary_message,
  ["LGf"] = tadawul_saudiexchange_xstream_tip_v1_23.logoff_message,
  ["LGn"] = tadawul_saudiexchange_xstream_tip_v1_23.logon_message,
  ["NEw"] = tadawul_saudiexchange_xstream_tip_v1_23.news_message,
  ["OBRf"] = tadawul_saudiexchange_xstream_tip_v1_23.orderbook_reference_price_message,
  ["OBk"] = tadawul_saudiexchange_xstream_tip_v1_23.orderbook_message,
  ["OBs"] = tadawul_saudiexchange_xstream_tip_v1_23.orderbook_summary_message,
  ["ODs"] = tadawul_saudiexchange_xstream_tip_v1_23.order_depth_snapshot_message,
  ["OKs"] = tadawul_saudiexchange_xstream_tip_v1_23.orderbook_state_message,
  ["PEr"] = tadawul_saudiexchange_xstream_tip_v1_23.periodic_indicators_message,
  ["RTr"] = tadawul_saudiexchange_xstream_tip_v1_23.realtime_request_message,
  ["STa"] = tadawul_saudiexchange_xstream_tip_v1_23.market_state_message,
  ["TLu"] = tadawul_saudiexchange_xstream_tip_v1_23.turnover_list_update_message,
  ["TRd"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_message,
  ["TRh"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_halt_message,
  ["TSt"] = tadawul_saudiexchange_xstream_tip_v1_23.trade_statistics_message,
}


-----------------------------------------------------------------------
-- Tadawul SaudiExchange XStream Tip 1.23 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Body Length: Length in bytes of the body, including its trailing message delimiter

tadawul_saudiexchange_xstream_tip_v1_23.body_length = {}

-- Size: Body Length
tadawul_saudiexchange_xstream_tip_v1_23.body_length.size = 2

-- Parse: Body Length
tadawul_saudiexchange_xstream_tip_v1_23.body_length.parse = TvbRange.uint

-- Display: Body Length
tadawul_saudiexchange_xstream_tip_v1_23.body_length.display = function(value)
  return "Body Length: "..value
end

-- Dissect: Body Length
tadawul_saudiexchange_xstream_tip_v1_23.body_length.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.body_length.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.body_length.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.body_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.body_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Body Type: Code identifying the body content carried by this frame

tadawul_saudiexchange_xstream_tip_v1_23.body_type = {}

-- Size: Body Type
tadawul_saudiexchange_xstream_tip_v1_23.body_type.size = 1

-- Parse: Body Type
tadawul_saudiexchange_xstream_tip_v1_23.body_type.parse = TvbRange.uint

-- Display: Body Type
tadawul_saudiexchange_xstream_tip_v1_23.body_type.labels = {
  [5] = "Body Type: Tip Data Packet (5)",
}

tadawul_saudiexchange_xstream_tip_v1_23.body_type.display = function(value)
  return tadawul_saudiexchange_xstream_tip_v1_23.body_type.labels[value] or "Body Type: Unknown("..value..")"
end

-- Dissect: Body Type
tadawul_saudiexchange_xstream_tip_v1_23.body_type.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.body_type.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.body_type.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.body_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.body_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Extension Header Length: Number of data bytes following the entry header

tadawul_saudiexchange_xstream_tip_v1_23.extension_header_length = {}

-- Size: Extension Header Length
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_length.size = 1

-- Parse: Extension Header Length
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_length.parse = TvbRange.uint

-- Display: Extension Header Length
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_length.display = function(value)
  return "Extension Header Length: "..value
end

-- Dissect: Extension Header Length
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_length.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_length.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_length.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_header_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Extension Header Tag: Identifies the extension header entry

tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag = {}

-- Size: Extension Header Tag
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag.size = 1

-- Parse: Extension Header Tag
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag.parse = TvbRange.uint

-- Display: Extension Header Tag
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag.labels = {
  [0] = "Extension Header Tag: None (0)",
  [1] = "Extension Header Tag: Client Txn Id (1)",
  [2] = "Extension Header Tag: Service Time (2)",
  [3] = "Extension Header Tag: Keep Alive (3)",
  [4] = "Extension Header Tag: Timestamp (4)",
  [5] = "Extension Header Tag: Key Id (5)",
  [6] = "Extension Header Tag: Queue Alert (6)",
  [7] = "Extension Header Tag: Compression Algorithm (7)",
  [8] = "Extension Header Tag: Encryption Algorithm (8)",
  [9] = "Extension Header Tag: Session State (9)",
  [10] = "Extension Header Tag: Protocol Version (10)",
}

tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag.display = function(value)
  return tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag.labels[value] or "Extension Header Tag: Unknown("..value..")"
end

-- Dissect: Extension Header Tag
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_header_tag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Extension Header Value: Data of an entry with no defined tag, skipped by its length

tadawul_saudiexchange_xstream_tip_v1_23.extension_header_value = {}

-- Display: Extension Header Value
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_value.display = function(value)
  return "Extension Header Value: "..value
end

-- Dissect runtime sized field: Extension Header Value
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_value.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_value.display(value, packet, parent, size)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_header_value, range, range:raw(), display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Extension Headers Length: Length in bytes of the extension headers region between the frame
-- header and the body

tadawul_saudiexchange_xstream_tip_v1_23.extension_headers_length = {}

-- Size: Extension Headers Length
tadawul_saudiexchange_xstream_tip_v1_23.extension_headers_length.size = 1

-- Parse: Extension Headers Length
tadawul_saudiexchange_xstream_tip_v1_23.extension_headers_length.parse = TvbRange.uint

-- Display: Extension Headers Length
tadawul_saudiexchange_xstream_tip_v1_23.extension_headers_length.display = function(value)
  return "Extension Headers Length: "..value
end

-- Dissect: Extension Headers Length
tadawul_saudiexchange_xstream_tip_v1_23.extension_headers_length.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.extension_headers_length.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.extension_headers_length.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.extension_headers_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_headers_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Delimiter: Terminates every Xmp body; counted by the Body Length

tadawul_saudiexchange_xstream_tip_v1_23.message_delimiter = {}

-- Size: Message Delimiter
tadawul_saudiexchange_xstream_tip_v1_23.message_delimiter.size = 1

-- Parse: Message Delimiter
tadawul_saudiexchange_xstream_tip_v1_23.message_delimiter.parse = TvbRange.uint

-- Display: Message Delimiter
tadawul_saudiexchange_xstream_tip_v1_23.message_delimiter.display = function(value)
  return "Message Delimiter: "..value
end

-- Dissect: Message Delimiter
tadawul_saudiexchange_xstream_tip_v1_23.message_delimiter.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.message_delimiter.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.message_delimiter.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.message_delimiter.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.message_delimiter, range, value, display)

  return offset + length, value
end

-- Tip Message: a tip message, dispatched on its type token
tadawul_saudiexchange_xstream_tip_v1_23.tip_message = {}

-- Dissect runtime sized field: Tip Message, as a tip message
tadawul_saudiexchange_xstream_tip_v1_23.tip_message.dissect = function(buffer, offset, packet, parent, size)
  local tokens = tadawul_saudiexchange_xstream_tip_v1_23.tip_tokens(buffer, offset, size)
  if #tokens == 0 then
    return offset + size
  end

  local type = buffer(tokens[1].offset, tokens[1].length):string()
  local message = tadawul_saudiexchange_xstream_tip_v1_23.messages[type]
  if message == nil then
    local item = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_message, buffer(offset, size))
    item:add_proto_expert_info(tadawul_saudiexchange_xstream_tip_v1_23.experts.unknown_message, "Unknown tip message type: "..type)
  else
    message.dissect(buffer, offset, size, packet, parent, tokens)
  end
  packet.cols.info:append(type.." ")

  return offset + size, type
end

-----------------------------------------------------------------------
-- Xmp Client Txn Id: Client transaction identification, non zero

tadawul_saudiexchange_xstream_tip_v1_23.xmp_client_txn_id = {}

-- Size: Xmp Client Txn Id
tadawul_saudiexchange_xstream_tip_v1_23.xmp_client_txn_id.size = 4

-- Parse: Xmp Client Txn Id
tadawul_saudiexchange_xstream_tip_v1_23.xmp_client_txn_id.parse = TvbRange.uint

-- Display: Xmp Client Txn Id
tadawul_saudiexchange_xstream_tip_v1_23.xmp_client_txn_id.display = function(value)
  return "Xmp Client Txn Id: "..value
end

-- Dissect: Xmp Client Txn Id
tadawul_saudiexchange_xstream_tip_v1_23.xmp_client_txn_id.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_client_txn_id.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_client_txn_id.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_client_txn_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_client_txn_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Xmp Compression Algorithm: Compression algorithm, specified once before application logon

tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm = {}

-- Size: Xmp Compression Algorithm
tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm.size = 1

-- Parse: Xmp Compression Algorithm
tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm.parse = TvbRange.uint

-- Display: Xmp Compression Algorithm
tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm.labels = {
  [0] = "Xmp Compression Algorithm: None (0)",
  [1] = "Xmp Compression Algorithm: Lz1 (1)",
}

tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm.display = function(value)
  return tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm.labels[value] or "Xmp Compression Algorithm: Unknown("..value..")"
end

-- Dissect: Xmp Compression Algorithm
tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_compression_algorithm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Xmp Encryption Algorithm: Encryption algorithm, in the key exchange request

tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm = {}

-- Size: Xmp Encryption Algorithm
tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm.size = 1

-- Parse: Xmp Encryption Algorithm
tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm.parse = TvbRange.uint

-- Display: Xmp Encryption Algorithm
tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm.labels = {
  [0] = "Xmp Encryption Algorithm: None (0)",
  [1] = "Xmp Encryption Algorithm: Rc4 (1)",
  [2] = "Xmp Encryption Algorithm: Des (2)",
}

tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm.display = function(value)
  return tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm.labels[value] or "Xmp Encryption Algorithm: Unknown("..value..")"
end

-- Dissect: Xmp Encryption Algorithm
tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_encryption_algorithm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Xmp Keep Alive State: Turns keep alive handling on or off

tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state = {}

-- Size: Xmp Keep Alive State
tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.size = 1

-- Parse: Xmp Keep Alive State
tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.parse = TvbRange.uint

-- Display: Xmp Keep Alive State
tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.labels = {
  [0] = "Xmp Keep Alive State: Off (0)",
  [1] = "Xmp Keep Alive State: On (1)",
}

tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.display = function(value)
  return tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.labels[value] or "Xmp Keep Alive State: Unknown("..value..")"
end

-- Dissect: Xmp Keep Alive State
tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_keep_alive_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Xmp Key Id: Numeric id for key exchange operations

tadawul_saudiexchange_xstream_tip_v1_23.xmp_key_id = {}

-- Size: Xmp Key Id
tadawul_saudiexchange_xstream_tip_v1_23.xmp_key_id.size = 4

-- Parse: Xmp Key Id
tadawul_saudiexchange_xstream_tip_v1_23.xmp_key_id.parse = TvbRange.uint

-- Display: Xmp Key Id
tadawul_saudiexchange_xstream_tip_v1_23.xmp_key_id.display = function(value)
  return "Xmp Key Id: "..value
end

-- Dissect: Xmp Key Id
tadawul_saudiexchange_xstream_tip_v1_23.xmp_key_id.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_key_id.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_key_id.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_key_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_key_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Xmp Protocol Version

tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version = {}

-- Size: Xmp Protocol Version
tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version.size = 1

-- Parse: Xmp Protocol Version
tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version.parse = TvbRange.uint

-- Display: Xmp Protocol Version
tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version.labels = {
  [0] = "Xmp Protocol Version: None (0)",
  [1] = "Xmp Protocol Version: Current (1)",
}

tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version.display = function(value)
  return tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version.labels[value] or "Xmp Protocol Version: Unknown("..value..")"
end

-- Dissect: Xmp Protocol Version
tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_protocol_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Xmp Queue Alert: Milliseconds the exchange has buffered messages waiting to send to the client,
-- worst case; at least 500

tadawul_saudiexchange_xstream_tip_v1_23.xmp_queue_alert = {}

-- Size: Xmp Queue Alert
tadawul_saudiexchange_xstream_tip_v1_23.xmp_queue_alert.size = 4

-- Parse: Xmp Queue Alert
tadawul_saudiexchange_xstream_tip_v1_23.xmp_queue_alert.parse = TvbRange.uint

-- Display: Xmp Queue Alert
tadawul_saudiexchange_xstream_tip_v1_23.xmp_queue_alert.display = function(value)
  return "Xmp Queue Alert: "..value
end

-- Dissect: Xmp Queue Alert
tadawul_saudiexchange_xstream_tip_v1_23.xmp_queue_alert.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_queue_alert.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_queue_alert.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_queue_alert.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_queue_alert, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Xmp Service Time: Service time in the exchange for the transaction, in milliseconds

tadawul_saudiexchange_xstream_tip_v1_23.xmp_service_time = {}

-- Size: Xmp Service Time
tadawul_saudiexchange_xstream_tip_v1_23.xmp_service_time.size = 4

-- Parse: Xmp Service Time
tadawul_saudiexchange_xstream_tip_v1_23.xmp_service_time.parse = TvbRange.uint

-- Display: Xmp Service Time
tadawul_saudiexchange_xstream_tip_v1_23.xmp_service_time.display = function(value)
  return "Xmp Service Time: "..value
end

-- Dissect: Xmp Service Time
tadawul_saudiexchange_xstream_tip_v1_23.xmp_service_time.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_service_time.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_service_time.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_service_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_service_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Xmp Session State: State of the session

tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state = {}

-- Size: Xmp Session State
tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state.size = 1

-- Parse: Xmp Session State
tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state.parse = TvbRange.uint

-- Display: Xmp Session State
tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state.labels = {
  [0] = "Xmp Session State: None (0)",
  [1] = "Xmp Session State: Offline (1)",
  [2] = "Xmp Session State: Catchup (2)",
  [3] = "Xmp Session State: Online (3)",
}

tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state.display = function(value)
  return tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state.labels[value] or "Xmp Session State: Unknown("..value..")"
end

-- Dissect: Xmp Session State
tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_session_state, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Xmp Timestamp Microseconds: Microseconds within the second

tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_microseconds = {}

-- Size: Xmp Timestamp Microseconds
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_microseconds.size = 4

-- Parse: Xmp Timestamp Microseconds
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_microseconds.parse = TvbRange.uint

-- Display: Xmp Timestamp Microseconds
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_microseconds.display = function(value)
  return "Xmp Timestamp Microseconds: "..value
end

-- Dissect: Xmp Timestamp Microseconds
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_microseconds.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_microseconds.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_microseconds.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_microseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_timestamp_microseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Xmp Timestamp Seconds: Unix time: seconds since 1970-01-01 00:00:00 UTC

tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_seconds = {}

-- Size: Xmp Timestamp Seconds
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_seconds.size = 4

-- Parse: Xmp Timestamp Seconds
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_seconds.parse = TvbRange.uint

-- Display: Xmp Timestamp Seconds
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_seconds.display = function(value)
  return "Xmp Timestamp Seconds: "..value
end

-- Dissect: Xmp Timestamp Seconds
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_seconds.dissect = function(buffer, offset, packet, parent)
  local length = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_seconds.size
  local range = buffer(offset, length)
  local value = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_seconds.parse(range)
  local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_seconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_timestamp_seconds, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Tadawul SaudiExchange XStream Tip 1.23
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Tip Data Packet: An Xmp frame body carrying exactly one TIP tagged-text message, terminated by
-- the message delimiter the Body Length counts

tadawul_saudiexchange_xstream_tip_v1_23.tip_data_packet = {}

-- Size of Tip Data Packet: not written, it needs Body Length passed down from Xmp Packet

-- Display: Tip Data Packet
tadawul_saudiexchange_xstream_tip_v1_23.tip_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tip Data Packet
tadawul_saudiexchange_xstream_tip_v1_23.tip_data_packet.fields = function(buffer, offset, packet, parent, body_length)
  local index = offset

  -- Runtime Size Of: Tip Message
  local size_of_tip_message = body_length - 1

  -- Tip Message: 0 Byte
  index, tip_message = tadawul_saudiexchange_xstream_tip_v1_23.tip_message.dissect(buffer, index, packet, parent, size_of_tip_message)

  -- Message Delimiter: 1 Byte Unsigned Fixed Width Integer
  index, message_delimiter = tadawul_saudiexchange_xstream_tip_v1_23.message_delimiter.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tip Data Packet
tadawul_saudiexchange_xstream_tip_v1_23.tip_data_packet.dissect = function(buffer, offset, packet, parent, body_length)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.tip_data_packet, buffer(offset, 0))
    local index = tadawul_saudiexchange_xstream_tip_v1_23.tip_data_packet.fields(buffer, offset, packet, parent, body_length)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_xstream_tip_v1_23.tip_data_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_xstream_tip_v1_23.tip_data_packet.fields(buffer, offset, packet, parent, body_length)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

tadawul_saudiexchange_xstream_tip_v1_23.payload = {}

-- Dissect: Payload
tadawul_saudiexchange_xstream_tip_v1_23.payload.dissect = function(buffer, offset, packet, parent, body_type, body_length)
  -- Dissect Tip Data Packet
  if body_type == 5 then
    return tadawul_saudiexchange_xstream_tip_v1_23.tip_data_packet.dissect(buffer, offset, packet, parent, body_length)
  end

  return offset
end

-----------------------------------------------------------------------
-- Xmp Timestamp: Microsecond timestamp, or with no data a request for one

tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp = {}

-- Calculate size of: Xmp Timestamp
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp.size = function(buffer, offset)
  local index = 0

  local extension_header_length = buffer(offset - 1, 1):uint()

  if extension_header_length > 0 then
    index = index + tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_seconds.size

  end

  local extension_header_length = buffer(offset - 1, 1):uint()

  if extension_header_length > 0 then
    index = index + tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_microseconds.size

  end

  return index
end

-- Display: Xmp Timestamp
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Xmp Timestamp
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Extension Header Length
  local extension_header_length = buffer(offset - 1, 1):uint()

  -- Runtime optional field: Xmp Timestamp Seconds
  local xmp_timestamp_seconds = nil

  local xmp_timestamp_seconds_exists = extension_header_length > 0

  if xmp_timestamp_seconds_exists then
    index, xmp_timestamp_seconds = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_seconds.dissect(buffer, index, packet, parent)
  end

  -- Runtime optional field: Xmp Timestamp Microseconds
  local xmp_timestamp_microseconds = nil

  local xmp_timestamp_microseconds_exists = extension_header_length > 0

  if xmp_timestamp_microseconds_exists then
    index, xmp_timestamp_microseconds = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp_microseconds.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Xmp Timestamp
tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_timestamp, buffer(offset, 0))
    local index = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Xmp Keep Alive: Keep alive: a state, or with no data an ordinary keep alive

tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive = {}

-- Calculate size of: Xmp Keep Alive
tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive.size = function(buffer, offset)
  local index = 0

  local extension_header_length = buffer(offset - 1, 1):uint()

  if extension_header_length > 0 then
    index = index + tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.size

  end

  return index
end

-- Display: Xmp Keep Alive
tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Xmp Keep Alive
tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Extension Header Length
  local extension_header_length = buffer(offset - 1, 1):uint()

  -- Runtime optional field: Xmp Keep Alive State
  local xmp_keep_alive_state = nil

  local xmp_keep_alive_state_exists = extension_header_length > 0

  if xmp_keep_alive_state_exists then
    index, xmp_keep_alive_state = tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive_state.dissect(buffer, index, packet, parent)
  end

  return index
end

-- Dissect: Xmp Keep Alive
tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_keep_alive, buffer(offset, 0))
    local index = tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Extension Header Data: Branch

tadawul_saudiexchange_xstream_tip_v1_23.extension_header_data = {}

-- Dispatch: Extension Header Data
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_data.dispatch = {
  [1] = tadawul_saudiexchange_xstream_tip_v1_23.xmp_client_txn_id.dissect,
  [2] = tadawul_saudiexchange_xstream_tip_v1_23.xmp_service_time.dissect,
  [3] = tadawul_saudiexchange_xstream_tip_v1_23.xmp_keep_alive.dissect,
  [4] = tadawul_saudiexchange_xstream_tip_v1_23.xmp_timestamp.dissect,
  [5] = tadawul_saudiexchange_xstream_tip_v1_23.xmp_key_id.dissect,
  [6] = tadawul_saudiexchange_xstream_tip_v1_23.xmp_queue_alert.dissect,
  [7] = tadawul_saudiexchange_xstream_tip_v1_23.xmp_compression_algorithm.dissect,
  [8] = tadawul_saudiexchange_xstream_tip_v1_23.xmp_encryption_algorithm.dissect,
  [9] = tadawul_saudiexchange_xstream_tip_v1_23.xmp_session_state.dissect,
  [10] = tadawul_saudiexchange_xstream_tip_v1_23.xmp_protocol_version.dissect,
}

-- Dissect: Extension Header Data
tadawul_saudiexchange_xstream_tip_v1_23.extension_header_data.dissect = function(buffer, offset, packet, parent, extension_header_tag)
  local dissect = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_data.dispatch[extension_header_tag]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Extension Header Value

  -- Dependency element: Extension Header Length
  local extension_header_length = buffer(offset - 1, 1):uint()

  -- Runtime Size Of: Extension Header Value
  local size_of_extension_header_value = extension_header_length + 0
  return tadawul_saudiexchange_xstream_tip_v1_23.extension_header_value.dissect(buffer, offset, packet, parent, size_of_extension_header_value)
end

-----------------------------------------------------------------------
-- Extension Header: One tagged, variable length extension header entry

tadawul_saudiexchange_xstream_tip_v1_23.extension_header = {}

-- Display: Extension Header
tadawul_saudiexchange_xstream_tip_v1_23.extension_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extension Header
tadawul_saudiexchange_xstream_tip_v1_23.extension_header.fields = function(buffer, offset, packet, parent, size_of_extension_header)
  local index = offset

  -- Extension Header Tag: 1 Byte Unsigned Fixed Width Integer Enum with 11 values
  index, extension_header_tag = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_tag.dissect(buffer, index, packet, parent)

  -- Extension Header Length: 1 Byte Unsigned Fixed Width Integer
  index, extension_header_length = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_length.dissect(buffer, index, packet, parent)

  -- Extension Header Data: Runtime Type with 11 branches
  index = tadawul_saudiexchange_xstream_tip_v1_23.extension_header_data.dissect(buffer, index, packet, parent, extension_header_tag)

  return index
end

-- Dissect: Extension Header
tadawul_saudiexchange_xstream_tip_v1_23.extension_header.dissect = function(buffer, offset, packet, parent, size_of_extension_header)
  local index = offset + size_of_extension_header

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_header, buffer(offset, 0))
    local decoded, failure = pcall(tadawul_saudiexchange_xstream_tip_v1_23.extension_header.fields, bounded, offset, packet, parent, size_of_extension_header)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.undecoded, "Extension Header does not decode within its "..size_of_extension_header.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Extension Header reads "..(failure - offset).." of its "..size_of_extension_header.." bytes")
    end
    tree.set_len(parent, size_of_extension_header)
    local display = tadawul_saudiexchange_xstream_tip_v1_23.extension_header.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tadawul_saudiexchange_xstream_tip_v1_23.extension_header.fields, bounded, offset, packet, parent, size_of_extension_header)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.undecoded, "Extension Header does not decode within its "..size_of_extension_header.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Extension Header reads "..(failure - offset).." of its "..size_of_extension_header.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Extension Headers: Tagged, variable length extension header entries

tadawul_saudiexchange_xstream_tip_v1_23.extension_headers = {}

-- Display: Extension Headers
tadawul_saudiexchange_xstream_tip_v1_23.extension_headers.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extension Headers
tadawul_saudiexchange_xstream_tip_v1_23.extension_headers.fields = function(buffer, offset, packet, parent, size_of_extension_headers)
  local index = offset

  -- Dependency for Extension Header
  local end_of_payload = offset + size_of_extension_headers

  -- Extension Header: Struct of 3 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 1 + 1 > end_of_payload then
      parent:add_proto_expert_info(omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.undecoded, "Extension Header Length runs past the end of the payload")
      break
    end

    -- Dependency element: Extension Header Length
    local extension_header_length = buffer(index + 1, 1):uint()

    -- Runtime Size Of: Extension Header
    local size_of_extension_header = extension_header_length + 2

    -- Extension Header: Struct of 3 fields
    index, extension_header = tadawul_saudiexchange_xstream_tip_v1_23.extension_header.dissect(buffer, index, packet, parent, size_of_extension_header)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Extension Headers
tadawul_saudiexchange_xstream_tip_v1_23.extension_headers.dissect = function(buffer, offset, packet, parent, size_of_extension_headers)
  local index = offset + size_of_extension_headers

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.extension_headers, buffer(offset, 0))
    local decoded, failure = pcall(tadawul_saudiexchange_xstream_tip_v1_23.extension_headers.fields, bounded, offset, packet, parent, size_of_extension_headers)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.undecoded, "Extension Headers does not decode within its "..size_of_extension_headers.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Extension Headers reads "..(failure - offset).." of its "..size_of_extension_headers.." bytes")
    end
    tree.set_len(parent, size_of_extension_headers)
    local display = tadawul_saudiexchange_xstream_tip_v1_23.extension_headers.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tadawul_saudiexchange_xstream_tip_v1_23.extension_headers.fields, bounded, offset, packet, parent, size_of_extension_headers)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.undecoded, "Extension Headers does not decode within its "..size_of_extension_headers.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Extension Headers reads "..(failure - offset).." of its "..size_of_extension_headers.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Packet Header: Fixed four byte Xmp frame header

tadawul_saudiexchange_xstream_tip_v1_23.packet_header = {}

-- Size: Packet Header
tadawul_saudiexchange_xstream_tip_v1_23.packet_header.size =
  tadawul_saudiexchange_xstream_tip_v1_23.body_type.size + 
  tadawul_saudiexchange_xstream_tip_v1_23.extension_headers_length.size + 
  tadawul_saudiexchange_xstream_tip_v1_23.body_length.size

-- Display: Packet Header
tadawul_saudiexchange_xstream_tip_v1_23.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
tadawul_saudiexchange_xstream_tip_v1_23.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Body Type: 1 Byte Unsigned Fixed Width Integer Enum with 1 values
  index, body_type = tadawul_saudiexchange_xstream_tip_v1_23.body_type.dissect(buffer, index, packet, parent)

  -- Extension Headers Length: 1 Byte Unsigned Fixed Width Integer
  index, extension_headers_length = tadawul_saudiexchange_xstream_tip_v1_23.extension_headers_length.dissect(buffer, index, packet, parent)

  -- Body Length: 2 Byte Unsigned Fixed Width Integer
  index, body_length = tadawul_saudiexchange_xstream_tip_v1_23.body_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
tadawul_saudiexchange_xstream_tip_v1_23.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.packet_header, buffer(offset, 0))
    local index = tadawul_saudiexchange_xstream_tip_v1_23.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = tadawul_saudiexchange_xstream_tip_v1_23.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return tadawul_saudiexchange_xstream_tip_v1_23.packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Xmp Packet: Xmp transport frame: a fixed header, optional extension headers, and one delimited
-- body

tadawul_saudiexchange_xstream_tip_v1_23.xmp_packet = {}

-- Display: Xmp Packet
tadawul_saudiexchange_xstream_tip_v1_23.xmp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Xmp Packet
tadawul_saudiexchange_xstream_tip_v1_23.xmp_packet.fields = function(buffer, offset, packet, parent, size_of_xmp_packet)
  local index = offset

  -- Packet Header: Struct of 3 fields
  index, packet_header = tadawul_saudiexchange_xstream_tip_v1_23.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Extension Headers Length
  local extension_headers_length = buffer(index - 3, 1):uint()

  -- Runtime optional field: Extension Headers
  local extension_headers = nil

  local extension_headers_exists = extension_headers_length > 0

  if extension_headers_exists then

    -- Runtime Size Of: Extension Headers
    local size_of_extension_headers = extension_headers_length + 0

    -- Extension Headers: Struct of 1 fields
    index, extension_headers = tadawul_saudiexchange_xstream_tip_v1_23.extension_headers.dissect(buffer, index, packet, parent, size_of_extension_headers)
  end

  -- Dependency element: Body Length
  local body_length = buffer(offset + 2, 2):uint()

  -- Dependency element: Body Type
  local body_type = buffer(offset, 1):uint()

  -- Payload: Runtime Type with 1 branches
  index = tadawul_saudiexchange_xstream_tip_v1_23.payload.dissect(buffer, index, packet, parent, body_type, body_length)

  return index
end

-- Dissect: Xmp Packet
tadawul_saudiexchange_xstream_tip_v1_23.xmp_packet.dissect = function(buffer, offset, packet, parent, size_of_xmp_packet)
  local index = offset + size_of_xmp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.fields.xmp_packet, buffer(offset, 0))
    local decoded, failure = pcall(tadawul_saudiexchange_xstream_tip_v1_23.xmp_packet.fields, bounded, offset, packet, parent, size_of_xmp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.undecoded, "Xmp Packet does not decode within its "..size_of_xmp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Xmp Packet reads "..(failure - offset).." of its "..size_of_xmp_packet.." bytes")
    end
    tree.set_len(parent, size_of_xmp_packet)
    local display = tadawul_saudiexchange_xstream_tip_v1_23.xmp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(tadawul_saudiexchange_xstream_tip_v1_23.xmp_packet.fields, bounded, offset, packet, parent, size_of_xmp_packet)
    if not decoded then
      undecoded(failure, parent, omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.undecoded, "Xmp Packet does not decode within its "..size_of_xmp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_tadawul_saudiexchange_xstream_tip_v1_23.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Xmp Packet reads "..(failure - offset).." of its "..size_of_xmp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Xmp Packet
local xmp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < tadawul_saudiexchange_xstream_tip_v1_23.packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 2, 2):uint() + buffer(index + 1, 1):uint() + 4

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Packet: Xmp Packet

tadawul_saudiexchange_xstream_tip_v1_23.packet = {}

-- Verify required size of Tcp packet
tadawul_saudiexchange_xstream_tip_v1_23.packet.requiredsize = function(buffer)
  return buffer:len() >= tadawul_saudiexchange_xstream_tip_v1_23.packet_header.size
end

-- Dissect Packet
tadawul_saudiexchange_xstream_tip_v1_23.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Xmp Packet
  local end_of_payload = buffer:len()

  -- Xmp Packet: Struct of 3 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_xmp_packet = xmp_packet_bytes_remaining(buffer, index, end_of_payload)

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_xmp_packet):tvb()
      index = tadawul_saudiexchange_xstream_tip_v1_23.xmp_packet.dissect(frame, index, packet, parent, size_of_xmp_packet)
    else
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return end_of_payload
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_tadawul_saudiexchange_xstream_tip_v1_23.init()
end

-- Dissector for Tadawul SaudiExchange XStream Tip 1.23
function omi_tadawul_saudiexchange_xstream_tip_v1_23.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_tadawul_saudiexchange_xstream_tip_v1_23.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_tadawul_saudiexchange_xstream_tip_v1_23, buffer(), omi_tadawul_saudiexchange_xstream_tip_v1_23.description, "("..buffer:len().." Bytes)")
  return tadawul_saudiexchange_xstream_tip_v1_23.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Tadawul SaudiExchange XStream Tip 1.23 (Tcp)
local function omi_tadawul_saudiexchange_xstream_tip_v1_23_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not tadawul_saudiexchange_xstream_tip_v1_23.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_tadawul_saudiexchange_xstream_tip_v1_23
  omi_tadawul_saudiexchange_xstream_tip_v1_23.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Tadawul SaudiExchange XStream Tip 1.23
omi_tadawul_saudiexchange_xstream_tip_v1_23:register_heuristic("tcp", omi_tadawul_saudiexchange_xstream_tip_v1_23_tcp_heuristic)

-- Register Tadawul SaudiExchange XStream Tip 1.23 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_tadawul_saudiexchange_xstream_tip_v1_23)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Saudi Exchange
--   Version: 1.23
--   Date: Tuesday, January 9, 2024
--   Specification: Tadawul Specification - X-stream TIP Specification v1-23.pdf
--   Specification: XMP_Specfication.pdf
--   Specification: XMP_API_Specfication.pdf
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
