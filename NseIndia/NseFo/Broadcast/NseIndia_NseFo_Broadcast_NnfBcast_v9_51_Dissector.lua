-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- NseIndia NseFo Broadcast NnfBcast 9.51 Protocol
local omi_nseindia_nsefo_broadcast_nnfbcast_v9_51 = Proto("Omi.NseIndia.NseFo.Broadcast.NnfBcast.v9.51", "NseIndia NseFo Broadcast NnfBcast 9.51")

-- Protocol table
local nseindia_nsefo_broadcast_nnfbcast_v9_51 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseFo Broadcast NnfBcast 9.51 Fields
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.action_code = ProtoField.new("Action Code", "nseindia.nsefo.broadcast.nnfbcast.v9.51.actioncode", ftypes.STRING, nil, nil, nil, "Action code indicating the action taken")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.agm = ProtoField.new("Agm", "nseindia.nsefo.broadcast.nnfbcast.v9.51.agm", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Annual general meeting")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.alpha_char = ProtoField.new("Alpha Char", "nseindia.nsefo.broadcast.nnfbcast.v9.51.alphachar", ftypes.STRING, nil, nil, nil, "First two characters of Symbol when the message carries one")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.aon = ProtoField.new("Aon", "nseindia.nsefo.broadcast.nnfbcast.v9.51.aon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Eligible for all or none orders")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_instrument = ProtoField.new("Asset Instrument", "nseindia.nsefo.broadcast.nnfbcast.v9.51.assetinstrument", ftypes.STRING, nil, nil, nil, "Instrument of the underlying asset")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_name = ProtoField.new("Asset Name", "nseindia.nsefo.broadcast.nnfbcast.v9.51.assetname", ftypes.STRING, nil, nil, nil, "Name of the underlying asset")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_open_interest = ProtoField.new("Asset Open Interest", "nseindia.nsefo.broadcast.nnfbcast.v9.51.assetopeninterest", ftypes.STRING, nil, nil, nil, "ASSET_OPEN_INTEREST")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_token = ProtoField.new("Asset Token", "nseindia.nsefo.broadcast.nnfbcast.v9.51.assettoken", ftypes.INT32, nil, nil, nil, "Token of the underlying asset")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.auction_number = ProtoField.new("Auction Number", "nseindia.nsefo.broadcast.nnfbcast.v9.51.auctionnumber", ftypes.INT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.auction_price = ProtoField.new("Auction Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.auctionprice", ftypes.DOUBLE, nil, nil, nil, "Price of the auction")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.auction_quantity = ProtoField.new("Auction Quantity", "nseindia.nsefo.broadcast.nnfbcast.v9.51.auctionquantity", ftypes.INT32, nil, nil, nil, "Quantity of the auction")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.auction_status = ProtoField.new("Auction Status", "nseindia.nsefo.broadcast.nnfbcast.v9.51.auctionstatus", ftypes.INT16, nil, nil, nil, "Status of the auction")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.average_trade_price = ProtoField.new("Average Trade Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.averagetradeprice", ftypes.DOUBLE)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.base_price = ProtoField.new("Base Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.baseprice", ftypes.DOUBLE, nil, nil, nil, "Base price of the security")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bb_buy_sell_flag = ProtoField.new("Bb Buy Sell Flag", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bbbuysellflag", ftypes.INT16, nil, nil, nil, "Buy or sell side")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bb_total_buy_flag = ProtoField.new("Bb Total Buy Flag", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bbtotalbuyflag", ftypes.INT16, nil, nil, nil, "Buy side best price flag")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bb_total_sell_flag = ProtoField.new("Bb Total Sell Flag", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bbtotalsellflag", ftypes.INT16, nil, nil, nil, "Sell side best price flag")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bc_seq_no = ProtoField.new("Bc Seq No", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bcseqno", ftypes.INT32, nil, nil, nil, "Broadcast sequence number, used to detect a gap in the stream")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bcast_header = ProtoField.new("Bcast Header", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bcastheader", ftypes.STRING, nil, nil, nil, "BCAST_HEADER")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bcast_market_type = ProtoField.new("Bcast Market Type", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bcastmarkettype", ftypes.STRING, nil, nil, nil, "Market the broadcast belongs to, 2 for Futures and Options")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bcast_pack_data = ProtoField.new("Bcast Pack Data", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bcastpackdata", ftypes.STRING, nil, nil, nil, "BcastPackData sequential packing envelope")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bcast_reserved = ProtoField.new("Bcast Reserved", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bcastreserved", ftypes.BYTES, nil, nil, nil, "Ignored, the header begins at the ninth byte")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.board_lot_quantity = ProtoField.new("Board Lot Quantity", "nseindia.nsefo.broadcast.nnfbcast.v9.51.boardlotquantity", ftypes.INT32, nil, nil, nil, "Regular lot quantity")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bonus = ProtoField.new("Bonus", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bonus", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.book_closure_end_date_utc = ProtoField.new("Book Closure End Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bookclosureenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "End of book closure")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.book_closure_end_date = ProtoField.new("Book Closure End Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bookclosureenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "End of book closure")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.book_closure_start_date_utc = ProtoField.new("Book Closure Start Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bookclosurestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start of book closure")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.book_closure_start_date = ProtoField.new("Book Closure Start Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.bookclosurestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start of book closure")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.book_type = ProtoField.new("Book Type", "nseindia.nsefo.broadcast.nnfbcast.v9.51.booktype", ftypes.INT16, nil, nil, nil, "Book the orders belong to")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.books_merged = ProtoField.new("Books Merged", "nseindia.nsefo.broadcast.nnfbcast.v9.51.booksmerged", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Whether the books are merged")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.branch_number = ProtoField.new("Branch Number", "nseindia.nsefo.broadcast.nnfbcast.v9.51.branchnumber", ftypes.INT16, nil, nil, nil, "Branch number of the trader's branch")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broadcast_data = ProtoField.new("Broadcast Data", "nseindia.nsefo.broadcast.nnfbcast.v9.51.broadcastdata", ftypes.STRING, nil, nil, nil, "Broadcast data, inflated first when it arrives compressed")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broadcast_message = ProtoField.new("Broadcast Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.broadcastmessage", ftypes.STRING, nil, nil, nil, "Text of the broadcast message")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broadcast_message_length = ProtoField.new("Broadcast Message Length", "nseindia.nsefo.broadcast.nnfbcast.v9.51.broadcastmessagelength", ftypes.INT16, nil, nil, nil, "Length of the broadcast message text")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broker_code = ProtoField.new("Broker Code", "nseindia.nsefo.broadcast.nnfbcast.v9.51.brokercode", ftypes.STRING, nil, nil, nil, "Trading member whose limit was exceeded")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broker_number = ProtoField.new("Broker Number", "nseindia.nsefo.broadcast.nnfbcast.v9.51.brokernumber", ftypes.STRING, nil, nil, nil, "Trading member Id of the broker")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.buy = ProtoField.new("Buy", "nseindia.nsefo.broadcast.nnfbcast.v9.51.buy", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Buy side present")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.buy_price = ProtoField.new("Buy Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.buyprice", ftypes.DOUBLE, nil, nil, nil, "Best buy price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.buy_volume_long = ProtoField.new("Buy Volume Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.buyvolumelong", ftypes.INT64, nil, nil, nil, "Quantity at the best buy price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.buy_volume_short = ProtoField.new("Buy Volume Short", "nseindia.nsefo.broadcast.nnfbcast.v9.51.buyvolumeshort", ftypes.INT32, nil, nil, nil, "Quantity at the best buy price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ca_level = ProtoField.new("Ca Level", "nseindia.nsefo.broadcast.nnfbcast.v9.51.calevel", ftypes.INT16, nil, nil, nil, "Corporate action level")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.closing_index = ProtoField.new("Closing Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.closingindex", ftypes.INT32, nil, nil, nil, "Closing value")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.closing_price = ProtoField.new("Closing Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.closingprice", ftypes.DOUBLE)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.competitor_period = ProtoField.new("Competitor Period", "nseindia.nsefo.broadcast.nnfbcast.v9.51.competitorperiod", ftypes.INT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.compression_length = ProtoField.new("Compression Length", "nseindia.nsefo.broadcast.nnfbcast.v9.51.compressionlength", ftypes.INT16, nil, nil, nil, "Length after compression, zero when the data is uncompressed")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.control_work_station = ProtoField.new("Control Work Station", "nseindia.nsefo.broadcast.nnfbcast.v9.51.controlworkstation", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Destined for the control workstation")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.counter_broker_code = ProtoField.new("Counter Broker Code", "nseindia.nsefo.broadcast.nnfbcast.v9.51.counterbrokercode", ftypes.STRING, nil, nil, nil, "Counter party trading member")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.credit_rating = ProtoField.new("Credit Rating", "nseindia.nsefo.broadcast.nnfbcast.v9.51.creditrating", ftypes.STRING, nil, nil, nil, "Credit rating of the security")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.current_oi_long = ProtoField.new("Current Oi Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.currentoilong", ftypes.INT64, nil, nil, nil, "Current open interest")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.current_oi_short = ProtoField.new("Current Oi Short", "nseindia.nsefo.broadcast.nnfbcast.v9.51.currentoishort", ftypes.UINT32, nil, nil, nil, "Current open interest")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_hi_oi_long = ProtoField.new("Day Hi Oi Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.dayhioilong", ftypes.INT64, nil, nil, nil, "Highest open interest of the day")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_hi_oi_short = ProtoField.new("Day Hi Oi Short", "nseindia.nsefo.broadcast.nnfbcast.v9.51.dayhioishort", ftypes.UINT32, nil, nil, nil, "Highest open interest of the day")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_high_price_diff_range = ProtoField.new("Day High Price Diff Range", "nseindia.nsefo.broadcast.nnfbcast.v9.51.dayhighpricediffrange", ftypes.INT32, nil, nil, nil, "Day high price difference range")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_high_price_difference = ProtoField.new("Day High Price Difference", "nseindia.nsefo.broadcast.nnfbcast.v9.51.dayhighpricedifference", ftypes.DOUBLE, nil, nil, nil, "Highest price difference of the day")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_lo_oi_long = ProtoField.new("Day Lo Oi Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.daylooilong", ftypes.INT64, nil, nil, nil, "Lowest open interest of the day")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_lo_oi_short = ProtoField.new("Day Lo Oi Short", "nseindia.nsefo.broadcast.nnfbcast.v9.51.daylooishort", ftypes.UINT32, nil, nil, nil, "Lowest open interest of the day")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_low_price_diff_range = ProtoField.new("Day Low Price Diff Range", "nseindia.nsefo.broadcast.nnfbcast.v9.51.daylowpricediffrange", ftypes.INT32, nil, nil, nil, "Day low price difference range")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_low_price_difference = ProtoField.new("Day Low Price Difference", "nseindia.nsefo.broadcast.nnfbcast.v9.51.daylowpricedifference", ftypes.DOUBLE, nil, nil, nil, "Lowest price difference of the day")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.default_settlement_period_auction = ProtoField.new("Default Settlement Period Auction", "nseindia.nsefo.broadcast.nnfbcast.v9.51.defaultsettlementperiodauction", ftypes.INT16, nil, nil, nil, "Default settlement period for the auction market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.default_settlement_period_normal = ProtoField.new("Default Settlement Period Normal", "nseindia.nsefo.broadcast.nnfbcast.v9.51.defaultsettlementperiodnormal", ftypes.INT16, nil, nil, nil, "Default settlement period for the normal market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.default_settlement_period_spot = ProtoField.new("Default Settlement Period Spot", "nseindia.nsefo.broadcast.nnfbcast.v9.51.defaultsettlementperiodspot", ftypes.INT16, nil, nil, nil, "Default settlement period for the spot market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.delete_flag = ProtoField.new("Delete Flag", "nseindia.nsefo.broadcast.nnfbcast.v9.51.deleteflag", ftypes.STRING, nil, nil, nil, "Whether the record is deleted")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.disclosed_quantity_percent_allowed = ProtoField.new("Disclosed Quantity Percent Allowed", "nseindia.nsefo.broadcast.nnfbcast.v9.51.disclosedquantitypercentallowed", ftypes.INT16, nil, nil, nil, "Minimum disclosed quantity percentage allowed")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.dividend = ProtoField.new("Dividend", "nseindia.nsefo.broadcast.nnfbcast.v9.51.dividend", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.egm = ProtoField.new("Egm", "nseindia.nsefo.broadcast.nnfbcast.v9.51.egm", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Extraordinary general meeting")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.eligibility = ProtoField.new("Eligibility", "nseindia.nsefo.broadcast.nnfbcast.v9.51.eligibility", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Security is eligible in this market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.eligible_aon = ProtoField.new("Eligible Aon", "nseindia.nsefo.broadcast.nnfbcast.v9.51.eligibleaon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Eligible for all or none orders")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_interactive_only_mbp_data = ProtoField.new("Enhncd Interactive Only Mbp Data", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhncdinteractiveonlymbpdata", ftypes.STRING, nil, nil, nil, "ENHNCD_INTERACTIVE_ONLY_MBP_DATA")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_buys = ProtoField.new("Enhncd Mbp Buys", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhncdmbpbuys", ftypes.STRING, nil, nil, nil, "Enhncd_MbpBuys")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_information = ProtoField.new("Enhncd Mbp Information", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhncdmbpinformation", ftypes.STRING, nil, nil, nil, "ENHNCD_MBP_INFORMATION")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_sells = ProtoField.new("Enhncd Mbp Sells", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhncdmbpsells", ftypes.STRING, nil, nil, nil, "Enhncd_MbpSells")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_open_interest = ProtoField.new("Enhncd Open Interest", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhncdopeninterest", ftypes.STRING, nil, nil, nil, "ENHNCD_OPEN_INTEREST")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.error_code = ProtoField.new("Error Code", "nseindia.nsefo.broadcast.nnfbcast.v9.51.errorcode", ftypes.INT16, nil, nil, nil, "Zero on broadcast messages")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_allowed = ProtoField.new("Ex Allowed", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exallowed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Exercise allowed")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_market_status_auction = ProtoField.new("Ex Market Status Auction", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exmarketstatusauction", ftypes.INT16, nil, nil, nil, "Status of the auction market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_market_status_normal = ProtoField.new("Ex Market Status Normal", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exmarketstatusnormal", ftypes.INT16, nil, nil, nil, "Status of the normal market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_market_status_oddlot = ProtoField.new("Ex Market Status Oddlot", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exmarketstatusoddlot", ftypes.INT16, nil, nil, nil, "Status of the odd lot market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_market_status_spot = ProtoField.new("Ex Market Status Spot", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exmarketstatusspot", ftypes.INT16, nil, nil, nil, "Status of the spot market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_rejection_allowed = ProtoField.new("Ex Rejection Allowed", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exrejectionallowed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Exercise rejection allowed")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.exercise_end_date_utc = ProtoField.new("Exercise End Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exerciseenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "End of the exercise period")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.exercise_end_date = ProtoField.new("Exercise End Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exerciseenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "End of the exercise period")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.exercise_start_date_utc = ProtoField.new("Exercise Start Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exercisestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start of the exercise period")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.exercise_start_date = ProtoField.new("Exercise Start Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exercisestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start of the exercise period")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.exercise_style = ProtoField.new("Exercise Style", "nseindia.nsefo.broadcast.nnfbcast.v9.51.exercisestyle", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Exercise style of the option")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.expiry_date_utc = ProtoField.new("Expiry Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.expirydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the contract expires")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.expiry_date = ProtoField.new("Expiry Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.expirydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the contract expires")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.expulsion_date_utc = ProtoField.new("Expulsion Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.expulsiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the security was expelled")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.expulsion_date = ProtoField.new("Expulsion Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.expulsiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the security was expelled")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.extrinsic_value = ProtoField.new("Extrinsic Value", "nseindia.nsefo.broadcast.nnfbcast.v9.51.extrinsicvalue", ftypes.INT32)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.fill_price = ProtoField.new("Fill Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.fillprice", ftypes.DOUBLE, nil, nil, nil, "Price the trade occurred at")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.fill_volume = ProtoField.new("Fill Volume", "nseindia.nsefo.broadcast.nnfbcast.v9.51.fillvolume", ftypes.INT32, nil, nil, nil, "Quantity traded")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.filler = ProtoField.new("Filler", "nseindia.nsefo.broadcast.nnfbcast.v9.51.filler", ftypes.BYTES)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.filler_2 = ProtoField.new("Filler 2", "nseindia.nsefo.broadcast.nnfbcast.v9.51.filler2", ftypes.BYTES, nil, nil, nil, "Padding, documented as Byte but eight bytes wide")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.final = ProtoField.new("Final", "nseindia.nsefo.broadcast.nnfbcast.v9.51.final", ftypes.STRING, nil, nil, nil, "Whether this is the final message")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.freeze_quantity = ProtoField.new("Freeze Quantity", "nseindia.nsefo.broadcast.nnfbcast.v9.51.freezequantity", ftypes.INT32, nil, nil, nil, "Quantity above which an order freezes")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.high_exec_band = ProtoField.new("High Exec Band", "nseindia.nsefo.broadcast.nnfbcast.v9.51.highexecband", ftypes.DOUBLE, nil, nil, nil, "Upper execution band")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.high_index_value = ProtoField.new("High Index Value", "nseindia.nsefo.broadcast.nnfbcast.v9.51.highindexvalue", ftypes.INT32, nil, nil, nil, "Highest value of the day")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.high_price = ProtoField.new("High Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.highprice", ftypes.DOUBLE, nil, nil, nil, "Highest price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.high_price_range = ProtoField.new("High Price Range", "nseindia.nsefo.broadcast.nnfbcast.v9.51.highpricerange", ftypes.DOUBLE, nil, nil, nil, "Highest price allowed")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.imbalance_qty_at_iop = ProtoField.new("Imbalance Qty At Iop", "nseindia.nsefo.broadcast.nnfbcast.v9.51.imbalanceqtyatiop", ftypes.INT64, nil, nil, nil, "Imbalance quantity at the indicative open price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.index_name = ProtoField.new("Index Name", "nseindia.nsefo.broadcast.nnfbcast.v9.51.indexname", ftypes.STRING, nil, nil, nil, "Name of the index")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.index_value = ProtoField.new("Index Value", "nseindia.nsefo.broadcast.nnfbcast.v9.51.indexvalue", ftypes.INT32, nil, nil, nil, "Current value of the index")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.industry_indices = ProtoField.new("Industry Indices", "nseindia.nsefo.broadcast.nnfbcast.v9.51.industryindices", ftypes.STRING, nil, nil, nil, "INDUSTRY_INDICES")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.industry_name = ProtoField.new("Industry Name", "nseindia.nsefo.broadcast.nnfbcast.v9.51.industryname", ftypes.STRING, nil, nil, nil, "Name of the industry")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.initiator_price = ProtoField.new("Initiator Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.initiatorprice", ftypes.DOUBLE, nil, nil, nil, "Price offered by the initiator")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.initiator_quantity = ProtoField.new("Initiator Quantity", "nseindia.nsefo.broadcast.nnfbcast.v9.51.initiatorquantity", ftypes.INT32, nil, nil, nil, "Quantity offered by the initiator")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.initiator_type = ProtoField.new("Initiator Type", "nseindia.nsefo.broadcast.nnfbcast.v9.51.initiatortype", ftypes.INT16, nil, nil, nil, "Type of the auction initiator")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_description = ProtoField.new("Instrument Description", "nseindia.nsefo.broadcast.nnfbcast.v9.51.instrumentdescription", ftypes.STRING, nil, nil, nil, "Description of the instrument")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_id = ProtoField.new("Instrument Id", "nseindia.nsefo.broadcast.nnfbcast.v9.51.instrumentid", ftypes.INT16, nil, nil, nil, "Identifier of the instrument")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_name = ProtoField.new("Instrument Name", "nseindia.nsefo.broadcast.nnfbcast.v9.51.instrumentname", ftypes.STRING, nil, nil, nil, "Name of the instrument")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_update_time_utc = ProtoField.new("Instrument Update Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.instrumentupdatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the record was last updated")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_update_time = ProtoField.new("Instrument Update Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.instrumentupdatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the record was last updated")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.interactive_only_mbp_data = ProtoField.new("Interactive Only Mbp Data", "nseindia.nsefo.broadcast.nnfbcast.v9.51.interactiveonlymbpdata", ftypes.STRING, nil, nil, nil, "INTERACTIVE_ONLY_MBP_DATA")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.interest = ProtoField.new("Interest", "nseindia.nsefo.broadcast.nnfbcast.v9.51.interest", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.interest_payment_date_utc = ProtoField.new("Interest Payment Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.interestpaymentdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date interest is paid")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.interest_payment_date = ProtoField.new("Interest Payment Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.interestpaymentdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date interest is paid")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.intrinsic_value = ProtoField.new("Intrinsic Value", "nseindia.nsefo.broadcast.nnfbcast.v9.51.intrinsicvalue", ftypes.INT32)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.is_corporate_adjusted = ProtoField.new("Is Corporate Adjusted", "nseindia.nsefo.broadcast.nnfbcast.v9.51.iscorporateadjusted", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Record has been adjusted for a corporate action")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.is_this_asset = ProtoField.new("Is This Asset", "nseindia.nsefo.broadcast.nnfbcast.v9.51.isthisasset", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Record describes the asset itself")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issue_maturity_date_utc = ProtoField.new("Issue Maturity Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.issuematuritydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the issue matures")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issue_maturity_date = ProtoField.new("Issue Maturity Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.issuematuritydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the issue matures")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issue_rate = ProtoField.new("Issue Rate", "nseindia.nsefo.broadcast.nnfbcast.v9.51.issuerate", ftypes.INT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issue_start_date_utc = ProtoField.new("Issue Start Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.issuestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the issue starts")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issue_start_date = ProtoField.new("Issue Start Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.issuestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the issue starts")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issued_capital = ProtoField.new("Issued Capital", "nseindia.nsefo.broadcast.nnfbcast.v9.51.issuedcapital", ftypes.DOUBLE, nil, nil, nil, "Issued capital of the security")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.journalling_required = ProtoField.new("Journalling Required", "nseindia.nsefo.broadcast.nnfbcast.v9.51.journallingrequired", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Whether the message is to be journalled")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_active_time_utc = ProtoField.new("Last Active Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lastactivetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the spread was last active")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_active_time = ProtoField.new("Last Active Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lastactivetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the spread was last active")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_less = ProtoField.new("Last Trade Less", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lasttradeless", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Last trade was below the previous")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_more = ProtoField.new("Last Trade More", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lasttrademore", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Last trade was above the previous")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_price = ProtoField.new("Last Trade Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lasttradeprice", ftypes.DOUBLE, nil, nil, nil, "Price of the last trade")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_quantity = ProtoField.new("Last Trade Quantity", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lasttradequantity", ftypes.INT32, nil, nil, nil, "Quantity of the last trade")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_time_utc = ProtoField.new("Last Trade Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lasttradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of the last trade")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_time = ProtoField.new("Last Trade Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lasttradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of the last trade")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_traded_price = ProtoField.new("Last Traded Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lasttradedprice", ftypes.DOUBLE, nil, nil, nil, "Price of the last trade")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_traded_price_difference = ProtoField.new("Last Traded Price Difference", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lasttradedpricedifference", ftypes.DOUBLE)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_update_time_utc = ProtoField.new("Last Update Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lastupdatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the record was last updated")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_update_time = ProtoField.new("Last Update Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lastupdatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the record was last updated")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.limit_price_protection_range_data = ProtoField.new("Limit Price Protection Range Data", "nseindia.nsefo.broadcast.nnfbcast.v9.51.limitpriceprotectionrangedata", ftypes.STRING, nil, nil, nil, "LIMIT_PRICE_PROTECTION_RANGE_DATA")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.limit_price_protection_range_detail = ProtoField.new("Limit Price Protection Range Detail", "nseindia.nsefo.broadcast.nnfbcast.v9.51.limitpriceprotectionrangedetail", ftypes.STRING, nil, nil, nil, "LIMIT_PRICE_PROTECTION_RANGE_DETAIL")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.listing_date_utc = ProtoField.new("Listing Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.listingdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the security was listed")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.listing_date = ProtoField.new("Listing Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.listingdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the security was listed")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.local_update_date_time_utc = ProtoField.new("Local Update Date Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.localupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the record was last updated")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.local_update_date_time = ProtoField.new("Local Update Date Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.localupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the record was last updated")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.log_time_utc = ProtoField.new("Log Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.logtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated by the trading system")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.log_time = ProtoField.new("Log Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.logtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated by the trading system")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.low_exec_band = ProtoField.new("Low Exec Band", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lowexecband", ftypes.DOUBLE, nil, nil, nil, "Lower execution band")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.low_index_value = ProtoField.new("Low Index Value", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lowindexvalue", ftypes.INT32, nil, nil, nil, "Lowest value of the day")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.low_price = ProtoField.new("Low Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lowprice", ftypes.DOUBLE, nil, nil, nil, "Lowest price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.low_price_range = ProtoField.new("Low Price Range", "nseindia.nsefo.broadcast.nnfbcast.v9.51.lowpricerange", ftypes.DOUBLE, nil, nil, nil, "Lowest price allowed")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.margin_percentage = ProtoField.new("Margin Percentage", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marginpercentage", ftypes.INT32)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_capitalisation = ProtoField.new("Market Capitalisation", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marketcapitalisation", ftypes.DOUBLE)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_index = ProtoField.new("Market Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marketindex", ftypes.INT32, nil, nil, nil, "Current market index")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_auction = ProtoField.new("Market Status Auction", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marketstatusauction", ftypes.INT16, nil, nil, nil, "Status of the auction market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_body = ProtoField.new("Market Status Body", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marketstatusbody", ftypes.STRING)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_normal = ProtoField.new("Market Status Normal", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marketstatusnormal", ftypes.INT16, nil, nil, nil, "Status of the normal market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_oddlot = ProtoField.new("Market Status Oddlot", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marketstatusoddlot", ftypes.INT16, nil, nil, nil, "Status of the odd lot market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_spot = ProtoField.new("Market Status Spot", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marketstatusspot", ftypes.INT16, nil, nil, nil, "Status of the spot market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_type = ProtoField.new("Market Type", "nseindia.nsefo.broadcast.nnfbcast.v9.51.markettype", ftypes.INT16, nil, nil, nil, "Market the contract trades in")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.maximum_gtc_days = ProtoField.new("Maximum Gtc Days", "nseindia.nsefo.broadcast.nnfbcast.v9.51.maximumgtcdays", ftypes.INT16, nil, nil, nil, "Maximum number of days a Gtc order may live")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_buy = ProtoField.new("Mbp Buy", "nseindia.nsefo.broadcast.nnfbcast.v9.51.mbpbuy", ftypes.INT16, nil, nil, nil, "Number of buy levels carried")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_buys = ProtoField.new("Mbp Buys", "nseindia.nsefo.broadcast.nnfbcast.v9.51.mbpbuys", ftypes.STRING, nil, nil, nil, "MbpBuys")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_information = ProtoField.new("Mbp Information", "nseindia.nsefo.broadcast.nnfbcast.v9.51.mbpinformation", ftypes.STRING, nil, nil, nil, "MBP_INFORMATION")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_sell = ProtoField.new("Mbp Sell", "nseindia.nsefo.broadcast.nnfbcast.v9.51.mbpsell", ftypes.INT16, nil, nil, nil, "Number of sell levels carried")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_sells = ProtoField.new("Mbp Sells", "nseindia.nsefo.broadcast.nnfbcast.v9.51.mbpsells", ftypes.STRING, nil, nil, nil, "MbpSells")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.message_length = ProtoField.new("Message Length", "nseindia.nsefo.broadcast.nnfbcast.v9.51.messagelength", ftypes.INT16, nil, nil, nil, "Length of the entire message including the broadcast header")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mf = ProtoField.new("Mf", "nseindia.nsefo.broadcast.nnfbcast.v9.51.mf", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Minimum fill order")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.min_fill_qty = ProtoField.new("Min Fill Qty", "nseindia.nsefo.broadcast.nnfbcast.v9.51.minfillqty", ftypes.INT32, nil, nil, nil, "Minimum quantity that must be filled")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.minimum_fill = ProtoField.new("Minimum Fill", "nseindia.nsefo.broadcast.nnfbcast.v9.51.minimumfill", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Eligible for minimum fill orders")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.minimum_lot_quantity = ProtoField.new("Minimum Lot Quantity", "nseindia.nsefo.broadcast.nnfbcast.v9.51.minimumlotquantity", ftypes.INT32)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ms_indices = ProtoField.new("Ms Indices", "nseindia.nsefo.broadcast.nnfbcast.v9.51.msindices", ftypes.STRING, nil, nil, nil, "MS_INDICES")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.msg_count = ProtoField.new("Msg Count", "nseindia.nsefo.broadcast.nnfbcast.v9.51.msgcount", ftypes.INT32, nil, nil, nil, "Number of price protection records")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.name = ProtoField.new("Name", "nseindia.nsefo.broadcast.nnfbcast.v9.51.name", ftypes.STRING, nil, nil, nil, "Name of the security")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.net_change_indicator = ProtoField.new("Net Change Indicator", "nseindia.nsefo.broadcast.nnfbcast.v9.51.netchangeindicator", ftypes.STRING, nil, nil, nil, "Direction of the net price change")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.net_id = ProtoField.new("Net Id", "nseindia.nsefo.broadcast.nnfbcast.v9.51.netid", ftypes.STRING, nil, nil, nil, "Identifies the segment, 2 for Equity Derivative")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.net_price_change_from_closing_price = ProtoField.new("Net Price Change From Closing Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.netpricechangefromclosingprice", ftypes.DOUBLE, nil, nil, nil, "Net price change from the closing price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_delivery_end_date_utc = ProtoField.new("No Delivery End Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.nodeliveryenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "End of the no delivery period")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_delivery_end_date = ProtoField.new("No Delivery End Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.nodeliveryenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "End of the no delivery period")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_delivery_start_date_utc = ProtoField.new("No Delivery Start Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.nodeliverystartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start of the no delivery period")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_delivery_start_date = ProtoField.new("No Delivery Start Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.nodeliverystartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start of the no delivery period")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_of_downmoves = ProtoField.new("No Of Downmoves", "nseindia.nsefo.broadcast.nnfbcast.v9.51.noofdownmoves", ftypes.INT32, nil, nil, nil, "Number of downward moves")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_of_orders = ProtoField.new("No Of Orders", "nseindia.nsefo.broadcast.nnfbcast.v9.51.nooforders", ftypes.INT16, nil, nil, nil, "Number of orders at this price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_of_records = ProtoField.new("No Of Records", "nseindia.nsefo.broadcast.nnfbcast.v9.51.noofrecords", ftypes.INT16, nil, nil, nil, "Number of contract records")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_of_recs = ProtoField.new("No Of Recs", "nseindia.nsefo.broadcast.nnfbcast.v9.51.noofrecs", ftypes.INT16, nil, nil, nil, "Number of industry index records")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_of_upmoves = ProtoField.new("No Of Upmoves", "nseindia.nsefo.broadcast.nnfbcast.v9.51.noofupmoves", ftypes.INT32, nil, nil, nil, "Number of upward moves")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_orders = ProtoField.new("No Orders", "nseindia.nsefo.broadcast.nnfbcast.v9.51.noorders", ftypes.INT16, nil, nil, nil, "Number of orders at this level")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.number_of_orders = ProtoField.new("Number Of Orders", "nseindia.nsefo.broadcast.nnfbcast.v9.51.numberoforders", ftypes.INT16, nil, nil, nil, "Number of orders at this price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.number_of_packets = ProtoField.new("Number Of Packets", "nseindia.nsefo.broadcast.nnfbcast.v9.51.numberofpackets", ftypes.INT16, nil, nil, nil, "Number of packets sequentially packed in this datagram")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.number_of_records = ProtoField.new("Number Of Records", "nseindia.nsefo.broadcast.nnfbcast.v9.51.numberofrecords", ftypes.INT16, nil, nil, nil, "Number of token and eligibility records")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.old_token = ProtoField.new("Old Token", "nseindia.nsefo.broadcast.nnfbcast.v9.51.oldtoken", ftypes.INT32, nil, nil, nil, "Previous token number")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.op_high_price_diff_range = ProtoField.new("Op High Price Diff Range", "nseindia.nsefo.broadcast.nnfbcast.v9.51.ophighpricediffrange", ftypes.INT32, nil, nil, nil, "Operating high price difference range")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.op_low_price_diff_range = ProtoField.new("Op Low Price Diff Range", "nseindia.nsefo.broadcast.nnfbcast.v9.51.oplowpricediffrange", ftypes.INT32, nil, nil, nil, "Operating low price difference range")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.open_interest_long = ProtoField.new("Open Interest Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.openinterestlong", ftypes.INT64, nil, nil, nil, "Open interest")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.open_interest_short = ProtoField.new("Open Interest Short", "nseindia.nsefo.broadcast.nnfbcast.v9.51.openinterestshort", ftypes.UINT32, nil, nil, nil, "Open interest")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.open_price = ProtoField.new("Open Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.openprice", ftypes.DOUBLE, nil, nil, nil, "Opening price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.open_price_difference = ProtoField.new("Open Price Difference", "nseindia.nsefo.broadcast.nnfbcast.v9.51.openpricedifference", ftypes.DOUBLE, nil, nil, nil, "Opening price difference")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.opening_index = ProtoField.new("Opening Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.openingindex", ftypes.INT32, nil, nil, nil, "Opening value")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.opening_price = ProtoField.new("Opening Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.openingprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the security opened")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.option_type = ProtoField.new("Option Type", "nseindia.nsefo.broadcast.nnfbcast.v9.51.optiontype", ftypes.STRING, nil, nil, nil, "Whether the option is a call or a put")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_id = ProtoField.new("Participant Id", "nseindia.nsefo.broadcast.nnfbcast.v9.51.participantid", ftypes.STRING, nil, nil, nil, "Identifier of the participant")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_name = ProtoField.new("Participant Name", "nseindia.nsefo.broadcast.nnfbcast.v9.51.participantname", ftypes.STRING, nil, nil, nil, "Name of the participant")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_status = ProtoField.new("Participant Status", "nseindia.nsefo.broadcast.nnfbcast.v9.51.participantstatus", ftypes.STRING, nil, nil, nil, "Status of the participant")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_update_date_time_utc = ProtoField.new("Participant Update Date Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.participantupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the record was last updated")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_update_date_time = ProtoField.new("Participant Update Date Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.participantupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the record was last updated")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participate_in_market_index = ProtoField.new("Participate In Market Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.participateinmarketindex", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Participates in the market index")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.percent_change = ProtoField.new("Percent Change", "nseindia.nsefo.broadcast.nnfbcast.v9.51.percentchange", ftypes.INT32, nil, nil, nil, "Percentage change")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.permitted_to_trade = ProtoField.new("Permitted To Trade", "nseindia.nsefo.broadcast.nnfbcast.v9.51.permittedtotrade", ftypes.INT16, nil, nil, nil, "Whether the security may be traded")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.pl_allowed = ProtoField.new("Pl Allowed", "nseindia.nsefo.broadcast.nnfbcast.v9.51.plallowed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Position liquidation allowed")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.pl_market_status_auction = ProtoField.new("Pl Market Status Auction", "nseindia.nsefo.broadcast.nnfbcast.v9.51.plmarketstatusauction", ftypes.INT16, nil, nil, nil, "Status of the auction market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.pl_market_status_normal = ProtoField.new("Pl Market Status Normal", "nseindia.nsefo.broadcast.nnfbcast.v9.51.plmarketstatusnormal", ftypes.INT16, nil, nil, nil, "Status of the normal market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.pl_market_status_oddlot = ProtoField.new("Pl Market Status Oddlot", "nseindia.nsefo.broadcast.nnfbcast.v9.51.plmarketstatusoddlot", ftypes.INT16, nil, nil, nil, "Status of the odd lot market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.pl_market_status_spot = ProtoField.new("Pl Market Status Spot", "nseindia.nsefo.broadcast.nnfbcast.v9.51.plmarketstatusspot", ftypes.INT16, nil, nil, nil, "Status of the spot market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.price = ProtoField.new("Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.qty = ProtoField.new("Qty", "nseindia.nsefo.broadcast.nnfbcast.v9.51.qty", ftypes.INT32, nil, nil, nil, "Quantity of the order")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.quantity_long = ProtoField.new("Quantity Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.quantitylong", ftypes.INT64, nil, nil, nil, "Quantity at this price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.quantity_short = ProtoField.new("Quantity Short", "nseindia.nsefo.broadcast.nnfbcast.v9.51.quantityshort", ftypes.INT32, nil, nil, nil, "Quantity at this price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.re_admission_date_utc = ProtoField.new("Re Admission Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.readmissiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the security was re admitted")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.re_admission_date = ProtoField.new("Re Admission Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.readmissiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the security was re admitted")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.record_date_utc = ProtoField.new("Record Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.recorddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.record_date = ProtoField.new("Record Date", "nseindia.nsefo.broadcast.nnfbcast.v9.51.recorddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reference_price = ProtoField.new("Reference Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Settlement price of the first leg, the base of the price difference ranges")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.remark = ProtoField.new("Remark", "nseindia.nsefo.broadcast.nnfbcast.v9.51.remark", ftypes.STRING)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_0 = ProtoField.new("Reserved 0", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved0", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_1 = ProtoField.new("Reserved 1", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_10 = ProtoField.new("Reserved 10", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved10", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_112 = ProtoField.new("Reserved 112", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved112", ftypes.UINT16, nil, base.DEC, 0x0FFF, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_113 = ProtoField.new("Reserved 113", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved113", ftypes.UINT16, nil, base.DEC, 0x1FFF, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_114 = ProtoField.new("Reserved 114", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved114", ftypes.UINT16, nil, base.DEC, 0x3FFF, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_13 = ProtoField.new("Reserved 13", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved13", ftypes.UINT16, nil, base.DEC, 0x0007, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_14 = ProtoField.new("Reserved 14", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved14", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_17 = ProtoField.new("Reserved 17", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved17", ftypes.UINT8, nil, base.DEC, 0x7F, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_18 = ProtoField.new("Reserved 18", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved18", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_19 = ProtoField.new("Reserved 19", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved19", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_2 = ProtoField.new("Reserved 2", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_26 = ProtoField.new("Reserved 26", "nseindia.nsefo.broadcast.nnfbcast.v9.51.reserved26", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.rights = ProtoField.new("Rights", "nseindia.nsefo.broadcast.nnfbcast.v9.51.rights", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.risk_free_interest_rate = ProtoField.new("Risk Free Interest Rate", "nseindia.nsefo.broadcast.nnfbcast.v9.51.riskfreeinterestrate", ftypes.INT32)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sec_info = ProtoField.new("Sec Info", "nseindia.nsefo.broadcast.nnfbcast.v9.51.secinfo", ftypes.STRING, nil, nil, nil, "SEC_INFO")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sec_info_1 = ProtoField.new("Sec Info 1", "nseindia.nsefo.broadcast.nnfbcast.v9.51.secinfo1", ftypes.STRING, nil, nil, nil, "SecInfo1")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sec_info_2 = ProtoField.new("Sec Info 2", "nseindia.nsefo.broadcast.nnfbcast.v9.51.secinfo2", ftypes.STRING, nil, nil, nil, "SecInfo2")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "nseindia.nsefo.broadcast.nnfbcast.v9.51.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.security_eligibility_flags = ProtoField.new("Security Eligibility Flags", "nseindia.nsefo.broadcast.nnfbcast.v9.51.securityeligibilityflags", ftypes.STRING, nil, nil, nil, "Whether the security is eligible in this market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sell = ProtoField.new("Sell", "nseindia.nsefo.broadcast.nnfbcast.v9.51.sell", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Sell side present")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sell_price = ProtoField.new("Sell Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.sellprice", ftypes.DOUBLE, nil, nil, nil, "Best sell price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sell_volume_long = ProtoField.new("Sell Volume Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.sellvolumelong", ftypes.INT64, nil, nil, nil, "Quantity at the best sell price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sell_volume_short = ProtoField.new("Sell Volume Short", "nseindia.nsefo.broadcast.nnfbcast.v9.51.sellvolumeshort", ftypes.INT32, nil, nil, nil, "Quantity at the best sell price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.series = ProtoField.new("Series", "nseindia.nsefo.broadcast.nnfbcast.v9.51.series", ftypes.STRING, nil, nil, nil, "Series of the security")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.snap_quote_time = ProtoField.new("Snap Quote Time", "nseindia.nsefo.broadcast.nnfbcast.v9.51.snapquotetime", ftypes.INT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.solicitor_period = ProtoField.new("Solicitor Period", "nseindia.nsefo.broadcast.nnfbcast.v9.51.solicitorperiod", ftypes.INT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_bcast_destination = ProtoField.new("St Bcast Destination", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stbcastdestination", ftypes.STRING, nil, nil, nil, "Destinations the broadcast is intended for")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_eligibility_indicators = ProtoField.new("St Eligibility Indicators", "nseindia.nsefo.broadcast.nnfbcast.v9.51.steligibilityindicators", ftypes.STRING, nil, nil, nil, "Order attributes the security is eligible for")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_market_watch_bcast = ProtoField.new("St Enhncd Market Watch Bcast", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stenhncdmarketwatchbcast", ftypes.STRING, nil, nil, nil, "ST_ENHNCD_MARKET_WATCH_BCAST")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_mkt_wise_info = ProtoField.new("St Enhncd Mkt Wise Info", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stenhncdmktwiseinfo", ftypes.STRING, nil, nil, nil, "ST_ENHNCD_MKT_WISE_INFO")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_ticker_index_info = ProtoField.new("St Enhncd Ticker Index Info", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stenhncdtickerindexinfo", ftypes.STRING, nil, nil, nil, "ST_ENHNCD_TICKER_INDEX_INFO")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_ex_market_status = ProtoField.new("St Ex Market Status", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stexmarketstatus", ftypes.STRING, nil, nil, nil, "ST_EX_MARKET_STATUS")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_indicator = ProtoField.new("St Indicator", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stindicator", ftypes.STRING, nil, nil, nil, "Side and last trade direction indicators")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_interactive_mbo_data = ProtoField.new("St Interactive Mbo Data", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stinteractivembodata", ftypes.STRING, nil, nil, nil, "ST_INTERACTIVE_MBO_DATA")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_market_status = ProtoField.new("St Market Status", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stmarketstatus", ftypes.STRING, nil, nil, nil, "ST_MARKET_STATUS")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_market_watch_bcast = ProtoField.new("St Market Watch Bcast", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stmarketwatchbcast", ftypes.STRING, nil, nil, nil, "ST_MARKET_WATCH_BCAST")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mbo_info = ProtoField.new("St Mbo Info", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stmboinfo", ftypes.STRING, nil, nil, nil, "ST_MBO_INFO")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mbo_mbp_terms = ProtoField.new("St Mbo Mbp Terms", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stmbombpterms", ftypes.STRING, nil, nil, nil, "Terms attached to an order in the book")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mbp_info = ProtoField.new("St Mbp Info", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stmbpinfo", ftypes.STRING, nil, nil, nil, "ST_MBP_INFO")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mkt_wise_info = ProtoField.new("St Mkt Wise Info", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stmktwiseinfo", ftypes.STRING, nil, nil, nil, "ST_MKT_WISE_INFO")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_pl_market_status = ProtoField.new("St Pl Market Status", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stplmarketstatus", ftypes.STRING, nil, nil, nil, "ST_PL_MARKET_STATUS")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_purpose = ProtoField.new("St Purpose", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stpurpose", ftypes.STRING, nil, nil, nil, "Purpose flags of the security")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_sec_eligibility_per_mkt = ProtoField.new("St Sec Eligibility Per Mkt", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stseceligibilitypermkt", ftypes.STRING, nil, nil, nil, "ST_SEC_ELIGIBILITY_PER_MKT")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_sec_status_per_market = ProtoField.new("St Sec Status Per Market", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stsecstatuspermarket", ftypes.STRING, nil, nil, nil, "ST_SEC_STATUS_PER_MARKET")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_spd_eligibility = ProtoField.new("St Spd Eligibility", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stspdeligibility", ftypes.STRING, nil, nil, nil, "Whether the spread combination is allowed to trade")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_stock_eligible_indicators = ProtoField.new("St Stock Eligible Indicators", "nseindia.nsefo.broadcast.nnfbcast.v9.51.ststockeligibleindicators", ftypes.STRING, nil, nil, nil, "Order attributes the security is eligible for")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_ticker_index_info = ProtoField.new("St Ticker Index Info", "nseindia.nsefo.broadcast.nnfbcast.v9.51.sttickerindexinfo", ftypes.STRING, nil, nil, nil, "ST_TICKER_INDEX_INFO")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.status = ProtoField.new("Status", "nseindia.nsefo.broadcast.nnfbcast.v9.51.status", ftypes.INT16, nil, nil, nil, "Status of the security in this market")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.strike_price = ProtoField.new("Strike Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike price of an option")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.symbol = ProtoField.new("Symbol", "nseindia.nsefo.broadcast.nnfbcast.v9.51.symbol", ftypes.STRING, nil, nil, nil, "Symbol of the security")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.tandem = ProtoField.new("Tandem", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tandem", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Destined for Tandem")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.terms_aon = ProtoField.new("Terms Aon", "nseindia.nsefo.broadcast.nnfbcast.v9.51.termsaon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "All or none order")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.tick_size = ProtoField.new("Tick Size", "nseindia.nsefo.broadcast.nnfbcast.v9.51.ticksize", ftypes.INT32)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.time_stamp_2 = ProtoField.new("Time Stamp 2", "nseindia.nsefo.broadcast.nnfbcast.v9.51.timestamp2", ftypes.STRING, nil, nil, nil, "Time the message reached the gateway")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token = ProtoField.new("Token", "nseindia.nsefo.broadcast.nnfbcast.v9.51.token", ftypes.INT32, nil, nil, nil, "Token number of the security")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_1 = ProtoField.new("Token 1", "nseindia.nsefo.broadcast.nnfbcast.v9.51.token1", ftypes.INT32, nil, nil, nil, "Token number of the first leg")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_2 = ProtoField.new("Token 2", "nseindia.nsefo.broadcast.nnfbcast.v9.51.token2", ftypes.INT32, nil, nil, nil, "Token number of the second leg")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_and_eligibility = ProtoField.new("Token And Eligibility", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tokenandeligibility", ftypes.STRING, nil, nil, nil, "TOKEN_AND_ELIGIBILITY")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_and_ref_price = ProtoField.new("Token And Ref Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tokenandrefprice", ftypes.STRING, nil, nil, nil, "TOKEN_AND_REF_PRICE")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_no = ProtoField.new("Token No", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tokenno", ftypes.INT32, nil, nil, nil, "Token number of the asset")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_number = ProtoField.new("Token Number", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tokennumber", ftypes.INT32, nil, nil, nil, "Token number of the contract")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_buy_quantity_double = ProtoField.new("Total Buy Quantity Double", "nseindia.nsefo.broadcast.nnfbcast.v9.51.totalbuyquantitydouble", ftypes.DOUBLE, nil, nil, nil, "Total quantity on the buy side")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_buy_quantity_long = ProtoField.new("Total Buy Quantity Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.totalbuyquantitylong", ftypes.INT64, nil, nil, nil, "Total quantity on the buy side")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_order_volume = ProtoField.new("Total Order Volume", "nseindia.nsefo.broadcast.nnfbcast.v9.51.totalordervolume", ftypes.STRING, nil, nil, nil, "TotalOrderVolume")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_order_volume_buy = ProtoField.new("Total Order Volume Buy", "nseindia.nsefo.broadcast.nnfbcast.v9.51.totalordervolumebuy", ftypes.DOUBLE, nil, nil, nil, "Total quantity on the buy side")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_order_volume_sell = ProtoField.new("Total Order Volume Sell", "nseindia.nsefo.broadcast.nnfbcast.v9.51.totalordervolumesell", ftypes.DOUBLE, nil, nil, nil, "Total quantity on the sell side")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_sell_quantity_double = ProtoField.new("Total Sell Quantity Double", "nseindia.nsefo.broadcast.nnfbcast.v9.51.totalsellquantitydouble", ftypes.DOUBLE, nil, nil, nil, "Total quantity on the sell side")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_sell_quantity_long = ProtoField.new("Total Sell Quantity Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.totalsellquantitylong", ftypes.INT64, nil, nil, nil, "Total quantity on the sell side")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_traded_value = ProtoField.new("Total Traded Value", "nseindia.nsefo.broadcast.nnfbcast.v9.51.totaltradedvalue", ftypes.DOUBLE, nil, nil, nil, "Total value traded")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trade_number = ProtoField.new("Trade Number", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tradenumber", ftypes.INT32, nil, nil, nil, "Number of the trade")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trade_price = ProtoField.new("Trade Price", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Price of the trade")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trade_volume = ProtoField.new("Trade Volume", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tradevolume", ftypes.INT32, nil, nil, nil, "Quantity of the trade")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.traded_volume_long = ProtoField.new("Traded Volume Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tradedvolumelong", ftypes.INT64, nil, nil, nil, "Quantity traded")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.traded_volume_short = ProtoField.new("Traded Volume Short", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tradedvolumeshort", ftypes.UINT32, nil, nil, nil, "Quantity traded")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trader_id = ProtoField.new("Trader Id", "nseindia.nsefo.broadcast.nnfbcast.v9.51.traderid", ftypes.INT32, nil, nil, nil, "User Id that entered the order")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trader_work_station = ProtoField.new("Trader Work Station", "nseindia.nsefo.broadcast.nnfbcast.v9.51.traderworkstation", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Destined for the trader workstation")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trading_status = ProtoField.new("Trading Status", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tradingstatus", ftypes.INT16, nil, nil, nil, "Trading status of the contract")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.transaction_code = ProtoField.new("Transaction Code", "nseindia.nsefo.broadcast.nnfbcast.v9.51.transactioncode", ftypes.INT16, nil, nil, nil, "Type of broadcast message")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.turnover_limit_exceeded_body = ProtoField.new("Turnover Limit Exceeded Body", "nseindia.nsefo.broadcast.nnfbcast.v9.51.turnoverlimitexceededbody", ftypes.STRING)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.update_portfolio = ProtoField.new("Update Portfolio", "nseindia.nsefo.broadcast.nnfbcast.v9.51.updateportfolio", ftypes.STRING, nil, nil, nil, "Whether the portfolio is to be updated")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.vol_trd_today_excd_indc = ProtoField.new("Vol Trd Today Excd Indc", "nseindia.nsefo.broadcast.nnfbcast.v9.51.voltrdtodayexcdindc", ftypes.STRING, nil, nil, nil, "Whether the traded volume exceeded the field width")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.volume_freeze_percent = ProtoField.new("Volume Freeze Percent", "nseindia.nsefo.broadcast.nnfbcast.v9.51.volumefreezepercent", ftypes.INT16, nil, nil, nil, "Volume freeze percentage")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.volume_long = ProtoField.new("Volume Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.volumelong", ftypes.INT64, nil, nil, nil, "Quantity at this level")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.volume_short = ProtoField.new("Volume Short", "nseindia.nsefo.broadcast.nnfbcast.v9.51.volumeshort", ftypes.INT32, nil, nil, nil, "Quantity at this level")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.volume_traded_today_long = ProtoField.new("Volume Traded Today Long", "nseindia.nsefo.broadcast.nnfbcast.v9.51.volumetradedtodaylong", ftypes.INT64, nil, nil, nil, "Quantity traded today")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.volume_traded_today_short = ProtoField.new("Volume Traded Today Short", "nseindia.nsefo.broadcast.nnfbcast.v9.51.volumetradedtodayshort", ftypes.UINT32, nil, nil, nil, "Quantity traded today")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.warning_percent = ProtoField.new("Warning Percent", "nseindia.nsefo.broadcast.nnfbcast.v9.51.warningpercent", ftypes.INT16, nil, nil, nil, "Warning percentage")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.warning_quantity = ProtoField.new("Warning Quantity", "nseindia.nsefo.broadcast.nnfbcast.v9.51.warningquantity", ftypes.INT32, nil, nil, nil, "Quantity above which a warning is raised")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.warning_type = ProtoField.new("Warning Type", "nseindia.nsefo.broadcast.nnfbcast.v9.51.warningtype", ftypes.INT16, nil, nil, nil, "Type of warning raised")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.yearly_high = ProtoField.new("Yearly High", "nseindia.nsefo.broadcast.nnfbcast.v9.51.yearlyhigh", ftypes.INT32, nil, nil, nil, "Highest value of the year")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.yearly_low = ProtoField.new("Yearly Low", "nseindia.nsefo.broadcast.nnfbcast.v9.51.yearlylow", ftypes.INT32, nil, nil, nil, "Lowest value of the year")

-- NseIndia NseFo Broadcast NnfBcast 9.51 Framing
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.packed_packet = ProtoField.new("Packed Packet", "nseindia.nsefo.broadcast.nnfbcast.v9.51.packedpacket", ftypes.STRING, nil, nil, nil, "One sequentially packed broadcast packet")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.packet = ProtoField.new("Packet", "nseindia.nsefo.broadcast.nnfbcast.v9.51.packet", ftypes.STRING, nil, nil, nil, "NnfBcast Udp datagram")

-- NseIndia NseFo Broadcast 9.51 Application Messages
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_open_interest_message = ProtoField.new("Asset Open Interest Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.assetopeninterestmessage", ftypes.STRING, nil, nil, nil, "Broadcasts the open interest of each asset")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broadcast_journal_vct_message = ProtoField.new("Broadcast Journal Vct Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.broadcastjournalvctmessage", ftypes.STRING, nil, nil, nil, "Carries a general message broadcast to the trading terminals; BCAST_MKT_ORD_RSTRCTN_MSG (6532) is sent in this structure when the preopen market order entry restriction period begins")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.cas_reference_price_message = ProtoField.new("Cas Reference Price Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.casreferencepricemessage", ftypes.STRING, nil, nil, nil, "Broadcasts the call auction reference price for a set of contracts")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhanced_asset_open_interest_message = ProtoField.new("Enhanced Asset Open Interest Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhancedassetopeninterestmessage", ftypes.STRING, nil, nil, nil, "Broadcasts the open interest of each asset with a wider field")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhanced_market_watch_round_robin_message = ProtoField.new("Enhanced Market Watch Round Robin Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhancedmarketwatchroundrobinmessage", ftypes.STRING, nil, nil, nil, "Broadcasts the market watch for five contracts in rotation")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhanced_only_market_by_price_message = ProtoField.new("Enhanced Only Market By Price Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhancedonlymarketbypricemessage", ftypes.STRING, nil, nil, nil, "Broadcasts the price aggregated order book for two contracts with wider quantity fields")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhanced_spread_market_by_price_delta_message = ProtoField.new("Enhanced Spread Market By Price Delta Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhancedspreadmarketbypricedeltamessage", ftypes.STRING, nil, nil, nil, "Broadcasts the spread book with wider volume fields")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhanced_ticker_and_market_index_message = ProtoField.new("Enhanced Ticker And Market Index Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhancedtickerandmarketindexmessage", ftypes.STRING, nil, nil, nil, "Broadcasts the ticker with wider open interest fields")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.indices_message = ProtoField.new("Indices Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.indicesmessage", ftypes.STRING, nil, nil, nil, "Broadcasts the value of each market index")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.industry_index_update_message = ProtoField.new("Industry Index Update Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.industryindexupdatemessage", ftypes.STRING, nil, nil, nil, "Broadcasts the value of each industry index")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_master_change_message = ProtoField.new("Instrument Master Change Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.instrumentmasterchangemessage", ftypes.STRING, nil, nil, nil, "Broadcasts a change to the instrument master")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.limit_price_protection_range_message = ProtoField.new("Limit Price Protection Range Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.limitpriceprotectionrangemessage", ftypes.STRING, nil, nil, nil, "Broadcasts the execution price bands for a set of contracts")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_by_order_and_market_by_price_message = ProtoField.new("Market By Order And Market By Price Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marketbyorderandmarketbypricemessage", ftypes.STRING, nil, nil, nil, "Broadcasts the order book of a contract, order by order and aggregated by price")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_message = ProtoField.new("Market Status Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marketstatusmessage", ftypes.STRING, nil, nil, nil, "Broadcast when a market opens, closes, enters post close, pre opens or ends pre open. Transaction Code names which")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_watch_round_robin_message = ProtoField.new("Market Watch Round Robin Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.marketwatchroundrobinmessage", ftypes.STRING, nil, nil, nil, "Broadcasts the market watch for four contracts in rotation")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.only_market_by_price_message = ProtoField.new("Only Market By Price Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.onlymarketbypricemessage", ftypes.STRING, nil, nil, nil, "Broadcasts the price aggregated order book for two contracts")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_master_change_message = ProtoField.new("Participant Master Change Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.participantmasterchangemessage", ftypes.STRING, nil, nil, nil, "Broadcasts a change to the participant master")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.security_master_change_message = ProtoField.new("Security Master Change Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.securitymasterchangemessage", ftypes.STRING, nil, nil, nil, "Broadcasts a change to the security master, and periodically the securities changed during the day")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.security_open_price_message = ProtoField.new("Security Open Price Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.securityopenpricemessage", ftypes.STRING, nil, nil, nil, "Carries the open price of a security once it opens")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.security_status_change_message = ProtoField.new("Security Status Change Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.securitystatuschangemessage", ftypes.STRING, nil, nil, nil, "Broadcasts the status of securities across markets, and in pre open")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.spread_combination_master_change_message = ProtoField.new("Spread Combination Master Change Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.spreadcombinationmasterchangemessage", ftypes.STRING, nil, nil, nil, "Broadcasts a change to the spread combination master, and periodically the combinations changed during the day")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.spread_market_by_price_delta_message = ProtoField.new("Spread Market By Price Delta Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.spreadmarketbypricedeltamessage", ftypes.STRING, nil, nil, nil, "Broadcasts the price aggregated book of a spread combination")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.system_information_broadcast_message = ProtoField.new("System Information Broadcast Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.systeminformationbroadcastmessage", ftypes.STRING, nil, nil, nil, "Broadcast when a global operating parameter or the status of a market changes")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ticker_and_market_index_message = ProtoField.new("Ticker And Market Index Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tickerandmarketindexmessage", ftypes.STRING, nil, nil, nil, "Broadcasts the last trade of each contract as a ticker")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.turnover_exceeded_message = ProtoField.new("Turnover Exceeded Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.turnoverexceededmessage", ftypes.STRING, nil, nil, nil, "Broadcast when a broker's turnover limit is exceeded or the broker is reactivated")

-- NseIndia NseFo Broadcast 9.51 Session Messages
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.circuit_check_message = ProtoField.new("Circuit Check Message", "nseindia.nsefo.broadcast.nnfbcast.v9.51.circuitcheckmessage", ftypes.BYTES, nil, nil, nil, "Pulse sent when there has been no data on the broadcast circuit for a stipulated period")

-- NseIndia NseFo Broadcast NnfBcast 9.51 Generated Fields
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_open_interest_index = ProtoField.new("Asset Open Interest Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.assetopeninterestindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_interactive_only_mbp_data_index = ProtoField.new("Enhncd Interactive Only Mbp Data Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhncdinteractiveonlymbpdataindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_buys_index = ProtoField.new("Enhncd Mbp Buys Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhncdmbpbuysindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_information_index = ProtoField.new("Enhncd Mbp Information Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhncdmbpinformationindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_sells_index = ProtoField.new("Enhncd Mbp Sells Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhncdmbpsellsindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_open_interest_index = ProtoField.new("Enhncd Open Interest Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.enhncdopeninterestindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.industry_indices_index = ProtoField.new("Industry Indices Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.industryindicesindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.interactive_only_mbp_data_index = ProtoField.new("Interactive Only Mbp Data Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.interactiveonlymbpdataindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.limit_price_protection_range_detail_index = ProtoField.new("Limit Price Protection Range Detail Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.limitpriceprotectionrangedetailindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_buys_index = ProtoField.new("Mbp Buys Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.mbpbuysindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_information_index = ProtoField.new("Mbp Information Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.mbpinformationindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_sells_index = ProtoField.new("Mbp Sells Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.mbpsellsindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ms_indices_index = ProtoField.new("Ms Indices Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.msindicesindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.packed_packet_index = ProtoField.new("Packed Packet Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.packedpacketindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_market_watch_bcast_index = ProtoField.new("St Enhncd Market Watch Bcast Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stenhncdmarketwatchbcastindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_mkt_wise_info_index = ProtoField.new("St Enhncd Mkt Wise Info Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stenhncdmktwiseinfoindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_ticker_index_info_index = ProtoField.new("St Enhncd Ticker Index Info Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stenhncdtickerindexinfoindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_market_watch_bcast_index = ProtoField.new("St Market Watch Bcast Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stmarketwatchbcastindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mbo_info_index = ProtoField.new("St Mbo Info Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stmboinfoindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mbp_info_index = ProtoField.new("St Mbp Info Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stmbpinfoindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mkt_wise_info_index = ProtoField.new("St Mkt Wise Info Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stmktwiseinfoindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_sec_eligibility_per_mkt_index = ProtoField.new("St Sec Eligibility Per Mkt Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stseceligibilitypermktindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_sec_status_per_market_index = ProtoField.new("St Sec Status Per Market Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.stsecstatuspermarketindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_ticker_index_info_index = ProtoField.new("St Ticker Index Info Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.sttickerindexinfoindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_and_eligibility_index = ProtoField.new("Token And Eligibility Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tokenandeligibilityindex", ftypes.UINT16)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_and_ref_price_index = ProtoField.new("Token And Ref Price Index", "nseindia.nsefo.broadcast.nnfbcast.v9.51.tokenandrefpriceindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- NseIndia NseFo Broadcast NnfBcast 9.51 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- NseIndia NseFo Broadcast NnfBcast 9.51 Element Dissection Options
show.structs = true
show.application_messages = true
show.padding = false
show.indexes = true

-- Register NseIndia NseFo Broadcast NnfBcast 9.51 Show Options
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_application_messages then
    show.application_messages = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_application_messages
  end
  if show.padding ~= omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_padding then
    show.padding = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_padding
  end
  if show.structs ~= omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_structs then
    show.structs = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_structs
  end
  if show.indexes ~= omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_indexes then
    show.indexes = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.show_indexes
  end
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format ~= omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.timestamp_format then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset = 0

  if hours then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset = -nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset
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

-- trim trailing spaces
trim_right_spaces = function(str)
  local finish = str:len()

  while finish > 0 and str:byte(finish) == 0x20 do
    finish = finish - 1
  end

  return str:sub(1, finish)
end


-- LZO1Z decompression
local function lzo1z_decompress(input, decompressed_size)
  local output = ByteArray.new()
  output:set_size(decompressed_size)

  local input_position = 0
  local output_position = 0

  -- Lzo1z can reuse the offset of the previous match instead of respelling it
  local last_offset = 0

  local m2_max_offset = 0x0700

  local function next_byte()
    local value = input:get_index(input_position)
    input_position = input_position + 1
    return value
  end

  -- Lengths above the token's field are spelled as a run of zero bytes worth
  -- 255 each, closed by a non zero byte
  local function extended_length(base)
    local length = 0
    while input:get_index(input_position) == 0 do
      length = length + 255
      input_position = input_position + 1
    end
    return length + base + next_byte()
  end

  local function copy_literals(count)
    for _ = 1, count do
      output:set_index(output_position, input:get_index(input_position))
      output_position = output_position + 1
      input_position = input_position + 1
    end
  end

  -- Copied one byte at a time because a match is allowed to overlap the bytes
  -- it is still producing
  local function copy_match(offset, count)
    local from = output_position - offset
    for _ = 1, count do
      output:set_index(output_position, output:get_index(from))
      output_position = output_position + 1
      from = from + 1
    end
  end

  local token
  local state

  -- A first byte above 17 carries a leading literal run in its own encoding
  if input:get_index(0) > 17 then
    token = next_byte() - 17
    if token < 4 then
      state = "match_next"
    else
      copy_literals(token)
      state = "first_literal_run"
    end
  else
    state = "literal_run"
  end

  while true do

    if state == "literal_run" then
      token = next_byte()
      if token >= 16 then
        state = "match"
      else
        if token == 0 then
          token = extended_length(15)
        end
        copy_literals(token + 3)
        state = "first_literal_run"
      end
    end

    -- A short match may follow a literal run directly, with the wider base offset
    if state == "first_literal_run" then
      token = next_byte()
      if token >= 16 then
        state = "match"
      else
        local offset = (1 + m2_max_offset) + bit.lshift(token, 6) + bit.rshift(next_byte(), 2)
        copy_match(offset, 3)
        last_offset = offset
        state = "match_done"
      end
    end

    while true do

      if state == "match" then

        if token >= 64 then
          -- M2: length in the top three bits, offset in the low five
          local offset = bit.band(token, 0x1f)
          if offset >= 0x1c then
            offset = last_offset
          else
            offset = 1 + bit.lshift(offset, 6) + bit.rshift(next_byte(), 2)
            last_offset = offset
          end
          copy_match(offset, bit.rshift(token, 5) - 1 + 2)
          state = "match_done"

        elseif token >= 32 then
          -- M3: length in the low five bits, offset in the next two bytes
          local length = bit.band(token, 31)
          if length == 0 then
            length = extended_length(31)
          end
          local offset = 1 + bit.lshift(input:get_index(input_position), 6)
                           + bit.rshift(input:get_index(input_position + 1), 2)
          input_position = input_position + 2
          last_offset = offset
          copy_match(offset, length + 2)
          state = "match_done"

        elseif token >= 16 then
          -- M4: the widest offset, and the form that spells end of stream
          local high = bit.lshift(bit.band(token, 8), 11)
          local length = bit.band(token, 7)
          if length == 0 then
            length = extended_length(7)
          end
          local offset = high + bit.lshift(input:get_index(input_position), 6)
                              + bit.rshift(input:get_index(input_position + 1), 2)
          input_position = input_position + 2
          if offset == 0 then
            output:set_size(output_position)
            return output
          end
          offset = offset + 0x4000
          last_offset = offset
          copy_match(offset, length + 2)
          state = "match_done"

        else
          -- M1: a two byte match
          local offset = 1 + bit.lshift(token, 6) + bit.rshift(next_byte(), 2)
          copy_match(offset, 2)
          last_offset = offset
          state = "match_done"
        end
      end

      -- The low two bits of the last byte consumed carry any literals that
      -- follow the match without a token of their own
      if state ~= "match_next" then
        token = bit.band(input:get_index(input_position - 1), 3)
        if token == 0 then
          state = "literal_run"
          break
        end
      end

      copy_literals(token)
      token = next_byte()
      state = "match"
    end
  end
end
-----------------------------------------------------------------------
-- NseIndia NseFo Broadcast NnfBcast 9.51 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Action Code: Action code indicating the action taken

nseindia_nsefo_broadcast_nnfbcast_v9_51.action_code = {}

-- Size: Action Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.action_code.size = 3

-- Display: Action Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.action_code.labels = {
  ["SYS"] = "Action Code: System (SYS)",
  ["LIS"] = "Action Code: Listing (LIS)",
  ["MWL"] = "Action Code: Market Wide Oi Limit Message (MWL)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.action_code.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.action_code.labels[value] or "Action Code: Unknown("..value..")"
end

-- Dissect: Action Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.action_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.action_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.action_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.action_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alpha Char: First two characters of Symbol when the message carries one

nseindia_nsefo_broadcast_nnfbcast_v9_51.alpha_char = {}

-- Size: Alpha Char
nseindia_nsefo_broadcast_nnfbcast_v9_51.alpha_char.size = 2

-- Display: Alpha Char
nseindia_nsefo_broadcast_nnfbcast_v9_51.alpha_char.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Alpha Char: No Value"
  end

  return "Alpha Char: "..value
end

-- Dissect: Alpha Char
nseindia_nsefo_broadcast_nnfbcast_v9_51.alpha_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.alpha_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.alpha_char.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Alpha Char: No Value"
  end

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.alpha_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Asset Instrument: Instrument of the underlying asset

nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_instrument = {}

-- Size: Asset Instrument
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_instrument.size = 6

-- Display: Asset Instrument
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_instrument.display = function(value)
  return "Asset Instrument: "..value
end

-- Dissect: Asset Instrument
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_instrument.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_instrument.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_instrument.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_instrument, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Asset Name: Name of the underlying asset

nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_name = {}

-- Size: Asset Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_name.size = 10

-- Display: Asset Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_name.display = function(value)
  return "Asset Name: "..value
end

-- Dissect: Asset Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Asset Token: Token of the underlying asset

nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_token = {}

-- Size: Asset Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_token.size = 4

-- Parse: Asset Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_token.parse = TvbRange.int

-- Display: Asset Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_token.display = function(value)
  return "Asset Token: "..value
end

-- Dissect: Asset Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_token.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_token.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Number

nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number = {}

-- Size: Auction Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.size = 2

-- Parse: Auction Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.parse = TvbRange.int

-- Display: Auction Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.display = function(value)
  return "Auction Number: "..value
end

-- Dissect: Auction Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.auction_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Price: Price of the auction

nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price = {}

-- Size: Auction Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.size = 4

-- Parse: Auction Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.parse = TvbRange.int

-- Display: Auction Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.display = function(value)
  return "Auction Price: "..value
end

-- Translate: Auction Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.translate = function(raw)
  return raw/100
end

-- Dissect: Auction Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.auction_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Quantity: Quantity of the auction

nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity = {}

-- Size: Auction Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.size = 4

-- Parse: Auction Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.parse = TvbRange.int

-- Display: Auction Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.display = function(value)
  return "Auction Quantity: "..value
end

-- Dissect: Auction Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.auction_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Status: Status of the auction

nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status = {}

-- Size: Auction Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.size = 2

-- Parse: Auction Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.parse = TvbRange.int

-- Display: Auction Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.labels = {
  [0] = "Auction Status: Pre Open (0)",
  [1] = "Auction Status: Open (1)",
  [2] = "Auction Status: Closed (2)",
  [3] = "Auction Status: Pre Open Ended (3)",
  [4] = "Auction Status: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.labels[value] or "Auction Status: Unknown("..value..")"
end

-- Dissect: Auction Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.auction_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Trade Price

nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price = {}

-- Size: Average Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.size = 4

-- Parse: Average Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.parse = TvbRange.int

-- Display: Average Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.display = function(value)
  return "Average Trade Price: "..value
end

-- Translate: Average Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Average Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.average_trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Base Price: Base price of the security

nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price = {}

-- Size: Base Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.size = 4

-- Parse: Base Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.parse = TvbRange.int

-- Display: Base Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.display = function(value)
  return "Base Price: "..value
end

-- Translate: Base Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.translate = function(raw)
  return raw/100
end

-- Dissect: Base Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.base_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bb Buy Sell Flag: Buy or sell side

nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag = {}

-- Size: Bb Buy Sell Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.size = 2

-- Parse: Bb Buy Sell Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.parse = TvbRange.int

-- Display: Bb Buy Sell Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.display = function(value)
  return "Bb Buy Sell Flag: "..value
end

-- Dissect: Bb Buy Sell Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bb_buy_sell_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bb Total Buy Flag: Buy side best price flag

nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag = {}

-- Size: Bb Total Buy Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.size = 2

-- Parse: Bb Total Buy Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.parse = TvbRange.int

-- Display: Bb Total Buy Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.display = function(value)
  return "Bb Total Buy Flag: "..value
end

-- Dissect: Bb Total Buy Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bb_total_buy_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bb Total Sell Flag: Sell side best price flag

nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag = {}

-- Size: Bb Total Sell Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.size = 2

-- Parse: Bb Total Sell Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.parse = TvbRange.int

-- Display: Bb Total Sell Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.display = function(value)
  return "Bb Total Sell Flag: "..value
end

-- Dissect: Bb Total Sell Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bb_total_sell_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bc Seq No: Broadcast sequence number, used to detect a gap in the stream

nseindia_nsefo_broadcast_nnfbcast_v9_51.bc_seq_no = {}

-- Size: Bc Seq No
nseindia_nsefo_broadcast_nnfbcast_v9_51.bc_seq_no.size = 4

-- Parse: Bc Seq No
nseindia_nsefo_broadcast_nnfbcast_v9_51.bc_seq_no.parse = TvbRange.int

-- Display: Bc Seq No
nseindia_nsefo_broadcast_nnfbcast_v9_51.bc_seq_no.display = function(value)
  return "Bc Seq No: "..value
end

-- Dissect: Bc Seq No
nseindia_nsefo_broadcast_nnfbcast_v9_51.bc_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.bc_seq_no.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.bc_seq_no.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.bc_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bc_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bcast Market Type: Market the broadcast belongs to, 2 for Futures and Options

nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_market_type = {}

-- Size: Bcast Market Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_market_type.size = 1

-- Parse: Bcast Market Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_market_type.parse = TvbRange.string

-- Display: Bcast Market Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_market_type.display = function(value)
  return "Bcast Market Type: "..value
end

-- Dissect: Bcast Market Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_market_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_market_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_market_type.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_market_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bcast_market_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bcast Reserved: Ignored, the header begins at the ninth byte

nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved = {}

-- Size: Bcast Reserved
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved.size = 7

-- Parse: Bcast Reserved
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved.parse = TvbRange.bytes

-- Display: Bcast Reserved
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved.display = function(value)
  return "Bcast Reserved: "..value
end

-- Dissect: Bcast Reserved
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bcast_reserved, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Board Lot Quantity: Regular lot quantity

nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity = {}

-- Size: Board Lot Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.size = 4

-- Parse: Board Lot Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.parse = TvbRange.int

-- Display: Board Lot Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.display = function(value)
  return "Board Lot Quantity: "..value
end

-- Dissect: Board Lot Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.board_lot_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Closure End Date: End of book closure

nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_end_date = {}

-- Size: Book Closure End Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_end_date.size = 4

-- Parse: Book Closure End Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_end_date.parse = TvbRange.int

-- Dissect: Book Closure End Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_end_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.book_closure_end_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.book_closure_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Closure Start Date: Start of book closure

nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_start_date = {}

-- Size: Book Closure Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_start_date.size = 4

-- Parse: Book Closure Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_start_date.parse = TvbRange.int

-- Dissect: Book Closure Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.book_closure_start_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.book_closure_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Type: Book the orders belong to

nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type = {}

-- Size: Book Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.size = 2

-- Parse: Book Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.parse = TvbRange.int

-- Display: Book Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.labels = {
  [1] = "Book Type: Regular Lot Order (1)",
  [2] = "Book Type: Special Terms Order (2)",
  [3] = "Book Type: Stop Loss Mit Order (3)",
  [4] = "Book Type: Negotiated Order (4)",
  [5] = "Book Type: Odd Lot Order (5)",
  [6] = "Book Type: Spot Order (6)",
  [7] = "Book Type: Auction Order (7)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.labels[value] or "Book Type: Unknown("..value..")"
end

-- Dissect: Book Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Branch Number: Branch number of the trader's branch

nseindia_nsefo_broadcast_nnfbcast_v9_51.branch_number = {}

-- Size: Branch Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.branch_number.size = 2

-- Parse: Branch Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.branch_number.parse = TvbRange.int

-- Display: Branch Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.branch_number.display = function(value)
  return "Branch Number: "..value
end

-- Dissect: Branch Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.branch_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.branch_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.branch_number.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.branch_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.branch_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broadcast Message: Text of the broadcast message

nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message = {}

-- Size: Broadcast Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message.size = 239

-- Display: Broadcast Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message.display = function(value)
  return "Broadcast Message: "..value
end

-- Dissect: Broadcast Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broadcast_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broadcast Message Length: Length of the broadcast message text

nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length = {}

-- Size: Broadcast Message Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.size = 2

-- Parse: Broadcast Message Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.parse = TvbRange.int

-- Display: Broadcast Message Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.display = function(value)
  return "Broadcast Message Length: "..value
end

-- Dissect: Broadcast Message Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broadcast_message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Code: Trading member whose limit was exceeded

nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_code = {}

-- Size: Broker Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_code.size = 5

-- Display: Broker Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_code.display = function(value)
  return "Broker Code: "..value
end

-- Dissect: Broker Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broker_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Number: Trading member Id of the broker

nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_number = {}

-- Size: Broker Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_number.size = 5

-- Display: Broker Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_number.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Number: No Value"
  end

  return "Broker Number: "..value
end

-- Dissect: Broker Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_number.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Number: No Value"
  end

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broker_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Price: Best buy price

nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price = {}

-- Size: Buy Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.size = 4

-- Parse: Buy Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.parse = TvbRange.int

-- Display: Buy Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.display = function(value)
  return "Buy Price: "..value
end

-- Translate: Buy Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.translate = function(raw)
  return raw/100
end

-- Dissect: Buy Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.buy_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Volume Long: Quantity at the best buy price

nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_long = {}

-- Size: Buy Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_long.size = 8

-- Parse: Buy Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_long.parse = TvbRange.int64

-- Display: Buy Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_long.display = function(value)
  return "Buy Volume Long: "..value
end

-- Dissect: Buy Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.buy_volume_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Volume Short: Quantity at the best buy price

nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_short = {}

-- Size: Buy Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_short.size = 4

-- Parse: Buy Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_short.parse = TvbRange.int

-- Display: Buy Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_short.display = function(value)
  return "Buy Volume Short: "..value
end

-- Dissect: Buy Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_short.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_short.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.buy_volume_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ca Level: Corporate action level

nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level = {}

-- Size: Ca Level
nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.size = 2

-- Parse: Ca Level
nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.parse = TvbRange.int

-- Display: Ca Level
nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.display = function(value)
  return "Ca Level: "..value
end

-- Dissect: Ca Level
nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ca_level, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Index: Closing value

nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_index = {}

-- Size: Closing Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_index.size = 4

-- Parse: Closing Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_index.parse = TvbRange.int

-- Display: Closing Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_index.display = function(value)
  return "Closing Index: "..value
end

-- Dissect: Closing Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_index.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_index.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_index.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.closing_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price

nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price = {}

-- Size: Closing Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.size = 4

-- Parse: Closing Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.parse = TvbRange.int

-- Display: Closing Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.display = function(value)
  return "Closing Price: "..value
end

-- Translate: Closing Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.translate = function(raw)
  return raw/100
end

-- Dissect: Closing Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Competitor Period

nseindia_nsefo_broadcast_nnfbcast_v9_51.competitor_period = {}

-- Size: Competitor Period
nseindia_nsefo_broadcast_nnfbcast_v9_51.competitor_period.size = 2

-- Parse: Competitor Period
nseindia_nsefo_broadcast_nnfbcast_v9_51.competitor_period.parse = TvbRange.int

-- Display: Competitor Period
nseindia_nsefo_broadcast_nnfbcast_v9_51.competitor_period.display = function(value)
  return "Competitor Period: "..value
end

-- Dissect: Competitor Period
nseindia_nsefo_broadcast_nnfbcast_v9_51.competitor_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.competitor_period.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.competitor_period.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.competitor_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.competitor_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Compression Length: Length after compression, zero when the data is uncompressed

nseindia_nsefo_broadcast_nnfbcast_v9_51.compression_length = {}

-- Size: Compression Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.compression_length.size = 2

-- Parse: Compression Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.compression_length.parse = TvbRange.int

-- Display: Compression Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.compression_length.display = function(value)
  return "Compression Length: "..value
end

-- Dissect: Compression Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.compression_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.compression_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.compression_length.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.compression_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.compression_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Counter Broker Code: Counter party trading member

nseindia_nsefo_broadcast_nnfbcast_v9_51.counter_broker_code = {}

-- Size: Counter Broker Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.counter_broker_code.size = 5

-- Display: Counter Broker Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.counter_broker_code.display = function(value)
  return "Counter Broker Code: "..value
end

-- Dissect: Counter Broker Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.counter_broker_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.counter_broker_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.counter_broker_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.counter_broker_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Credit Rating: Credit rating of the security

nseindia_nsefo_broadcast_nnfbcast_v9_51.credit_rating = {}

-- Size: Credit Rating
nseindia_nsefo_broadcast_nnfbcast_v9_51.credit_rating.size = 12

-- Display: Credit Rating
nseindia_nsefo_broadcast_nnfbcast_v9_51.credit_rating.display = function(value)
  return "Credit Rating: "..value
end

-- Dissect: Credit Rating
nseindia_nsefo_broadcast_nnfbcast_v9_51.credit_rating.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.credit_rating.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.credit_rating.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.credit_rating, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Oi Long: Current open interest

nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_long = {}

-- Size: Current Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_long.size = 8

-- Parse: Current Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_long.parse = TvbRange.int64

-- Display: Current Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_long.display = function(value)
  return "Current Oi Long: "..value
end

-- Dissect: Current Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.current_oi_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Current Oi Short: Current open interest

nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_short = {}

-- Size: Current Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_short.size = 4

-- Parse: Current Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_short.parse = TvbRange.uint

-- Display: Current Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_short.display = function(value)
  return "Current Oi Short: "..value
end

-- Dissect: Current Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_short.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_short.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.current_oi_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day Hi Oi Long: Highest open interest of the day

nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_long = {}

-- Size: Day Hi Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_long.size = 8

-- Parse: Day Hi Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_long.parse = TvbRange.int64

-- Display: Day Hi Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_long.display = function(value)
  return "Day Hi Oi Long: "..value
end

-- Dissect: Day Hi Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_hi_oi_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day Hi Oi Short: Highest open interest of the day

nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_short = {}

-- Size: Day Hi Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_short.size = 4

-- Parse: Day Hi Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_short.parse = TvbRange.uint

-- Display: Day Hi Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_short.display = function(value)
  return "Day Hi Oi Short: "..value
end

-- Dissect: Day Hi Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_short.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_short.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_hi_oi_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day High Price Diff Range: Day high price difference range

nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_diff_range = {}

-- Size: Day High Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_diff_range.size = 4

-- Parse: Day High Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_diff_range.parse = TvbRange.int

-- Display: Day High Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_diff_range.display = function(value)
  return "Day High Price Diff Range: "..value
end

-- Dissect: Day High Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_diff_range.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_diff_range.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_diff_range.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_diff_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_high_price_diff_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day High Price Difference: Highest price difference of the day

nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference = {}

-- Size: Day High Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.size = 4

-- Parse: Day High Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.parse = TvbRange.int

-- Display: Day High Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.display = function(value)
  return "Day High Price Difference: "..value
end

-- Translate: Day High Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.translate = function(raw)
  return raw/100
end

-- Dissect: Day High Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_high_price_difference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day Lo Oi Long: Lowest open interest of the day

nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_long = {}

-- Size: Day Lo Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_long.size = 8

-- Parse: Day Lo Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_long.parse = TvbRange.int64

-- Display: Day Lo Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_long.display = function(value)
  return "Day Lo Oi Long: "..value
end

-- Dissect: Day Lo Oi Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_lo_oi_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day Lo Oi Short: Lowest open interest of the day

nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_short = {}

-- Size: Day Lo Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_short.size = 4

-- Parse: Day Lo Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_short.parse = TvbRange.uint

-- Display: Day Lo Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_short.display = function(value)
  return "Day Lo Oi Short: "..value
end

-- Dissect: Day Lo Oi Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_short.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_short.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_lo_oi_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day Low Price Diff Range: Day low price difference range

nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_diff_range = {}

-- Size: Day Low Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_diff_range.size = 4

-- Parse: Day Low Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_diff_range.parse = TvbRange.int

-- Display: Day Low Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_diff_range.display = function(value)
  return "Day Low Price Diff Range: "..value
end

-- Dissect: Day Low Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_diff_range.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_diff_range.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_diff_range.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_diff_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_low_price_diff_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Day Low Price Difference: Lowest price difference of the day

nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference = {}

-- Size: Day Low Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.size = 4

-- Parse: Day Low Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.parse = TvbRange.int

-- Display: Day Low Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.display = function(value)
  return "Day Low Price Difference: "..value
end

-- Translate: Day Low Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.translate = function(raw)
  return raw/100
end

-- Dissect: Day Low Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.day_low_price_difference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Default Settlement Period Auction: Default settlement period for the auction market

nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_auction = {}

-- Size: Default Settlement Period Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_auction.size = 2

-- Parse: Default Settlement Period Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_auction.parse = TvbRange.int

-- Display: Default Settlement Period Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_auction.display = function(value)
  return "Default Settlement Period Auction: "..value
end

-- Dissect: Default Settlement Period Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_auction.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_auction.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_auction.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_auction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.default_settlement_period_auction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Default Settlement Period Normal: Default settlement period for the normal market

nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_normal = {}

-- Size: Default Settlement Period Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_normal.size = 2

-- Parse: Default Settlement Period Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_normal.parse = TvbRange.int

-- Display: Default Settlement Period Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_normal.display = function(value)
  return "Default Settlement Period Normal: "..value
end

-- Dissect: Default Settlement Period Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_normal.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_normal.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_normal.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_normal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.default_settlement_period_normal, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Default Settlement Period Spot: Default settlement period for the spot market

nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_spot = {}

-- Size: Default Settlement Period Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_spot.size = 2

-- Parse: Default Settlement Period Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_spot.parse = TvbRange.int

-- Display: Default Settlement Period Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_spot.display = function(value)
  return "Default Settlement Period Spot: "..value
end

-- Dissect: Default Settlement Period Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_spot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_spot.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_spot.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_spot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.default_settlement_period_spot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delete Flag: Whether the record is deleted

nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag = {}

-- Size: Delete Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.size = 1

-- Display: Delete Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.labels = {
  ["Y"] = "Delete Flag: Deleted (Y)",
  ["N"] = "Delete Flag: Not Deleted (N)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.labels[value] or "Delete Flag: Unknown("..value..")"
end

-- Dissect: Delete Flag
nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Delete Flag: No Value"
  end

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.delete_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Quantity Percent Allowed: Minimum disclosed quantity percentage allowed

nseindia_nsefo_broadcast_nnfbcast_v9_51.disclosed_quantity_percent_allowed = {}

-- Size: Disclosed Quantity Percent Allowed
nseindia_nsefo_broadcast_nnfbcast_v9_51.disclosed_quantity_percent_allowed.size = 2

-- Parse: Disclosed Quantity Percent Allowed
nseindia_nsefo_broadcast_nnfbcast_v9_51.disclosed_quantity_percent_allowed.parse = TvbRange.int

-- Display: Disclosed Quantity Percent Allowed
nseindia_nsefo_broadcast_nnfbcast_v9_51.disclosed_quantity_percent_allowed.display = function(value)
  return "Disclosed Quantity Percent Allowed: "..value
end

-- Dissect: Disclosed Quantity Percent Allowed
nseindia_nsefo_broadcast_nnfbcast_v9_51.disclosed_quantity_percent_allowed.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.disclosed_quantity_percent_allowed.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.disclosed_quantity_percent_allowed.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.disclosed_quantity_percent_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.disclosed_quantity_percent_allowed, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code: Zero on broadcast messages

nseindia_nsefo_broadcast_nnfbcast_v9_51.error_code = {}

-- Size: Error Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.error_code.size = 2

-- Parse: Error Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.error_code.parse = TvbRange.int

-- Display: Error Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.error_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.error_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.error_code.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ex Market Status Auction: Status of the auction market

nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction = {}

-- Size: Ex Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.size = 2

-- Parse: Ex Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.parse = TvbRange.int

-- Display: Ex Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.labels = {
  [0] = "Ex Market Status Auction: Pre Open (0)",
  [1] = "Ex Market Status Auction: Open (1)",
  [2] = "Ex Market Status Auction: Closed (2)",
  [3] = "Ex Market Status Auction: Pre Open Ended (3)",
  [4] = "Ex Market Status Auction: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.labels[value] or "Ex Market Status Auction: Unknown("..value..")"
end

-- Dissect: Ex Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_market_status_auction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ex Market Status Normal: Status of the normal market

nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal = {}

-- Size: Ex Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.size = 2

-- Parse: Ex Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.parse = TvbRange.int

-- Display: Ex Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.labels = {
  [0] = "Ex Market Status Normal: Pre Open (0)",
  [1] = "Ex Market Status Normal: Open (1)",
  [2] = "Ex Market Status Normal: Closed (2)",
  [3] = "Ex Market Status Normal: Pre Open Ended (3)",
  [4] = "Ex Market Status Normal: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.labels[value] or "Ex Market Status Normal: Unknown("..value..")"
end

-- Dissect: Ex Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_market_status_normal, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ex Market Status Oddlot: Status of the odd lot market

nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot = {}

-- Size: Ex Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.size = 2

-- Parse: Ex Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.parse = TvbRange.int

-- Display: Ex Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.labels = {
  [0] = "Ex Market Status Oddlot: Pre Open (0)",
  [1] = "Ex Market Status Oddlot: Open (1)",
  [2] = "Ex Market Status Oddlot: Closed (2)",
  [3] = "Ex Market Status Oddlot: Pre Open Ended (3)",
  [4] = "Ex Market Status Oddlot: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.labels[value] or "Ex Market Status Oddlot: Unknown("..value..")"
end

-- Dissect: Ex Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_market_status_oddlot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ex Market Status Spot: Status of the spot market

nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot = {}

-- Size: Ex Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.size = 2

-- Parse: Ex Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.parse = TvbRange.int

-- Display: Ex Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.labels = {
  [0] = "Ex Market Status Spot: Pre Open (0)",
  [1] = "Ex Market Status Spot: Open (1)",
  [2] = "Ex Market Status Spot: Closed (2)",
  [3] = "Ex Market Status Spot: Pre Open Ended (3)",
  [4] = "Ex Market Status Spot: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.labels[value] or "Ex Market Status Spot: Unknown("..value..")"
end

-- Dissect: Ex Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_market_status_spot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exercise End Date: End of the exercise period

nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_end_date = {}

-- Size: Exercise End Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_end_date.size = 4

-- Parse: Exercise End Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_end_date.parse = TvbRange.int

-- Dissect: Exercise End Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_end_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.exercise_end_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.exercise_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Exercise End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exercise Start Date: Start of the exercise period

nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_start_date = {}

-- Size: Exercise Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_start_date.size = 4

-- Parse: Exercise Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_start_date.parse = TvbRange.int

-- Dissect: Exercise Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.exercise_start_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.exercise_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Exercise Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiry Date: Date the contract expires

nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date = {}

-- Size: Expiry Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.size = 4

-- Parse: Expiry Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.parse = TvbRange.int

-- Dissect: Expiry Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.expiry_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.expiry_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expiry Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expulsion Date: Date the security was expelled

nseindia_nsefo_broadcast_nnfbcast_v9_51.expulsion_date = {}

-- Size: Expulsion Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.expulsion_date.size = 4

-- Parse: Expulsion Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.expulsion_date.parse = TvbRange.int

-- Dissect: Expulsion Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.expulsion_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.expulsion_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.expulsion_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.expulsion_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.expulsion_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expulsion Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Extrinsic Value

nseindia_nsefo_broadcast_nnfbcast_v9_51.extrinsic_value = {}

-- Size: Extrinsic Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.extrinsic_value.size = 4

-- Parse: Extrinsic Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.extrinsic_value.parse = TvbRange.int

-- Display: Extrinsic Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.extrinsic_value.display = function(value)
  return "Extrinsic Value: "..value
end

-- Dissect: Extrinsic Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.extrinsic_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.extrinsic_value.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.extrinsic_value.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.extrinsic_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.extrinsic_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Price: Price the trade occurred at

nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price = {}

-- Size: Fill Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.size = 4

-- Parse: Fill Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.parse = TvbRange.int

-- Display: Fill Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.translate = function(raw)
  return raw/100
end

-- Dissect: Fill Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.fill_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Volume: Quantity traded

nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume = {}

-- Size: Fill Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.size = 4

-- Parse: Fill Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.parse = TvbRange.int

-- Display: Fill Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.display = function(value)
  return "Fill Volume: "..value
end

-- Dissect: Fill Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.fill_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler

nseindia_nsefo_broadcast_nnfbcast_v9_51.filler = {}

-- Size: Filler
nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.size = 1

-- Parse: Filler
nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.parse = TvbRange.bytes

-- Display: Filler
nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 2: Padding, documented as Byte but eight bytes wide

nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2 = {}

-- Size: Filler 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2.size = 8

-- Parse: Filler 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2.parse = TvbRange.bytes

-- Display: Filler 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2.display = function(value)
  return "Filler 2: "..value
end

-- Dissect: Filler 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.filler_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Final: Whether this is the final message

nseindia_nsefo_broadcast_nnfbcast_v9_51.final = {}

-- Size: Final
nseindia_nsefo_broadcast_nnfbcast_v9_51.final.size = 1

-- Parse: Final
nseindia_nsefo_broadcast_nnfbcast_v9_51.final.parse = TvbRange.string

-- Display: Final
nseindia_nsefo_broadcast_nnfbcast_v9_51.final.display = function(value)
  return "Final: "..value
end

-- Dissect: Final
nseindia_nsefo_broadcast_nnfbcast_v9_51.final.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.final.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.final.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.final.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.final, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Freeze Quantity: Quantity above which an order freezes

nseindia_nsefo_broadcast_nnfbcast_v9_51.freeze_quantity = {}

-- Size: Freeze Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.freeze_quantity.size = 4

-- Parse: Freeze Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.freeze_quantity.parse = TvbRange.int

-- Display: Freeze Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.freeze_quantity.display = function(value)
  return "Freeze Quantity: "..value
end

-- Dissect: Freeze Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.freeze_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.freeze_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.freeze_quantity.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.freeze_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.freeze_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Exec Band: Upper execution band

nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band = {}

-- Size: High Exec Band
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.size = 4

-- Parse: High Exec Band
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.parse = TvbRange.int

-- Display: High Exec Band
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.display = function(value)
  return "High Exec Band: "..value
end

-- Translate: High Exec Band
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.translate = function(raw)
  return raw/100
end

-- Dissect: High Exec Band
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.high_exec_band, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Index Value: Highest value of the day

nseindia_nsefo_broadcast_nnfbcast_v9_51.high_index_value = {}

-- Size: High Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_index_value.size = 4

-- Parse: High Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_index_value.parse = TvbRange.int

-- Display: High Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_index_value.display = function(value)
  return "High Index Value: "..value
end

-- Dissect: High Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_index_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_index_value.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_index_value.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.high_index_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: Highest price

nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price = {}

-- Size: High Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.size = 4

-- Parse: High Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.parse = TvbRange.int

-- Display: High Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.translate = function(raw)
  return raw/100
end

-- Dissect: High Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price Range: Highest price allowed

nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range = {}

-- Size: High Price Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.size = 4

-- Parse: High Price Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.parse = TvbRange.int

-- Display: High Price Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.display = function(value)
  return "High Price Range: "..value
end

-- Translate: High Price Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.translate = function(raw)
  return raw/100
end

-- Dissect: High Price Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.high_price_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Imbalance Qty At Iop: Imbalance quantity at the indicative open price

nseindia_nsefo_broadcast_nnfbcast_v9_51.imbalance_qty_at_iop = {}

-- Size: Imbalance Qty At Iop
nseindia_nsefo_broadcast_nnfbcast_v9_51.imbalance_qty_at_iop.size = 8

-- Parse: Imbalance Qty At Iop
nseindia_nsefo_broadcast_nnfbcast_v9_51.imbalance_qty_at_iop.parse = TvbRange.int64

-- Display: Imbalance Qty At Iop
nseindia_nsefo_broadcast_nnfbcast_v9_51.imbalance_qty_at_iop.display = function(value)
  return "Imbalance Qty At Iop: "..value
end

-- Dissect: Imbalance Qty At Iop
nseindia_nsefo_broadcast_nnfbcast_v9_51.imbalance_qty_at_iop.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.imbalance_qty_at_iop.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.imbalance_qty_at_iop.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.imbalance_qty_at_iop.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.imbalance_qty_at_iop, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Name: Name of the index

nseindia_nsefo_broadcast_nnfbcast_v9_51.index_name = {}

-- Size: Index Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.index_name.size = 21

-- Display: Index Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.index_name.display = function(value)
  return "Index Name: "..value
end

-- Dissect: Index Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.index_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.index_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.index_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.index_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Value: Current value of the index

nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value = {}

-- Size: Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.size = 4

-- Parse: Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.parse = TvbRange.int

-- Display: Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.display = function(value)
  return "Index Value: "..value
end

-- Dissect: Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.index_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Industry Name: Name of the industry

nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_name = {}

-- Size: Industry Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_name.size = 15

-- Display: Industry Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_name.display = function(value)
  return "Industry Name: "..value
end

-- Dissect: Industry Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.industry_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiator Price: Price offered by the initiator

nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price = {}

-- Size: Initiator Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.size = 4

-- Parse: Initiator Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.parse = TvbRange.int

-- Display: Initiator Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.display = function(value)
  return "Initiator Price: "..value
end

-- Translate: Initiator Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.translate = function(raw)
  return raw/100
end

-- Dissect: Initiator Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.initiator_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiator Quantity: Quantity offered by the initiator

nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity = {}

-- Size: Initiator Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.size = 4

-- Parse: Initiator Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.parse = TvbRange.int

-- Display: Initiator Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.display = function(value)
  return "Initiator Quantity: "..value
end

-- Dissect: Initiator Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.initiator_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiator Type: Type of the auction initiator

nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type = {}

-- Size: Initiator Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.size = 2

-- Parse: Initiator Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.parse = TvbRange.int

-- Display: Initiator Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.display = function(value)
  return "Initiator Type: "..value
end

-- Dissect: Initiator Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.initiator_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Description: Description of the instrument

nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_description = {}

-- Size: Instrument Description
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_description.size = 25

-- Display: Instrument Description
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_description.display = function(value)
  return "Instrument Description: "..value
end

-- Dissect: Instrument Description
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_description.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_description.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_description.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_description, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Id: Identifier of the instrument

nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_id = {}

-- Size: Instrument Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_id.size = 2

-- Parse: Instrument Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_id.parse = TvbRange.int

-- Display: Instrument Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_id.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Name: Name of the instrument

nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name = {}

-- Size: Instrument Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.size = 6

-- Display: Instrument Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.display = function(value)
  return "Instrument Name: "..value
end

-- Dissect: Instrument Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Update Time: Time the record was last updated

nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_update_time = {}

-- Size: Instrument Update Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_update_time.size = 4

-- Parse: Instrument Update Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_update_time.parse = TvbRange.int

-- Dissect: Instrument Update Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_update_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_update_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_update_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_update_time
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_update_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Instrument Update Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Interest Payment Date: Date interest is paid

nseindia_nsefo_broadcast_nnfbcast_v9_51.interest_payment_date = {}

-- Size: Interest Payment Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.interest_payment_date.size = 4

-- Parse: Interest Payment Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.interest_payment_date.parse = TvbRange.int

-- Dissect: Interest Payment Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.interest_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.interest_payment_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.interest_payment_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.interest_payment_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.interest_payment_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Interest Payment Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Intrinsic Value

nseindia_nsefo_broadcast_nnfbcast_v9_51.intrinsic_value = {}

-- Size: Intrinsic Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.intrinsic_value.size = 4

-- Parse: Intrinsic Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.intrinsic_value.parse = TvbRange.int

-- Display: Intrinsic Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.intrinsic_value.display = function(value)
  return "Intrinsic Value: "..value
end

-- Dissect: Intrinsic Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.intrinsic_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.intrinsic_value.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.intrinsic_value.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.intrinsic_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.intrinsic_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Maturity Date: Date the issue matures

nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_maturity_date = {}

-- Size: Issue Maturity Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_maturity_date.size = 4

-- Parse: Issue Maturity Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_maturity_date.parse = TvbRange.int

-- Dissect: Issue Maturity Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_maturity_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_maturity_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issue_maturity_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issue_maturity_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Maturity Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Rate

nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_rate = {}

-- Size: Issue Rate
nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_rate.size = 2

-- Parse: Issue Rate
nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_rate.parse = TvbRange.int

-- Display: Issue Rate
nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_rate.display = function(value)
  return "Issue Rate: "..value
end

-- Dissect: Issue Rate
nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_rate.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_rate.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_rate.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issue_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Start Date: Date the issue starts

nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_start_date = {}

-- Size: Issue Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_start_date.size = 4

-- Parse: Issue Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_start_date.parse = TvbRange.int

-- Dissect: Issue Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issue_start_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issue_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issued Capital: Issued capital of the security

nseindia_nsefo_broadcast_nnfbcast_v9_51.issued_capital = {}

-- Size: Issued Capital
nseindia_nsefo_broadcast_nnfbcast_v9_51.issued_capital.size = 8

-- Parse: Issued Capital
nseindia_nsefo_broadcast_nnfbcast_v9_51.issued_capital.parse = TvbRange.float

-- Display: Issued Capital
nseindia_nsefo_broadcast_nnfbcast_v9_51.issued_capital.display = function(value)
  return "Issued Capital: "..string.format("%.0f", value)
end

-- Dissect: Issued Capital
nseindia_nsefo_broadcast_nnfbcast_v9_51.issued_capital.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.issued_capital.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.issued_capital.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.issued_capital.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.issued_capital, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Active Time: Time the spread was last active

nseindia_nsefo_broadcast_nnfbcast_v9_51.last_active_time = {}

-- Size: Last Active Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_active_time.size = 4

-- Parse: Last Active Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_active_time.parse = TvbRange.int

-- Dissect: Last Active Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_active_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_active_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_active_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_active_time
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_active_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Active Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Price: Price of the last trade

nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price = {}

-- Size: Last Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.size = 4

-- Parse: Last Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.parse = TvbRange.int

-- Display: Last Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.display = function(value)
  return "Last Trade Price: "..value
end

-- Translate: Last Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Last Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Quantity: Quantity of the last trade

nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity = {}

-- Size: Last Trade Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.size = 4

-- Parse: Last Trade Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.parse = TvbRange.int

-- Display: Last Trade Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.display = function(value)
  return "Last Trade Quantity: "..value
end

-- Dissect: Last Trade Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Time: Time of the last trade

nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time = {}

-- Size: Last Trade Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.size = 4

-- Parse: Last Trade Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.parse = TvbRange.int

-- Dissect: Last Trade Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_time
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Trade Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Traded Price: Price of the last trade

nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price = {}

-- Size: Last Traded Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.size = 4

-- Parse: Last Traded Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.parse = TvbRange.int

-- Display: Last Traded Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.display = function(value)
  return "Last Traded Price: "..value
end

-- Translate: Last Traded Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.translate = function(raw)
  return raw/100
end

-- Dissect: Last Traded Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_traded_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Traded Price Difference

nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference = {}

-- Size: Last Traded Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.size = 4

-- Parse: Last Traded Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.parse = TvbRange.int

-- Display: Last Traded Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.display = function(value)
  return "Last Traded Price Difference: "..value
end

-- Translate: Last Traded Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.translate = function(raw)
  return raw/100
end

-- Dissect: Last Traded Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_traded_price_difference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Update Time: Time the record was last updated

nseindia_nsefo_broadcast_nnfbcast_v9_51.last_update_time = {}

-- Size: Last Update Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_update_time.size = 4

-- Parse: Last Update Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_update_time.parse = TvbRange.int

-- Dissect: Last Update Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.last_update_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_update_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_update_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_update_time
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_update_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Date: Date the security was listed

nseindia_nsefo_broadcast_nnfbcast_v9_51.listing_date = {}

-- Size: Listing Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.listing_date.size = 4

-- Parse: Listing Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.listing_date.parse = TvbRange.int

-- Dissect: Listing Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.listing_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.listing_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.listing_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.listing_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.listing_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Listing Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Local Update Date Time: Time the record was last updated

nseindia_nsefo_broadcast_nnfbcast_v9_51.local_update_date_time = {}

-- Size: Local Update Date Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.local_update_date_time.size = 4

-- Parse: Local Update Date Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.local_update_date_time.parse = TvbRange.int

-- Dissect: Local Update Date Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.local_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.local_update_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.local_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.local_update_date_time
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.local_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Local Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Log Time: Time the message was generated by the trading system

nseindia_nsefo_broadcast_nnfbcast_v9_51.log_time = {}

-- Size: Log Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.log_time.size = 4

-- Parse: Log Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.log_time.parse = TvbRange.int

-- Dissect: Log Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.log_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.log_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.log_time
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.log_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Exec Band: Lower execution band

nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band = {}

-- Size: Low Exec Band
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.size = 4

-- Parse: Low Exec Band
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.parse = TvbRange.int

-- Display: Low Exec Band
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.display = function(value)
  return "Low Exec Band: "..value
end

-- Translate: Low Exec Band
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.translate = function(raw)
  return raw/100
end

-- Dissect: Low Exec Band
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.low_exec_band, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Index Value: Lowest value of the day

nseindia_nsefo_broadcast_nnfbcast_v9_51.low_index_value = {}

-- Size: Low Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_index_value.size = 4

-- Parse: Low Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_index_value.parse = TvbRange.int

-- Display: Low Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_index_value.display = function(value)
  return "Low Index Value: "..value
end

-- Dissect: Low Index Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_index_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_index_value.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_index_value.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.low_index_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: Lowest price

nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price = {}

-- Size: Low Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.size = 4

-- Parse: Low Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.parse = TvbRange.int

-- Display: Low Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.translate = function(raw)
  return raw/100
end

-- Dissect: Low Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price Range: Lowest price allowed

nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range = {}

-- Size: Low Price Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.size = 4

-- Parse: Low Price Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.parse = TvbRange.int

-- Display: Low Price Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.display = function(value)
  return "Low Price Range: "..value
end

-- Translate: Low Price Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.translate = function(raw)
  return raw/100
end

-- Dissect: Low Price Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.low_price_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Margin Percentage

nseindia_nsefo_broadcast_nnfbcast_v9_51.margin_percentage = {}

-- Size: Margin Percentage
nseindia_nsefo_broadcast_nnfbcast_v9_51.margin_percentage.size = 4

-- Parse: Margin Percentage
nseindia_nsefo_broadcast_nnfbcast_v9_51.margin_percentage.parse = TvbRange.int

-- Display: Margin Percentage
nseindia_nsefo_broadcast_nnfbcast_v9_51.margin_percentage.display = function(value)
  return "Margin Percentage: "..value
end

-- Dissect: Margin Percentage
nseindia_nsefo_broadcast_nnfbcast_v9_51.margin_percentage.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.margin_percentage.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.margin_percentage.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.margin_percentage.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.margin_percentage, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Capitalisation

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_capitalisation = {}

-- Size: Market Capitalisation
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_capitalisation.size = 8

-- Parse: Market Capitalisation
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_capitalisation.parse = TvbRange.float

-- Display: Market Capitalisation
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_capitalisation.display = function(value)
  return "Market Capitalisation: "..string.format("%.0f", value)
end

-- Dissect: Market Capitalisation
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_capitalisation.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_capitalisation.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_capitalisation.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_capitalisation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_capitalisation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Index: Current market index

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_index = {}

-- Size: Market Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_index.size = 4

-- Parse: Market Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_index.parse = TvbRange.int

-- Display: Market Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_index.display = function(value)
  return "Market Index: "..value
end

-- Dissect: Market Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_index.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_index.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_index.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Status Auction: Status of the auction market

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction = {}

-- Size: Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.size = 2

-- Parse: Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.parse = TvbRange.int

-- Display: Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.labels = {
  [0] = "Market Status Auction: Pre Open (0)",
  [1] = "Market Status Auction: Open (1)",
  [2] = "Market Status Auction: Closed (2)",
  [3] = "Market Status Auction: Pre Open Ended (3)",
  [4] = "Market Status Auction: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.labels[value] or "Market Status Auction: Unknown("..value..")"
end

-- Dissect: Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_auction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Status Normal: Status of the normal market

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal = {}

-- Size: Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.size = 2

-- Parse: Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.parse = TvbRange.int

-- Display: Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.labels = {
  [0] = "Market Status Normal: Pre Open (0)",
  [1] = "Market Status Normal: Open (1)",
  [2] = "Market Status Normal: Closed (2)",
  [3] = "Market Status Normal: Pre Open Ended (3)",
  [4] = "Market Status Normal: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.labels[value] or "Market Status Normal: Unknown("..value..")"
end

-- Dissect: Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_normal, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Status Oddlot: Status of the odd lot market

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot = {}

-- Size: Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.size = 2

-- Parse: Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.parse = TvbRange.int

-- Display: Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.labels = {
  [0] = "Market Status Oddlot: Pre Open (0)",
  [1] = "Market Status Oddlot: Open (1)",
  [2] = "Market Status Oddlot: Closed (2)",
  [3] = "Market Status Oddlot: Pre Open Ended (3)",
  [4] = "Market Status Oddlot: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.labels[value] or "Market Status Oddlot: Unknown("..value..")"
end

-- Dissect: Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_oddlot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Status Spot: Status of the spot market

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot = {}

-- Size: Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.size = 2

-- Parse: Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.parse = TvbRange.int

-- Display: Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.labels = {
  [0] = "Market Status Spot: Pre Open (0)",
  [1] = "Market Status Spot: Open (1)",
  [2] = "Market Status Spot: Closed (2)",
  [3] = "Market Status Spot: Pre Open Ended (3)",
  [4] = "Market Status Spot: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.labels[value] or "Market Status Spot: Unknown("..value..")"
end

-- Dissect: Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_spot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Type: Market the contract trades in

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type = {}

-- Size: Market Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.size = 2

-- Parse: Market Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.parse = TvbRange.int

-- Display: Market Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.labels = {
  [1] = "Market Type: Normal Market (1)",
  [2] = "Market Type: Odd Lot Market (2)",
  [3] = "Market Type: Spot Market (3)",
  [4] = "Market Type: Auction Market (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.labels[value] or "Market Type: Unknown("..value..")"
end

-- Dissect: Market Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maximum Gtc Days: Maximum number of days a Gtc order may live

nseindia_nsefo_broadcast_nnfbcast_v9_51.maximum_gtc_days = {}

-- Size: Maximum Gtc Days
nseindia_nsefo_broadcast_nnfbcast_v9_51.maximum_gtc_days.size = 2

-- Parse: Maximum Gtc Days
nseindia_nsefo_broadcast_nnfbcast_v9_51.maximum_gtc_days.parse = TvbRange.int

-- Display: Maximum Gtc Days
nseindia_nsefo_broadcast_nnfbcast_v9_51.maximum_gtc_days.display = function(value)
  return "Maximum Gtc Days: "..value
end

-- Dissect: Maximum Gtc Days
nseindia_nsefo_broadcast_nnfbcast_v9_51.maximum_gtc_days.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.maximum_gtc_days.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.maximum_gtc_days.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.maximum_gtc_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.maximum_gtc_days, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mbp Buy: Number of buy levels carried

nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy = {}

-- Size: Mbp Buy
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.size = 2

-- Parse: Mbp Buy
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.parse = TvbRange.int

-- Display: Mbp Buy
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.display = function(value)
  return "Mbp Buy: "..value
end

-- Dissect: Mbp Buy
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_buy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mbp Sell: Number of sell levels carried

nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell = {}

-- Size: Mbp Sell
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.size = 2

-- Parse: Mbp Sell
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.parse = TvbRange.int

-- Display: Mbp Sell
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.display = function(value)
  return "Mbp Sell: "..value
end

-- Dissect: Mbp Sell
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of the entire message including the broadcast header

nseindia_nsefo_broadcast_nnfbcast_v9_51.message_length = {}

-- Size: Message Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.message_length.size = 2

-- Parse: Message Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.message_length.parse = TvbRange.int

-- Display: Message Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nseindia_nsefo_broadcast_nnfbcast_v9_51.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.message_length.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Fill Qty: Minimum quantity that must be filled

nseindia_nsefo_broadcast_nnfbcast_v9_51.min_fill_qty = {}

-- Size: Min Fill Qty
nseindia_nsefo_broadcast_nnfbcast_v9_51.min_fill_qty.size = 4

-- Parse: Min Fill Qty
nseindia_nsefo_broadcast_nnfbcast_v9_51.min_fill_qty.parse = TvbRange.int

-- Display: Min Fill Qty
nseindia_nsefo_broadcast_nnfbcast_v9_51.min_fill_qty.display = function(value)
  return "Min Fill Qty: "..value
end

-- Dissect: Min Fill Qty
nseindia_nsefo_broadcast_nnfbcast_v9_51.min_fill_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.min_fill_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.min_fill_qty.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.min_fill_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.min_fill_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Lot Quantity

nseindia_nsefo_broadcast_nnfbcast_v9_51.minimum_lot_quantity = {}

-- Size: Minimum Lot Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.minimum_lot_quantity.size = 4

-- Parse: Minimum Lot Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.minimum_lot_quantity.parse = TvbRange.int

-- Display: Minimum Lot Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.minimum_lot_quantity.display = function(value)
  return "Minimum Lot Quantity: "..value
end

-- Dissect: Minimum Lot Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.minimum_lot_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.minimum_lot_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.minimum_lot_quantity.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.minimum_lot_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.minimum_lot_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Msg Count: Number of price protection records

nseindia_nsefo_broadcast_nnfbcast_v9_51.msg_count = {}

-- Size: Msg Count
nseindia_nsefo_broadcast_nnfbcast_v9_51.msg_count.size = 4

-- Parse: Msg Count
nseindia_nsefo_broadcast_nnfbcast_v9_51.msg_count.parse = TvbRange.int

-- Display: Msg Count
nseindia_nsefo_broadcast_nnfbcast_v9_51.msg_count.display = function(value)
  return "Msg Count: "..value
end

-- Dissect: Msg Count
nseindia_nsefo_broadcast_nnfbcast_v9_51.msg_count.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.msg_count.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.msg_count.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.msg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.msg_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Name: Name of the security

nseindia_nsefo_broadcast_nnfbcast_v9_51.name = {}

-- Size: Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.name.size = 25

-- Display: Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Change Indicator: Direction of the net price change

nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator = {}

-- Size: Net Change Indicator
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.size = 1

-- Parse: Net Change Indicator
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.parse = TvbRange.string

-- Display: Net Change Indicator
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.display = function(value)
  if value == "+" then
    return "Net Change Indicator: Increase (+)"
  end
  if value == "-" then
    return "Net Change Indicator: Decrease (-)"
  end
  if value == " " then
    return "Net Change Indicator: No Change (<whitespace>)"
  end

  return "Net Change Indicator: Unknown("..value..")"
end

-- Dissect: Net Change Indicator
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.net_change_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Id: Identifies the segment, 2 for Equity Derivative

nseindia_nsefo_broadcast_nnfbcast_v9_51.net_id = {}

-- Size: Net Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_id.size = 2

-- Display: Net Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_id.display = function(value)
  return "Net Id: "..value
end

-- Dissect: Net Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.net_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Price Change From Closing Price: Net price change from the closing price

nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price = {}

-- Size: Net Price Change From Closing Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.size = 4

-- Parse: Net Price Change From Closing Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.parse = TvbRange.int

-- Display: Net Price Change From Closing Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.display = function(value)
  return "Net Price Change From Closing Price: "..value
end

-- Translate: Net Price Change From Closing Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.translate = function(raw)
  return raw/100
end

-- Dissect: Net Price Change From Closing Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.net_price_change_from_closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Delivery End Date: End of the no delivery period

nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_end_date = {}

-- Size: No Delivery End Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_end_date.size = 4

-- Parse: No Delivery End Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_end_date.parse = TvbRange.int

-- Dissect: No Delivery End Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_end_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_delivery_end_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_delivery_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Delivery Start Date: Start of the no delivery period

nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_start_date = {}

-- Size: No Delivery Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_start_date.size = 4

-- Parse: No Delivery Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_start_date.parse = TvbRange.int

-- Dissect: No Delivery Start Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_delivery_start_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_delivery_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Downmoves: Number of downward moves

nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_downmoves = {}

-- Size: No Of Downmoves
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_downmoves.size = 4

-- Parse: No Of Downmoves
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_downmoves.parse = TvbRange.int

-- Display: No Of Downmoves
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_downmoves.display = function(value)
  return "No Of Downmoves: "..value
end

-- Dissect: No Of Downmoves
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_downmoves.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_downmoves.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_downmoves.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_downmoves.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_of_downmoves, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Orders: Number of orders at this price

nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_orders = {}

-- Size: No Of Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_orders.size = 2

-- Parse: No Of Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_orders.parse = TvbRange.int

-- Display: No Of Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_orders.display = function(value)
  return "No Of Orders: "..value
end

-- Dissect: No Of Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_orders.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_orders.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_of_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Records: Number of contract records

nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records = {}

-- Size: No Of Records
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.size = 2

-- Parse: No Of Records
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.parse = TvbRange.int

-- Display: No Of Records
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.display = function(value)
  return "No Of Records: "..value
end

-- Dissect: No Of Records
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_of_records, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Recs: Number of industry index records

nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_recs = {}

-- Size: No Of Recs
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_recs.size = 2

-- Parse: No Of Recs
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_recs.parse = TvbRange.int

-- Display: No Of Recs
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_recs.display = function(value)
  return "No Of Recs: "..value
end

-- Dissect: No Of Recs
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_recs.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_recs.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_recs.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_recs.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_of_recs, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Upmoves: Number of upward moves

nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_upmoves = {}

-- Size: No Of Upmoves
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_upmoves.size = 4

-- Parse: No Of Upmoves
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_upmoves.parse = TvbRange.int

-- Display: No Of Upmoves
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_upmoves.display = function(value)
  return "No Of Upmoves: "..value
end

-- Dissect: No Of Upmoves
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_upmoves.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_upmoves.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_upmoves.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_upmoves.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_of_upmoves, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Orders: Number of orders at this level

nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders = {}

-- Size: No Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.size = 2

-- Parse: No Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.parse = TvbRange.int

-- Display: No Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.display = function(value)
  return "No Orders: "..value
end

-- Dissect: No Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.no_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Orders: Number of orders at this price

nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders = {}

-- Size: Number Of Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.size = 2

-- Parse: Number Of Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.parse = TvbRange.int

-- Display: Number Of Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.display = function(value)
  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Packets: Number of packets sequentially packed in this datagram

nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets = {}

-- Size: Number Of Packets
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets.size = 2

-- Parse: Number Of Packets
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets.parse = TvbRange.int

-- Display: Number Of Packets
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets.display = function(value)
  return "Number Of Packets: "..value
end

-- Dissect: Number Of Packets
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.number_of_packets, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Records: Number of token and eligibility records

nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records = {}

-- Size: Number Of Records
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.size = 2

-- Parse: Number Of Records
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.parse = TvbRange.int

-- Display: Number Of Records
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.display = function(value)
  return "Number Of Records: "..value
end

-- Dissect: Number Of Records
nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.number_of_records, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Old Token: Previous token number

nseindia_nsefo_broadcast_nnfbcast_v9_51.old_token = {}

-- Size: Old Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.old_token.size = 4

-- Parse: Old Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.old_token.parse = TvbRange.int

-- Display: Old Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.old_token.display = function(value)
  return "Old Token: "..value
end

-- Dissect: Old Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.old_token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.old_token.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.old_token.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.old_token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.old_token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Op High Price Diff Range: Operating high price difference range

nseindia_nsefo_broadcast_nnfbcast_v9_51.op_high_price_diff_range = {}

-- Size: Op High Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.op_high_price_diff_range.size = 4

-- Parse: Op High Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.op_high_price_diff_range.parse = TvbRange.int

-- Display: Op High Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.op_high_price_diff_range.display = function(value)
  return "Op High Price Diff Range: "..value
end

-- Dissect: Op High Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.op_high_price_diff_range.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.op_high_price_diff_range.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.op_high_price_diff_range.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.op_high_price_diff_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.op_high_price_diff_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Op Low Price Diff Range: Operating low price difference range

nseindia_nsefo_broadcast_nnfbcast_v9_51.op_low_price_diff_range = {}

-- Size: Op Low Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.op_low_price_diff_range.size = 4

-- Parse: Op Low Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.op_low_price_diff_range.parse = TvbRange.int

-- Display: Op Low Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.op_low_price_diff_range.display = function(value)
  return "Op Low Price Diff Range: "..value
end

-- Dissect: Op Low Price Diff Range
nseindia_nsefo_broadcast_nnfbcast_v9_51.op_low_price_diff_range.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.op_low_price_diff_range.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.op_low_price_diff_range.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.op_low_price_diff_range.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.op_low_price_diff_range, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Interest Long: Open interest

nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long = {}

-- Size: Open Interest Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.size = 8

-- Parse: Open Interest Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.parse = TvbRange.int64

-- Display: Open Interest Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.display = function(value)
  return "Open Interest Long: "..value
end

-- Dissect: Open Interest Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.open_interest_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Interest Short: Open interest

nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_short = {}

-- Size: Open Interest Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_short.size = 4

-- Parse: Open Interest Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_short.parse = TvbRange.uint

-- Display: Open Interest Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_short.display = function(value)
  return "Open Interest Short: "..value
end

-- Dissect: Open Interest Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_short.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_short.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.open_interest_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Price: Opening price

nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price = {}

-- Size: Open Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.size = 4

-- Parse: Open Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.parse = TvbRange.int

-- Display: Open Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.translate = function(raw)
  return raw/100
end

-- Dissect: Open Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.open_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Price Difference: Opening price difference

nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference = {}

-- Size: Open Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.size = 4

-- Parse: Open Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.parse = TvbRange.int

-- Display: Open Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.display = function(value)
  return "Open Price Difference: "..value
end

-- Translate: Open Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.translate = function(raw)
  return raw/100
end

-- Dissect: Open Price Difference
nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.open_price_difference, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Index: Opening value

nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_index = {}

-- Size: Opening Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_index.size = 4

-- Parse: Opening Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_index.parse = TvbRange.int

-- Display: Opening Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_index.display = function(value)
  return "Opening Index: "..value
end

-- Dissect: Opening Index
nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_index.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_index.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_index.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.opening_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Price: Price at which the security opened

nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price = {}

-- Size: Opening Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.size = 4

-- Parse: Opening Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.parse = TvbRange.int

-- Display: Opening Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.display = function(value)
  return "Opening Price: "..value
end

-- Translate: Opening Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.translate = function(raw)
  return raw/100
end

-- Dissect: Opening Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Option Type: Whether the option is a call or a put

nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type = {}

-- Size: Option Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.size = 2

-- Display: Option Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.labels = {
  ["CE"] = "Option Type: Call Option (CE)",
  ["PE"] = "Option Type: Put Option (PE)",
  ["XX"] = "Option Type: Futures Contract (XX)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.option_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Id: Identifier of the participant

nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_id = {}

-- Size: Participant Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_id.size = 12

-- Display: Participant Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Name: Name of the participant

nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_name = {}

-- Size: Participant Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_name.size = 25

-- Display: Participant Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_name.display = function(value)
  return "Participant Name: "..value
end

-- Dissect: Participant Name
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Status: Status of the participant

nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status = {}

-- Size: Participant Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.size = 1

-- Parse: Participant Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.parse = TvbRange.string

-- Display: Participant Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.labels = {
  ["S"] = "Participant Status: Suspended (S)",
  ["A"] = "Participant Status: Active (A)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.labels[value] or "Participant Status: Unknown("..value..")"
end

-- Dissect: Participant Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Update Date Time: Time the record was last updated

nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_update_date_time = {}

-- Size: Participant Update Date Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_update_date_time.size = 4

-- Parse: Participant Update Date Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_update_date_time.parse = TvbRange.int

-- Dissect: Participant Update Date Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_update_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_update_date_time
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Participant Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Percent Change: Percentage change

nseindia_nsefo_broadcast_nnfbcast_v9_51.percent_change = {}

-- Size: Percent Change
nseindia_nsefo_broadcast_nnfbcast_v9_51.percent_change.size = 4

-- Parse: Percent Change
nseindia_nsefo_broadcast_nnfbcast_v9_51.percent_change.parse = TvbRange.int

-- Display: Percent Change
nseindia_nsefo_broadcast_nnfbcast_v9_51.percent_change.display = function(value)
  return "Percent Change: "..value
end

-- Dissect: Percent Change
nseindia_nsefo_broadcast_nnfbcast_v9_51.percent_change.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.percent_change.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.percent_change.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.percent_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.percent_change, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Permitted To Trade: Whether the security may be traded

nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade = {}

-- Size: Permitted To Trade
nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.size = 2

-- Parse: Permitted To Trade
nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.parse = TvbRange.int

-- Display: Permitted To Trade
nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.labels = {
  [0] = "Permitted To Trade: Listed But Not Permitted To Trade (0)",
  [1] = "Permitted To Trade: Permitted To Trade (1)",
  [2] = "Permitted To Trade: Bse Listed (2)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.labels[value] or "Permitted To Trade: Unknown("..value..")"
end

-- Dissect: Permitted To Trade
nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.permitted_to_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pl Market Status Auction: Status of the auction market

nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction = {}

-- Size: Pl Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.size = 2

-- Parse: Pl Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.parse = TvbRange.int

-- Display: Pl Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.labels = {
  [0] = "Pl Market Status Auction: Pre Open (0)",
  [1] = "Pl Market Status Auction: Open (1)",
  [2] = "Pl Market Status Auction: Closed (2)",
  [3] = "Pl Market Status Auction: Pre Open Ended (3)",
  [4] = "Pl Market Status Auction: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.labels[value] or "Pl Market Status Auction: Unknown("..value..")"
end

-- Dissect: Pl Market Status Auction
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.pl_market_status_auction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pl Market Status Normal: Status of the normal market

nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal = {}

-- Size: Pl Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.size = 2

-- Parse: Pl Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.parse = TvbRange.int

-- Display: Pl Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.labels = {
  [0] = "Pl Market Status Normal: Pre Open (0)",
  [1] = "Pl Market Status Normal: Open (1)",
  [2] = "Pl Market Status Normal: Closed (2)",
  [3] = "Pl Market Status Normal: Pre Open Ended (3)",
  [4] = "Pl Market Status Normal: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.labels[value] or "Pl Market Status Normal: Unknown("..value..")"
end

-- Dissect: Pl Market Status Normal
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.pl_market_status_normal, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pl Market Status Oddlot: Status of the odd lot market

nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot = {}

-- Size: Pl Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.size = 2

-- Parse: Pl Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.parse = TvbRange.int

-- Display: Pl Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.labels = {
  [0] = "Pl Market Status Oddlot: Pre Open (0)",
  [1] = "Pl Market Status Oddlot: Open (1)",
  [2] = "Pl Market Status Oddlot: Closed (2)",
  [3] = "Pl Market Status Oddlot: Pre Open Ended (3)",
  [4] = "Pl Market Status Oddlot: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.labels[value] or "Pl Market Status Oddlot: Unknown("..value..")"
end

-- Dissect: Pl Market Status Oddlot
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.pl_market_status_oddlot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pl Market Status Spot: Status of the spot market

nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot = {}

-- Size: Pl Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.size = 2

-- Parse: Pl Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.parse = TvbRange.int

-- Display: Pl Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.labels = {
  [0] = "Pl Market Status Spot: Pre Open (0)",
  [1] = "Pl Market Status Spot: Open (1)",
  [2] = "Pl Market Status Spot: Closed (2)",
  [3] = "Pl Market Status Spot: Pre Open Ended (3)",
  [4] = "Pl Market Status Spot: Postclose (4)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.labels[value] or "Pl Market Status Spot: Unknown("..value..")"
end

-- Dissect: Pl Market Status Spot
nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.pl_market_status_spot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price of the order

nseindia_nsefo_broadcast_nnfbcast_v9_51.price = {}

-- Size: Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.price.size = 4

-- Parse: Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.price.parse = TvbRange.int

-- Display: Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Qty: Quantity of the order

nseindia_nsefo_broadcast_nnfbcast_v9_51.qty = {}

-- Size: Qty
nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.size = 4

-- Parse: Qty
nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.parse = TvbRange.int

-- Display: Qty
nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.display = function(value)
  return "Qty: "..value
end

-- Dissect: Qty
nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Long: Quantity at this price

nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_long = {}

-- Size: Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_long.size = 8

-- Parse: Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_long.parse = TvbRange.int64

-- Display: Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_long.display = function(value)
  return "Quantity Long: "..value
end

-- Dissect: Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.quantity_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity Short: Quantity at this price

nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_short = {}

-- Size: Quantity Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_short.size = 4

-- Parse: Quantity Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_short.parse = TvbRange.int

-- Display: Quantity Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_short.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_short.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.quantity_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Re Admission Date: Date the security was re admitted

nseindia_nsefo_broadcast_nnfbcast_v9_51.re_admission_date = {}

-- Size: Re Admission Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.re_admission_date.size = 4

-- Parse: Re Admission Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.re_admission_date.parse = TvbRange.int

-- Dissect: Re Admission Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.re_admission_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.re_admission_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.re_admission_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.re_admission_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.re_admission_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Re Admission Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Record Date

nseindia_nsefo_broadcast_nnfbcast_v9_51.record_date = {}

-- Size: Record Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.record_date.size = 4

-- Parse: Record Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.record_date.parse = TvbRange.int

-- Dissect: Record Date
nseindia_nsefo_broadcast_nnfbcast_v9_51.record_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.record_date.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.record_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.record_date
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 3 then field = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.record_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nsefo_broadcast_nnfbcast_v9_51.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Record Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nsefo_broadcast_nnfbcast_v9_51.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reference Price: Settlement price of the first leg, the base of the price difference ranges

nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price = {}

-- Size: Reference Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.size = 4

-- Parse: Reference Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.parse = TvbRange.int

-- Display: Reference Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.translate = function(raw)
  return raw/100
end

-- Dissect: Reference Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reference_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Remark

nseindia_nsefo_broadcast_nnfbcast_v9_51.remark = {}

-- Size: Remark
nseindia_nsefo_broadcast_nnfbcast_v9_51.remark.size = 25

-- Display: Remark
nseindia_nsefo_broadcast_nnfbcast_v9_51.remark.display = function(value)
  return "Remark: "..value
end

-- Dissect: Remark
nseindia_nsefo_broadcast_nnfbcast_v9_51.remark.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.remark.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.remark.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.remark, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 0: Reserved

nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0 = {}

-- Size: Reserved 0
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0.size = 2

-- Parse: Reserved 0
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0.parse = TvbRange.bytes

-- Display: Reserved 0
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0.display = function(value)
  return "Reserved 0: "..value
end

-- Dissect: Reserved 0
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_0, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved

nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1 = {}

-- Size: Reserved 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size = 1

-- Parse: Reserved 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 14: Reserved

nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14 = {}

-- Size: Reserved 14
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14.size = 14

-- Parse: Reserved 14
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14.parse = TvbRange.bytes

-- Display: Reserved 14
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14.display = function(value)
  return "Reserved 14: "..value
end

-- Dissect: Reserved 14
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_14, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 18: Reserved

nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18 = {}

-- Size: Reserved 18
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18.size = 1

-- Parse: Reserved 18
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18.parse = TvbRange.bytes

-- Display: Reserved 18
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18.display = function(value)
  return "Reserved 18: "..value
end

-- Dissect: Reserved 18
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_18, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 19: Reserved

nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19 = {}

-- Size: Reserved 19
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19.size = 3

-- Parse: Reserved 19
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19.parse = TvbRange.bytes

-- Display: Reserved 19
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19.display = function(value)
  return "Reserved 19: "..value
end

-- Dissect: Reserved 19
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_19, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved

nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2 = {}

-- Size: Reserved 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.size = 2

-- Parse: Reserved 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 26: Reserved

nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26 = {}

-- Size: Reserved 26
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26.size = 26

-- Parse: Reserved 26
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26.parse = TvbRange.bytes

-- Display: Reserved 26
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26.display = function(value)
  return "Reserved 26: "..value
end

-- Dissect: Reserved 26
nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_26, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Risk Free Interest Rate

nseindia_nsefo_broadcast_nnfbcast_v9_51.risk_free_interest_rate = {}

-- Size: Risk Free Interest Rate
nseindia_nsefo_broadcast_nnfbcast_v9_51.risk_free_interest_rate.size = 4

-- Parse: Risk Free Interest Rate
nseindia_nsefo_broadcast_nnfbcast_v9_51.risk_free_interest_rate.parse = TvbRange.int

-- Display: Risk Free Interest Rate
nseindia_nsefo_broadcast_nnfbcast_v9_51.risk_free_interest_rate.display = function(value)
  return "Risk Free Interest Rate: "..value
end

-- Dissect: Risk Free Interest Rate
nseindia_nsefo_broadcast_nnfbcast_v9_51.risk_free_interest_rate.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.risk_free_interest_rate.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.risk_free_interest_rate.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.risk_free_interest_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.risk_free_interest_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 1: Reserved

nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1 = {}

-- Size: Second Reserved 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1.size = 1

-- Parse: Second Reserved 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Price: Best sell price

nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price = {}

-- Size: Sell Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.size = 4

-- Parse: Sell Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.parse = TvbRange.int

-- Display: Sell Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.display = function(value)
  return "Sell Price: "..value
end

-- Translate: Sell Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.translate = function(raw)
  return raw/100
end

-- Dissect: Sell Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sell_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Volume Long: Quantity at the best sell price

nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_long = {}

-- Size: Sell Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_long.size = 8

-- Parse: Sell Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_long.parse = TvbRange.int64

-- Display: Sell Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_long.display = function(value)
  return "Sell Volume Long: "..value
end

-- Dissect: Sell Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sell_volume_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Volume Short: Quantity at the best sell price

nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_short = {}

-- Size: Sell Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_short.size = 4

-- Parse: Sell Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_short.parse = TvbRange.int

-- Display: Sell Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_short.display = function(value)
  return "Sell Volume Short: "..value
end

-- Dissect: Sell Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_short.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_short.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sell_volume_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series: Series of the security

nseindia_nsefo_broadcast_nnfbcast_v9_51.series = {}

-- Size: Series
nseindia_nsefo_broadcast_nnfbcast_v9_51.series.size = 2

-- Display: Series
nseindia_nsefo_broadcast_nnfbcast_v9_51.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
nseindia_nsefo_broadcast_nnfbcast_v9_51.series.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.series.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.series.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.series, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Snap Quote Time

nseindia_nsefo_broadcast_nnfbcast_v9_51.snap_quote_time = {}

-- Size: Snap Quote Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.snap_quote_time.size = 2

-- Parse: Snap Quote Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.snap_quote_time.parse = TvbRange.int

-- Display: Snap Quote Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.snap_quote_time.display = function(value)
  return "Snap Quote Time: "..value
end

-- Dissect: Snap Quote Time
nseindia_nsefo_broadcast_nnfbcast_v9_51.snap_quote_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.snap_quote_time.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.snap_quote_time.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.snap_quote_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.snap_quote_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Solicitor Period

nseindia_nsefo_broadcast_nnfbcast_v9_51.solicitor_period = {}

-- Size: Solicitor Period
nseindia_nsefo_broadcast_nnfbcast_v9_51.solicitor_period.size = 2

-- Parse: Solicitor Period
nseindia_nsefo_broadcast_nnfbcast_v9_51.solicitor_period.parse = TvbRange.int

-- Display: Solicitor Period
nseindia_nsefo_broadcast_nnfbcast_v9_51.solicitor_period.display = function(value)
  return "Solicitor Period: "..value
end

-- Dissect: Solicitor Period
nseindia_nsefo_broadcast_nnfbcast_v9_51.solicitor_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.solicitor_period.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.solicitor_period.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.solicitor_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.solicitor_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: Status of the security in this market

nseindia_nsefo_broadcast_nnfbcast_v9_51.status = {}

-- Size: Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.status.size = 2

-- Parse: Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.status.parse = TvbRange.int

-- Display: Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.status.labels = {
  [1] = "Status: Pre Open (1)",
  [2] = "Status: Open (2)",
  [3] = "Status: Suspended (3)",
  [4] = "Status: Pre Open Extended (4)",
  [5] = "Status: Stock Open With Market (5)",
  [6] = "Status: Price Discovery (6)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.status.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.status.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.status.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Strike Price: Strike price of an option

nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price = {}

-- Size: Strike Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.size = 4

-- Parse: Strike Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.parse = TvbRange.int

-- Display: Strike Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.translate = function(raw)
  return raw/100
end

-- Dissect: Strike Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.strike_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Symbol of the security

nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol = {}

-- Size: Symbol
nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.size = 10

-- Display: Symbol
nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Size

nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size = {}

-- Size: Tick Size
nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.size = 4

-- Parse: Tick Size
nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.parse = TvbRange.int

-- Display: Tick Size
nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 2: Time the message reached the gateway

nseindia_nsefo_broadcast_nnfbcast_v9_51.time_stamp_2 = {}

-- Size: Time Stamp 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.time_stamp_2.size = 8

-- Display: Time Stamp 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.time_stamp_2.display = function(value)
  return "Time Stamp 2: "..value
end

-- Dissect: Time Stamp 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.time_stamp_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.time_stamp_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.time_stamp_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Token number of the security

nseindia_nsefo_broadcast_nnfbcast_v9_51.token = {}

-- Size: Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size = 4

-- Parse: Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.token.parse = TvbRange.int

-- Display: Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token 1: Token number of the first leg

nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1 = {}

-- Size: Token 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.size = 4

-- Parse: Token 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.parse = TvbRange.int

-- Display: Token 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.display = function(value)
  return "Token 1: "..value
end

-- Dissect: Token 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_1, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token 2: Token number of the second leg

nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2 = {}

-- Size: Token 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.size = 4

-- Parse: Token 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.parse = TvbRange.int

-- Display: Token 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.display = function(value)
  return "Token 2: "..value
end

-- Dissect: Token 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token No: Token number of the asset

nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no = {}

-- Size: Token No
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.size = 4

-- Parse: Token No
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.parse = TvbRange.int

-- Display: Token No
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.display = function(value)
  return "Token No: "..value
end

-- Dissect: Token No
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token Number: Token number of the contract

nseindia_nsefo_broadcast_nnfbcast_v9_51.token_number = {}

-- Size: Token Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_number.size = 4

-- Parse: Token Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_number.parse = TvbRange.int

-- Display: Token Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_number.display = function(value)
  return "Token Number: "..value
end

-- Dissect: Token Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_number.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Buy Quantity Double: Total quantity on the buy side

nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double = {}

-- Size: Total Buy Quantity Double
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.size = 8

-- Parse: Total Buy Quantity Double
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.parse = TvbRange.float

-- Display: Total Buy Quantity Double
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.display = function(value)
  return "Total Buy Quantity Double: "..string.format("%.0f", value)
end

-- Dissect: Total Buy Quantity Double
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_buy_quantity_double, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Buy Quantity Long: Total quantity on the buy side

nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_long = {}

-- Size: Total Buy Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_long.size = 8

-- Parse: Total Buy Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_long.parse = TvbRange.int64

-- Display: Total Buy Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_long.display = function(value)
  return "Total Buy Quantity Long: "..value
end

-- Dissect: Total Buy Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_buy_quantity_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Order Volume Buy: Total quantity on the buy side

nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_buy = {}

-- Size: Total Order Volume Buy
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_buy.size = 8

-- Parse: Total Order Volume Buy
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_buy.parse = TvbRange.float

-- Display: Total Order Volume Buy
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_buy.display = function(value)
  return "Total Order Volume Buy: "..string.format("%.0f", value)
end

-- Dissect: Total Order Volume Buy
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_buy.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_buy.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_buy.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_order_volume_buy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Order Volume Sell: Total quantity on the sell side

nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_sell = {}

-- Size: Total Order Volume Sell
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_sell.size = 8

-- Parse: Total Order Volume Sell
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_sell.parse = TvbRange.float

-- Display: Total Order Volume Sell
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_sell.display = function(value)
  return "Total Order Volume Sell: "..string.format("%.0f", value)
end

-- Dissect: Total Order Volume Sell
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_sell.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_sell.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_sell.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_order_volume_sell, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sell Quantity Double: Total quantity on the sell side

nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double = {}

-- Size: Total Sell Quantity Double
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.size = 8

-- Parse: Total Sell Quantity Double
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.parse = TvbRange.float

-- Display: Total Sell Quantity Double
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.display = function(value)
  return "Total Sell Quantity Double: "..string.format("%.0f", value)
end

-- Dissect: Total Sell Quantity Double
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_sell_quantity_double, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sell Quantity Long: Total quantity on the sell side

nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_long = {}

-- Size: Total Sell Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_long.size = 8

-- Parse: Total Sell Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_long.parse = TvbRange.int64

-- Display: Total Sell Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_long.display = function(value)
  return "Total Sell Quantity Long: "..value
end

-- Dissect: Total Sell Quantity Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_sell_quantity_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Traded Value: Total value traded

nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value = {}

-- Size: Total Traded Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.size = 8

-- Parse: Total Traded Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.parse = TvbRange.float

-- Display: Total Traded Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.display = function(value)
  return "Total Traded Value: "..string.format("%.0f", value)
end

-- Dissect: Total Traded Value
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_traded_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Number: Number of the trade

nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_number = {}

-- Size: Trade Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_number.size = 4

-- Parse: Trade Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_number.parse = TvbRange.int

-- Display: Trade Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_number.display = function(value)
  return "Trade Number: "..value
end

-- Dissect: Trade Number
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_number.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_number.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trade_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Price: Price of the trade

nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price = {}

-- Size: Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.size = 4

-- Parse: Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.parse = TvbRange.int

-- Display: Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Trade Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.parse(range)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.translate(raw)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Volume: Quantity of the trade

nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_volume = {}

-- Size: Trade Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_volume.size = 4

-- Parse: Trade Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_volume.parse = TvbRange.int

-- Display: Trade Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_volume.display = function(value)
  return "Trade Volume: "..value
end

-- Dissect: Trade Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_volume.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trade_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Traded Volume Long: Quantity traded

nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_long = {}

-- Size: Traded Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_long.size = 8

-- Parse: Traded Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_long.parse = TvbRange.int64

-- Display: Traded Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_long.display = function(value)
  return "Traded Volume Long: "..value
end

-- Dissect: Traded Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.traded_volume_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Traded Volume Short: Quantity traded

nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_short = {}

-- Size: Traded Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_short.size = 4

-- Parse: Traded Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_short.parse = TvbRange.uint

-- Display: Traded Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_short.display = function(value)
  return "Traded Volume Short: "..value
end

-- Dissect: Traded Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_short.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_short.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.traded_volume_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Id: User Id that entered the order

nseindia_nsefo_broadcast_nnfbcast_v9_51.trader_id = {}

-- Size: Trader Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.trader_id.size = 4

-- Parse: Trader Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.trader_id.parse = TvbRange.int

-- Display: Trader Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
nseindia_nsefo_broadcast_nnfbcast_v9_51.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.trader_id.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.trader_id.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status: Trading status of the contract

nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status = {}

-- Size: Trading Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.size = 2

-- Parse: Trading Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.parse = TvbRange.int

-- Display: Trading Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.labels = {
  [1] = "Trading Status: Preopen (1)",
  [2] = "Trading Status: Open (2)",
  [3] = "Trading Status: Suspended (3)",
  [4] = "Trading Status: Preopen Extended (4)",
  [6] = "Trading Status: Price Discovery (6)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Code: Type of broadcast message

nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code = {}

-- Size: Transaction Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.size = 2

-- Parse: Transaction Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.parse = TvbRange.int

-- Display: Transaction Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.labels = {
  [6501] = "Transaction Code: Broadcast Journal Vct Message (6501)",
  [6532] = "Transaction Code: Broadcast Journal Vct Message (6532)",
  [6013] = "Transaction Code: Security Open Price Message (6013)",
  [7305] = "Transaction Code: Security Master Change Message (7305)",
  [7340] = "Transaction Code: Security Master Change Message (7340)",
  [7324] = "Transaction Code: Instrument Master Change Message (7324)",
  [7306] = "Transaction Code: Participant Master Change Message (7306)",
  [7320] = "Transaction Code: Security Status Change Message (7320)",
  [7210] = "Transaction Code: Security Status Change Message (7210)",
  [7200] = "Transaction Code: Market By Order And Market By Price Message (7200)",
  [7208] = "Transaction Code: Only Market By Price Message (7208)",
  [17208] = "Transaction Code: Enhanced Only Market By Price Message (17208)",
  [7202] = "Transaction Code: Ticker And Market Index Message (7202)",
  [17202] = "Transaction Code: Enhanced Ticker And Market Index Message (17202)",
  [7201] = "Transaction Code: Market Watch Round Robin Message (7201)",
  [17201] = "Transaction Code: Enhanced Market Watch Round Robin Message (17201)",
  [7207] = "Transaction Code: Indices Message (7207)",
  [7203] = "Transaction Code: Industry Index Update Message (7203)",
  [7211] = "Transaction Code: Spread Market By Price Delta Message (7211)",
  [17211] = "Transaction Code: Enhanced Spread Market By Price Delta Message (17211)",
  [7130] = "Transaction Code: Asset Open Interest Message (7130)",
  [17130] = "Transaction Code: Enhanced Asset Open Interest Message (17130)",
  [7220] = "Transaction Code: Limit Price Protection Range Message (7220)",
  [7338] = "Transaction Code: Cas Reference Price Message (7338)",
  [9010] = "Transaction Code: Turnover Exceeded Message (9010)",
  [9011] = "Transaction Code: Turnover Exceeded Message (9011)",
  [6511] = "Transaction Code: Market Status Message (6511)",
  [6521] = "Transaction Code: Market Status Message (6521)",
  [6522] = "Transaction Code: Market Status Message (6522)",
  [6531] = "Transaction Code: Market Status Message (6531)",
  [6571] = "Transaction Code: Market Status Message (6571)",
  [6541] = "Transaction Code: Circuit Check Message (6541)",
  [7309] = "Transaction Code: Spread Combination Master Change Message (7309)",
  [7341] = "Transaction Code: Spread Combination Master Change Message (7341)",
  [7206] = "Transaction Code: System Information Broadcast Message (7206)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.labels[value] or "Transaction Code: Unknown("..value..")"
end

-- Dissect: Transaction Code
nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.transaction_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Update Portfolio: Whether the portfolio is to be updated

nseindia_nsefo_broadcast_nnfbcast_v9_51.update_portfolio = {}

-- Size: Update Portfolio
nseindia_nsefo_broadcast_nnfbcast_v9_51.update_portfolio.size = 1

-- Parse: Update Portfolio
nseindia_nsefo_broadcast_nnfbcast_v9_51.update_portfolio.parse = TvbRange.string

-- Display: Update Portfolio
nseindia_nsefo_broadcast_nnfbcast_v9_51.update_portfolio.display = function(value)
  return "Update Portfolio: "..value
end

-- Dissect: Update Portfolio
nseindia_nsefo_broadcast_nnfbcast_v9_51.update_portfolio.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.update_portfolio.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.update_portfolio.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.update_portfolio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.update_portfolio, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Vol Trd Today Excd Indc: Whether the traded volume exceeded the field width

nseindia_nsefo_broadcast_nnfbcast_v9_51.vol_trd_today_excd_indc = {}

-- Size: Vol Trd Today Excd Indc
nseindia_nsefo_broadcast_nnfbcast_v9_51.vol_trd_today_excd_indc.size = 1

-- Parse: Vol Trd Today Excd Indc
nseindia_nsefo_broadcast_nnfbcast_v9_51.vol_trd_today_excd_indc.parse = TvbRange.string

-- Display: Vol Trd Today Excd Indc
nseindia_nsefo_broadcast_nnfbcast_v9_51.vol_trd_today_excd_indc.display = function(value)
  return "Vol Trd Today Excd Indc: "..value
end

-- Dissect: Vol Trd Today Excd Indc
nseindia_nsefo_broadcast_nnfbcast_v9_51.vol_trd_today_excd_indc.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.vol_trd_today_excd_indc.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.vol_trd_today_excd_indc.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.vol_trd_today_excd_indc.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.vol_trd_today_excd_indc, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Freeze Percent: Volume freeze percentage

nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_freeze_percent = {}

-- Size: Volume Freeze Percent
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_freeze_percent.size = 2

-- Parse: Volume Freeze Percent
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_freeze_percent.parse = TvbRange.int

-- Display: Volume Freeze Percent
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_freeze_percent.display = function(value)
  return "Volume Freeze Percent: "..value
end

-- Dissect: Volume Freeze Percent
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_freeze_percent.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_freeze_percent.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_freeze_percent.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_freeze_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.volume_freeze_percent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Long: Quantity at this level

nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long = {}

-- Size: Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.size = 8

-- Parse: Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.parse = TvbRange.int64

-- Display: Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.display = function(value)
  return "Volume Long: "..value
end

-- Dissect: Volume Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.volume_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Short: Quantity at this level

nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short = {}

-- Size: Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.size = 4

-- Parse: Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.parse = TvbRange.int

-- Display: Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.display = function(value)
  return "Volume Short: "..value
end

-- Dissect: Volume Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.volume_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Traded Today Long: Quantity traded today

nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_long = {}

-- Size: Volume Traded Today Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_long.size = 8

-- Parse: Volume Traded Today Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_long.parse = TvbRange.int64

-- Display: Volume Traded Today Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_long.display = function(value)
  return "Volume Traded Today Long: "..value
end

-- Dissect: Volume Traded Today Long
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_long.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_long.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.volume_traded_today_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Traded Today Short: Quantity traded today

nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short = {}

-- Size: Volume Traded Today Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.size = 4

-- Parse: Volume Traded Today Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.parse = TvbRange.uint

-- Display: Volume Traded Today Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.display = function(value)
  return "Volume Traded Today Short: "..value
end

-- Dissect: Volume Traded Today Short
nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.volume_traded_today_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Warning Percent: Warning percentage

nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_percent = {}

-- Size: Warning Percent
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_percent.size = 2

-- Parse: Warning Percent
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_percent.parse = TvbRange.int

-- Display: Warning Percent
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_percent.display = function(value)
  return "Warning Percent: "..value
end

-- Dissect: Warning Percent
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_percent.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_percent.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_percent.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.warning_percent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Warning Quantity: Quantity above which a warning is raised

nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_quantity = {}

-- Size: Warning Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_quantity.size = 4

-- Parse: Warning Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_quantity.parse = TvbRange.int

-- Display: Warning Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_quantity.display = function(value)
  return "Warning Quantity: "..value
end

-- Dissect: Warning Quantity
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_quantity.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.warning_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Warning Type: Type of warning raised

nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type = {}

-- Size: Warning Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.size = 2

-- Parse: Warning Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.parse = TvbRange.int

-- Display: Warning Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.labels = {
  [1] = "Warning Type: Turnover Limit About To Exceed (1)",
  [2] = "Warning Type: Turnover Limit Exceeded (2)",
}

nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.display = function(value)
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.labels[value] or "Warning Type: Unknown("..value..")"
end

-- Dissect: Warning Type
nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.warning_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yearly High: Highest value of the year

nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_high = {}

-- Size: Yearly High
nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_high.size = 4

-- Parse: Yearly High
nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_high.parse = TvbRange.int

-- Display: Yearly High
nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_high.display = function(value)
  return "Yearly High: "..value
end

-- Dissect: Yearly High
nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_high.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_high.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_high.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.yearly_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yearly Low: Lowest value of the year

nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_low = {}

-- Size: Yearly Low
nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_low.size = 4

-- Parse: Yearly Low
nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_low.parse = TvbRange.int

-- Display: Yearly Low
nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_low.display = function(value)
  return "Yearly Low: "..value
end

-- Dissect: Yearly Low
nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_low.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_low.size
  local range = buffer(offset, length)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_low.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.yearly_low, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect NseIndia NseFo Broadcast NnfBcast 9.51
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- St Stock Eligible Indicators: Order attributes the security is eligible for

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators = {}

-- Size: St Stock Eligible Indicators
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.size = 2

-- Parse: St Stock Eligible Indicators
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.parse = TvbRange.uint

-- Display: St Stock Eligible Indicators
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Books Merged flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Books Merged"
  end
  -- Is Minimum Fill flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Minimum Fill"
  end
  -- Is Eligible Aon flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Eligible Aon"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Stock Eligible Indicators
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.bits = function(range, value, packet, parent)

  -- Reserved 113: 13 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_113, range, value)

  -- Books Merged: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.books_merged, range, value)

  -- Minimum Fill: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.minimum_fill, range, value)

  -- Eligible Aon: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.eligible_aon, range, value)
end

-- Dissect: St Stock Eligible Indicators
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.size
  local range = buffer(offset, size)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_stock_eligible_indicators, range, display)

  if show.structs then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- St Pl Market Status: ST_PL_MARKET_STATUS

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_pl_market_status = {}

-- Size: St Pl Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_pl_market_status.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.size

-- Display: St Pl Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_pl_market_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Pl Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_pl_market_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pl Market Status Normal: SHORT
  index, pl_market_status_normal = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_normal.dissect(buffer, index, packet, parent)

  -- Pl Market Status Oddlot: SHORT
  index, pl_market_status_oddlot = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_oddlot.dissect(buffer, index, packet, parent)

  -- Pl Market Status Spot: SHORT
  index, pl_market_status_spot = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_spot.dissect(buffer, index, packet, parent)

  -- Pl Market Status Auction: SHORT
  index, pl_market_status_auction = nseindia_nsefo_broadcast_nnfbcast_v9_51.pl_market_status_auction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Pl Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_pl_market_status.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_pl_market_status, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_pl_market_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_pl_market_status.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_pl_market_status.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Ex Market Status: ST_EX_MARKET_STATUS

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ex_market_status = {}

-- Size: St Ex Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ex_market_status.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.size

-- Display: St Ex Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ex_market_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Ex Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ex_market_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ex Market Status Normal: SHORT
  index, ex_market_status_normal = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_normal.dissect(buffer, index, packet, parent)

  -- Ex Market Status Oddlot: SHORT
  index, ex_market_status_oddlot = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_oddlot.dissect(buffer, index, packet, parent)

  -- Ex Market Status Spot: SHORT
  index, ex_market_status_spot = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_spot.dissect(buffer, index, packet, parent)

  -- Ex Market Status Auction: SHORT
  index, ex_market_status_auction = nseindia_nsefo_broadcast_nnfbcast_v9_51.ex_market_status_auction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Ex Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ex_market_status.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_ex_market_status, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ex_market_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ex_market_status.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ex_market_status.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Market Status: ST_MARKET_STATUS

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_status = {}

-- Size: St Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_status.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.size

-- Display: St Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Status Normal: SHORT
  index, market_status_normal = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_normal.dissect(buffer, index, packet, parent)

  -- Market Status Oddlot: SHORT
  index, market_status_oddlot = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_oddlot.dissect(buffer, index, packet, parent)

  -- Market Status Spot: SHORT
  index, market_status_spot = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_spot.dissect(buffer, index, packet, parent)

  -- Market Status Auction: SHORT
  index, market_status_auction = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_auction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Market Status
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_status.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_market_status, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_status.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_status.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Information Broadcast Message: Broadcast when a global operating parameter or the status
-- of a market changes

nseindia_nsefo_broadcast_nnfbcast_v9_51.system_information_broadcast_message = {}

-- Size: System Information Broadcast Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.system_information_broadcast_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_status.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ex_market_status.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_pl_market_status.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.update_portfolio.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.market_index.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_normal.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_spot.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_auction.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.competitor_period.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.solicitor_period.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_percent.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_freeze_percent.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.snap_quote_time.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.maximum_gtc_days.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.disclosed_quantity_percent_allowed.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.risk_free_interest_rate.size

-- Display: System Information Broadcast Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.system_information_broadcast_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Information Broadcast Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.system_information_broadcast_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- St Market Status: Struct of 4 fields
  index, st_market_status = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_status.dissect(buffer, index, packet, parent)

  -- St Ex Market Status: Struct of 4 fields
  index, st_ex_market_status = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ex_market_status.dissect(buffer, index, packet, parent)

  -- St Pl Market Status: Struct of 4 fields
  index, st_pl_market_status = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_pl_market_status.dissect(buffer, index, packet, parent)

  -- Update Portfolio: CHAR
  index, update_portfolio = nseindia_nsefo_broadcast_nnfbcast_v9_51.update_portfolio.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size
  end

  -- Market Index: LONG
  index, market_index = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_index.dissect(buffer, index, packet, parent)

  -- Default Settlement Period Normal: SHORT
  index, default_settlement_period_normal = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_normal.dissect(buffer, index, packet, parent)

  -- Default Settlement Period Spot: SHORT
  index, default_settlement_period_spot = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_spot.dissect(buffer, index, packet, parent)

  -- Default Settlement Period Auction: SHORT
  index, default_settlement_period_auction = nseindia_nsefo_broadcast_nnfbcast_v9_51.default_settlement_period_auction.dissect(buffer, index, packet, parent)

  -- Competitor Period: SHORT
  index, competitor_period = nseindia_nsefo_broadcast_nnfbcast_v9_51.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nseindia_nsefo_broadcast_nnfbcast_v9_51.solicitor_period.dissect(buffer, index, packet, parent)

  -- Warning Percent: SHORT
  index, warning_percent = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_percent.dissect(buffer, index, packet, parent)

  -- Volume Freeze Percent: SHORT
  index, volume_freeze_percent = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_freeze_percent.dissect(buffer, index, packet, parent)

  -- Snap Quote Time: SHORT
  index, snap_quote_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.snap_quote_time.dissect(buffer, index, packet, parent)

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.size
  end

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.dissect(buffer, index, packet, parent)

  -- Maximum Gtc Days: SHORT
  index, maximum_gtc_days = nseindia_nsefo_broadcast_nnfbcast_v9_51.maximum_gtc_days.dissect(buffer, index, packet, parent)

  -- St Stock Eligible Indicators: Struct of 4 fields
  index, st_stock_eligible_indicators = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_stock_eligible_indicators.dissect(buffer, index, packet, parent)

  -- Disclosed Quantity Percent Allowed: SHORT
  index, disclosed_quantity_percent_allowed = nseindia_nsefo_broadcast_nnfbcast_v9_51.disclosed_quantity_percent_allowed.dissect(buffer, index, packet, parent)

  -- Risk Free Interest Rate: LONG
  index, risk_free_interest_rate = nseindia_nsefo_broadcast_nnfbcast_v9_51.risk_free_interest_rate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Information Broadcast Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.system_information_broadcast_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.system_information_broadcast_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.system_information_broadcast_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.system_information_broadcast_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.system_information_broadcast_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Spd Eligibility: Whether the spread combination is allowed to trade

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility = {}

-- Size: St Spd Eligibility
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.size = 1

-- Parse: St Spd Eligibility
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.parse = TvbRange.le_uint

-- Display: St Spd Eligibility
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Eligibility flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Eligibility"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Spd Eligibility
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.bits = function(range, value, packet, parent)

  -- Reserved 17: 7 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_17, range, value)

  -- Eligibility: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.eligibility, range, value)
end

-- Dissect: St Spd Eligibility
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.size
  local range = buffer(offset, size)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_spd_eligibility, range, display)

  if show.structs then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Sec Info 2

nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_2 = {}

-- Size: Sec Info 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_2.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.series.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.size

-- Display: Sec Info 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_2.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sec Info 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_2.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Name: CHAR
  index, instrument_name = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nseindia_nsefo_broadcast_nnfbcast_v9_51.series.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.dissect(buffer, index, packet, parent)

  -- Ca Level: SHORT
  index, ca_level = nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sec Info 2
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_2.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sec_info_2, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_2.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_2.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_2.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sec Info 1

nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_1 = {}

-- Size: Sec Info 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_1.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.series.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.size

-- Display: Sec Info 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_1.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sec Info 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_1.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Name: CHAR
  index, instrument_name = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nseindia_nsefo_broadcast_nnfbcast_v9_51.series.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.dissect(buffer, index, packet, parent)

  -- Ca Level: SHORT
  index, ca_level = nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sec Info 1
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_1.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sec_info_1, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_1.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_1.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_1.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Spread Combination Master Change Message: Broadcasts a change to the spread combination master,
-- and periodically the combinations changed during the day

nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_combination_master_change_message = {}

-- Size: Spread Combination Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_combination_master_change_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_1.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_2.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_diff_range.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_diff_range.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.op_low_price_diff_range.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.op_high_price_diff_range.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1.size

-- Display: Spread Combination Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_combination_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Combination Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_combination_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token 1: LONG
  index, token_1 = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.dissect(buffer, index, packet, parent)

  -- Token 2: LONG
  index, token_2 = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.dissect(buffer, index, packet, parent)

  -- Sec Info 1: Struct of 7 fields
  index, sec_info_1 = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_1.dissect(buffer, index, packet, parent)

  -- Sec Info 2: Struct of 7 fields
  index, sec_info_2 = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info_2.dissect(buffer, index, packet, parent)

  -- Reference Price: LONG
  index, reference_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.dissect(buffer, index, packet, parent)

  -- Day Low Price Diff Range: LONG
  index, day_low_price_diff_range = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_diff_range.dissect(buffer, index, packet, parent)

  -- Day High Price Diff Range: LONG
  index, day_high_price_diff_range = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_diff_range.dissect(buffer, index, packet, parent)

  -- Op Low Price Diff Range: LONG
  index, op_low_price_diff_range = nseindia_nsefo_broadcast_nnfbcast_v9_51.op_low_price_diff_range.dissect(buffer, index, packet, parent)

  -- Op High Price Diff Range: LONG
  index, op_high_price_diff_range = nseindia_nsefo_broadcast_nnfbcast_v9_51.op_high_price_diff_range.dissect(buffer, index, packet, parent)

  -- St Spd Eligibility: Struct of 2 fields
  index, st_spd_eligibility = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_spd_eligibility.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size
  end

  -- Delete Flag: CHAR
  index, delete_flag = nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.second_reserved_1.size
  end

  return index
end

-- Dissect: Spread Combination Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_combination_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.spread_combination_master_change_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_combination_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_combination_master_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_combination_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Circuit Check Message: Pulse sent when there has been no data on the broadcast circuit for a
-- stipulated period

nseindia_nsefo_broadcast_nnfbcast_v9_51.circuit_check_message = {}

-- Display: Circuit Check Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.circuit_check_message.display = function(packet, parent, length)
  return "Circuit Check Message"
end


-- Dissect: Circuit Check Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.circuit_check_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.circuit_check_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- St Bcast Destination: Destinations the broadcast is intended for

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination = {}

-- Size: St Bcast Destination
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.size = 2

-- Parse: St Bcast Destination
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.parse = TvbRange.uint

-- Display: St Bcast Destination
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Journalling Required flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Journalling Required"
  end
  -- Is Tandem flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Tandem"
  end
  -- Is Control Work Station flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Control Work Station"
  end
  -- Is Trader Work Station flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Trader Work Station"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Bcast Destination
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.bits = function(range, value, packet, parent)

  -- Reserved 112: 12 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_112, range, value)

  -- Journalling Required: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.journalling_required, range, value)

  -- Tandem: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.tandem, range, value)

  -- Control Work Station: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.control_work_station, range, value)

  -- Trader Work Station: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.trader_work_station, range, value)
end

-- Dissect: St Bcast Destination
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.size
  local range = buffer(offset, size)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_bcast_destination, range, display)

  if show.structs then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Sec Info: SEC_INFO

nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info = {}

-- Size: Sec Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.series.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.size

-- Display: Sec Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sec Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Name: CHAR
  index, instrument_name = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nseindia_nsefo_broadcast_nnfbcast_v9_51.series.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.dissect(buffer, index, packet, parent)

  -- Ca Level: SHORT
  index, ca_level = nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sec Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sec_info, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Status Body

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_body = {}

-- Size: Market Status Body
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_body.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message.size

-- Display: Market Status Body
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Status Body
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 7 fields
  index, sec_info = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.dissect(buffer, index, packet, parent)

  -- St Bcast Destination: Struct of 5 fields
  index, st_bcast_destination = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Status Body
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_body, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Status Message: Broadcast when a market opens, closes, enters post close, pre opens or
-- ends pre open. Transaction Code names which

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message = {}

-- Size: Market Status Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_body.size

-- Display: Market Status Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Status Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Status Body: Struct of 6 fields
  index, market_status_body = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Status Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_status_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Turnover Limit Exceeded Body

nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_limit_exceeded_body = {}

-- Size: Turnover Limit Exceeded Body
nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_limit_exceeded_body.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_code.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.counter_broker_code.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_number.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_volume.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.final.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.size

-- Display: Turnover Limit Exceeded Body
nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_limit_exceeded_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Turnover Limit Exceeded Body
nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_limit_exceeded_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Code: CHAR
  index, broker_code = nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_code.dissect(buffer, index, packet, parent)

  -- Counter Broker Code: CHAR
  index, counter_broker_code = nseindia_nsefo_broadcast_nnfbcast_v9_51.counter_broker_code.dissect(buffer, index, packet, parent)

  -- Warning Type: SHORT
  index, warning_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_type.dissect(buffer, index, packet, parent)

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Instrument Name: CHAR
  index, instrument_name = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.option_type.dissect(buffer, index, packet, parent)

  -- Ca Level: SHORT
  index, ca_level = nseindia_nsefo_broadcast_nnfbcast_v9_51.ca_level.dissect(buffer, index, packet, parent)

  -- Trade Number: LONG
  index, trade_number = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Price: LONG
  index, trade_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: LONG
  index, trade_volume = nseindia_nsefo_broadcast_nnfbcast_v9_51.trade_volume.dissect(buffer, index, packet, parent)

  -- Final: CHAR
  index, final = nseindia_nsefo_broadcast_nnfbcast_v9_51.final.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.size
  end

  return index
end

-- Dissect: Turnover Limit Exceeded Body
nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_limit_exceeded_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.turnover_limit_exceeded_body, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_limit_exceeded_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_limit_exceeded_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_limit_exceeded_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Turnover Exceeded Message: Broadcast when a broker's turnover limit is exceeded or the broker is
-- reactivated

nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_exceeded_message = {}

-- Size: Turnover Exceeded Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_exceeded_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_limit_exceeded_body.size

-- Display: Turnover Exceeded Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_exceeded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Turnover Exceeded Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_exceeded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Turnover Limit Exceeded Body: Struct of 15 fields
  index, turnover_limit_exceeded_body = nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_limit_exceeded_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Turnover Exceeded Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_exceeded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.turnover_exceeded_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_exceeded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_exceeded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_exceeded_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Token And Ref Price: TOKEN_AND_REF_PRICE

nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_ref_price = {}

-- Size: Token And Ref Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_ref_price.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.size

-- Display: Token And Ref Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_ref_price.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Token And Ref Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_ref_price.fields = function(buffer, offset, packet, parent, token_and_ref_price_index)
  local index = offset

  -- Implicit Token And Ref Price Index
  if token_and_ref_price_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_and_ref_price_index, token_and_ref_price_index)
    tree.set_generated(iteration)
  end

  -- Sec Info: Struct of 7 fields
  index, sec_info = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.dissect(buffer, index, packet, parent)

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Reference Price: LONG
  index, reference_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.reference_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Token And Ref Price
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_ref_price.dissect = function(buffer, offset, packet, parent, token_and_ref_price_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_and_ref_price, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_ref_price.fields(buffer, offset, packet, parent, token_and_ref_price_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_ref_price.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_ref_price.fields(buffer, offset, packet, parent, token_and_ref_price_index)
  end
end

-----------------------------------------------------------------------
-- Cas Reference Price Message: Broadcasts the call auction reference price for a set of contracts

nseindia_nsefo_broadcast_nnfbcast_v9_51.cas_reference_price_message = {}

-- Size: Cas Reference Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.cas_reference_price_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.size + 
  10 * nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_ref_price.size

-- Display: Cas Reference Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.cas_reference_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cas Reference Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.cas_reference_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Token And Ref Price
  for token_and_ref_price_index = 1, 10 do
    index, token_and_ref_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_ref_price.dissect(buffer, index, packet, parent, token_and_ref_price_index)
  end

  return index
end

-- Dissect: Cas Reference Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.cas_reference_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.cas_reference_price_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.cas_reference_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.cas_reference_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.cas_reference_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Limit Price Protection Range Detail: LIMIT_PRICE_PROTECTION_RANGE_DETAIL

nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_detail = {}

-- Size: Limit Price Protection Range Detail
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_detail.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token_number.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.size

-- Display: Limit Price Protection Range Detail
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_detail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Price Protection Range Detail
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_detail.fields = function(buffer, offset, packet, parent, limit_price_protection_range_detail_index)
  local index = offset

  -- Implicit Limit Price Protection Range Detail Index
  if limit_price_protection_range_detail_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.limit_price_protection_range_detail_index, limit_price_protection_range_detail_index)
    tree.set_generated(iteration)
  end

  -- Token Number: LONG
  index, token_number = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_number.dissect(buffer, index, packet, parent)

  -- High Exec Band: LONG
  index, high_exec_band = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_exec_band.dissect(buffer, index, packet, parent)

  -- Low Exec Band: LONG
  index, low_exec_band = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_exec_band.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Limit Price Protection Range Detail
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_detail.dissect = function(buffer, offset, packet, parent, limit_price_protection_range_detail_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.limit_price_protection_range_detail, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_detail.fields(buffer, offset, packet, parent, limit_price_protection_range_detail_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_detail.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_detail.fields(buffer, offset, packet, parent, limit_price_protection_range_detail_index)
  end
end

-----------------------------------------------------------------------
-- Limit Price Protection Range Data: LIMIT_PRICE_PROTECTION_RANGE_DATA

nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_data = {}

-- Size: Limit Price Protection Range Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_data.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.msg_count.size + 
  25 * nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_detail.size

-- Display: Limit Price Protection Range Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Price Protection Range Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Msg Count: LONG
  index, msg_count = nseindia_nsefo_broadcast_nnfbcast_v9_51.msg_count.dissect(buffer, index, packet, parent)

  -- Array Of: Limit Price Protection Range Detail
  for limit_price_protection_range_detail_index = 1, 25 do
    index, limit_price_protection_range_detail = nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_detail.dissect(buffer, index, packet, parent, limit_price_protection_range_detail_index)
  end

  return index
end

-- Dissect: Limit Price Protection Range Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.limit_price_protection_range_data, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Limit Price Protection Range Message: Broadcasts the execution price bands for a set of contracts

nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_message = {}

-- Size: Limit Price Protection Range Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_data.size

-- Display: Limit Price Protection Range Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Limit Price Protection Range Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Limit Price Protection Range Data: Struct of 2 fields
  index, limit_price_protection_range_data = nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Limit Price Protection Range Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.limit_price_protection_range_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Enhncd Open Interest: ENHNCD_OPEN_INTEREST

nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_open_interest = {}

-- Size: Enhncd Open Interest
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_open_interest.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_long.size

-- Display: Enhncd Open Interest
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_open_interest.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhncd Open Interest
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_open_interest.fields = function(buffer, offset, packet, parent, enhncd_open_interest_index)
  local index = offset

  -- Implicit Enhncd Open Interest Index
  if enhncd_open_interest_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_open_interest_index, enhncd_open_interest_index)
    tree.set_generated(iteration)
  end

  -- Token No: LONG
  index, token_no = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Current Oi Long: LONG LONG
  index, current_oi_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhncd Open Interest
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_open_interest.dissect = function(buffer, offset, packet, parent, enhncd_open_interest_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_open_interest, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_open_interest.fields(buffer, offset, packet, parent, enhncd_open_interest_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_open_interest.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_open_interest.fields(buffer, offset, packet, parent, enhncd_open_interest_index)
  end
end

-----------------------------------------------------------------------
-- Enhanced Asset Open Interest Message: Broadcasts the open interest of each asset with a wider
-- field

nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_asset_open_interest_message = {}

-- Size: Enhanced Asset Open Interest Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_asset_open_interest_message.size =
  35 * nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_open_interest.size

-- Display: Enhanced Asset Open Interest Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_asset_open_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhanced Asset Open Interest Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_asset_open_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Array Of: Enhncd Open Interest
  for enhncd_open_interest_index = 1, 35 do
    index, enhncd_open_interest = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_open_interest.dissect(buffer, index, packet, parent, enhncd_open_interest_index)
  end

  return index
end

-- Dissect: Enhanced Asset Open Interest Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_asset_open_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhanced_asset_open_interest_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_asset_open_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_asset_open_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_asset_open_interest_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Asset Open Interest: ASSET_OPEN_INTEREST

nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest = {}

-- Size: Asset Open Interest
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_short.size

-- Display: Asset Open Interest
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Asset Open Interest
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest.fields = function(buffer, offset, packet, parent, asset_open_interest_index)
  local index = offset

  -- Implicit Asset Open Interest Index
  if asset_open_interest_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_open_interest_index, asset_open_interest_index)
    tree.set_generated(iteration)
  end

  -- Token No: LONG
  index, token_no = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Current Oi Short: UNSIGNED LONG
  index, current_oi_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.current_oi_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Asset Open Interest
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest.dissect = function(buffer, offset, packet, parent, asset_open_interest_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_open_interest, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest.fields(buffer, offset, packet, parent, asset_open_interest_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest.fields(buffer, offset, packet, parent, asset_open_interest_index)
  end
end

-----------------------------------------------------------------------
-- Asset Open Interest Message: Broadcasts the open interest of each asset

nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest_message = {}

-- Size: Asset Open Interest Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest_message.size =
  58 * nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest.size

-- Display: Asset Open Interest Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Asset Open Interest Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Array Of: Asset Open Interest
  for asset_open_interest_index = 1, 58 do
    index, asset_open_interest = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest.dissect(buffer, index, packet, parent, asset_open_interest_index)
  end

  return index
end

-- Dissect: Asset Open Interest Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.asset_open_interest_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Total Order Volume

nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume = {}

-- Size: Total Order Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_buy.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_sell.size

-- Display: Total Order Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Total Order Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Total Order Volume Buy: DOUBLE
  index, total_order_volume_buy = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_buy.dissect(buffer, index, packet, parent)

  -- Total Order Volume Sell: DOUBLE
  index, total_order_volume_sell = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume_sell.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Total Order Volume
nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.total_order_volume, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Enhncd Mbp Sells: Enhncd_MbpSells

nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_sells = {}

-- Size: Enhncd Mbp Sells
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_sells.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.price.size

-- Display: Enhncd Mbp Sells
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_sells.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhncd Mbp Sells
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_sells.fields = function(buffer, offset, packet, parent, enhncd_mbp_sells_index)
  local index = offset

  -- Implicit Enhncd Mbp Sells Index
  if enhncd_mbp_sells_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_sells_index, enhncd_mbp_sells_index)
    tree.set_generated(iteration)
  end

  -- No Orders: SHORT
  index, no_orders = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.dissect(buffer, index, packet, parent)

  -- Volume Long: LONG LONG
  index, volume_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhncd Mbp Sells
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_sells.dissect = function(buffer, offset, packet, parent, enhncd_mbp_sells_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_sells, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_sells.fields(buffer, offset, packet, parent, enhncd_mbp_sells_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_sells.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_sells.fields(buffer, offset, packet, parent, enhncd_mbp_sells_index)
  end
end

-----------------------------------------------------------------------
-- Enhncd Mbp Buys: Enhncd_MbpBuys

nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_buys = {}

-- Size: Enhncd Mbp Buys
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_buys.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.price.size

-- Display: Enhncd Mbp Buys
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_buys.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhncd Mbp Buys
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_buys.fields = function(buffer, offset, packet, parent, enhncd_mbp_buys_index)
  local index = offset

  -- Implicit Enhncd Mbp Buys Index
  if enhncd_mbp_buys_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_buys_index, enhncd_mbp_buys_index)
    tree.set_generated(iteration)
  end

  -- No Orders: SHORT
  index, no_orders = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.dissect(buffer, index, packet, parent)

  -- Volume Long: LONG LONG
  index, volume_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_long.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhncd Mbp Buys
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_buys.dissect = function(buffer, offset, packet, parent, enhncd_mbp_buys_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_buys, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_buys.fields(buffer, offset, packet, parent, enhncd_mbp_buys_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_buys.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_buys.fields(buffer, offset, packet, parent, enhncd_mbp_buys_index)
  end
end

-----------------------------------------------------------------------
-- Enhanced Spread Market By Price Delta Message: Broadcasts the spread book with wider volume
-- fields

nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_spread_market_by_price_delta_message = {}

-- Size: Enhanced Spread Market By Price Delta Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_spread_market_by_price_delta_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_active_time.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.size + 
  5 * nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_buys.size + 
  5 * nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_sells.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_update_time.size

-- Display: Enhanced Spread Market By Price Delta Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_spread_market_by_price_delta_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhanced Spread Market By Price Delta Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_spread_market_by_price_delta_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token 1: LONG
  index, token_1 = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.dissect(buffer, index, packet, parent)

  -- Token 2: LONG
  index, token_2 = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.dissect(buffer, index, packet, parent)

  -- Mbp Buy: SHORT
  index, mbp_buy = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.dissect(buffer, index, packet, parent)

  -- Mbp Sell: SHORT
  index, mbp_sell = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.dissect(buffer, index, packet, parent)

  -- Last Active Time: LONG
  index, last_active_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_active_time.dissect(buffer, index, packet, parent)

  -- Traded Volume Long: LONG LONG
  index, traded_volume_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_long.dissect(buffer, index, packet, parent)

  -- Total Traded Value: DOUBLE
  index, total_traded_value = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.dissect(buffer, index, packet, parent)

  -- Array Of: Enhncd Mbp Buys
  for enhncd_mbp_buys_index = 1, 5 do
    index, enhncd_mbp_buys = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_buys.dissect(buffer, index, packet, parent, enhncd_mbp_buys_index)
  end

  -- Array Of: Enhncd Mbp Sells
  for enhncd_mbp_sells_index = 1, 5 do
    index, enhncd_mbp_sells = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_sells.dissect(buffer, index, packet, parent, enhncd_mbp_sells_index)
  end

  -- Total Order Volume: Struct of 2 fields
  index, total_order_volume = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.dissect(buffer, index, packet, parent)

  -- Open Price Difference: LONG
  index, open_price_difference = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.dissect(buffer, index, packet, parent)

  -- Day High Price Difference: LONG
  index, day_high_price_difference = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.dissect(buffer, index, packet, parent)

  -- Day Low Price Difference: LONG
  index, day_low_price_difference = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.dissect(buffer, index, packet, parent)

  -- Last Traded Price Difference: LONG
  index, last_traded_price_difference = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.dissect(buffer, index, packet, parent)

  -- Last Update Time: LONG
  index, last_update_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_update_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhanced Spread Market By Price Delta Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_spread_market_by_price_delta_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhanced_spread_market_by_price_delta_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_spread_market_by_price_delta_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_spread_market_by_price_delta_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_spread_market_by_price_delta_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mbp Sells

nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sells = {}

-- Size: Mbp Sells
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sells.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.price.size

-- Display: Mbp Sells
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sells.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mbp Sells
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sells.fields = function(buffer, offset, packet, parent, mbp_sells_index)
  local index = offset

  -- Implicit Mbp Sells Index
  if mbp_sells_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_sells_index, mbp_sells_index)
    tree.set_generated(iteration)
  end

  -- No Orders: SHORT
  index, no_orders = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.dissect(buffer, index, packet, parent)

  -- Volume Short: LONG
  index, volume_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mbp Sells
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sells.dissect = function(buffer, offset, packet, parent, mbp_sells_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_sells, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sells.fields(buffer, offset, packet, parent, mbp_sells_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sells.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sells.fields(buffer, offset, packet, parent, mbp_sells_index)
  end
end

-----------------------------------------------------------------------
-- Mbp Buys

nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buys = {}

-- Size: Mbp Buys
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buys.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.price.size

-- Display: Mbp Buys
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buys.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mbp Buys
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buys.fields = function(buffer, offset, packet, parent, mbp_buys_index)
  local index = offset

  -- Implicit Mbp Buys Index
  if mbp_buys_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_buys_index, mbp_buys_index)
    tree.set_generated(iteration)
  end

  -- No Orders: SHORT
  index, no_orders = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_orders.dissect(buffer, index, packet, parent)

  -- Volume Short: LONG
  index, volume_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_short.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mbp Buys
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buys.dissect = function(buffer, offset, packet, parent, mbp_buys_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_buys, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buys.fields(buffer, offset, packet, parent, mbp_buys_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buys.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buys.fields(buffer, offset, packet, parent, mbp_buys_index)
  end
end

-----------------------------------------------------------------------
-- Spread Market By Price Delta Message: Broadcasts the price aggregated book of a spread
-- combination

nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_market_by_price_delta_message = {}

-- Size: Spread Market By Price Delta Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_market_by_price_delta_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_active_time.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_short.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.size + 
  5 * nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buys.size + 
  5 * nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sells.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_update_time.size

-- Display: Spread Market By Price Delta Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_market_by_price_delta_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Market By Price Delta Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_market_by_price_delta_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token 1: LONG
  index, token_1 = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_1.dissect(buffer, index, packet, parent)

  -- Token 2: LONG
  index, token_2 = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_2.dissect(buffer, index, packet, parent)

  -- Mbp Buy: SHORT
  index, mbp_buy = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buy.dissect(buffer, index, packet, parent)

  -- Mbp Sell: SHORT
  index, mbp_sell = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sell.dissect(buffer, index, packet, parent)

  -- Last Active Time: LONG
  index, last_active_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_active_time.dissect(buffer, index, packet, parent)

  -- Traded Volume Short: UNSIGNED LONG
  index, traded_volume_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.traded_volume_short.dissect(buffer, index, packet, parent)

  -- Total Traded Value: DOUBLE
  index, total_traded_value = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_traded_value.dissect(buffer, index, packet, parent)

  -- Array Of: Mbp Buys
  for mbp_buys_index = 1, 5 do
    index, mbp_buys = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_buys.dissect(buffer, index, packet, parent, mbp_buys_index)
  end

  -- Array Of: Mbp Sells
  for mbp_sells_index = 1, 5 do
    index, mbp_sells = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_sells.dissect(buffer, index, packet, parent, mbp_sells_index)
  end

  -- Total Order Volume: Struct of 2 fields
  index, total_order_volume = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_order_volume.dissect(buffer, index, packet, parent)

  -- Open Price Difference: LONG
  index, open_price_difference = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price_difference.dissect(buffer, index, packet, parent)

  -- Day High Price Difference: LONG
  index, day_high_price_difference = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_high_price_difference.dissect(buffer, index, packet, parent)

  -- Day Low Price Difference: LONG
  index, day_low_price_difference = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_low_price_difference.dissect(buffer, index, packet, parent)

  -- Last Traded Price Difference: LONG
  index, last_traded_price_difference = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price_difference.dissect(buffer, index, packet, parent)

  -- Last Update Time: LONG
  index, last_update_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_update_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Market By Price Delta Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_market_by_price_delta_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.spread_market_by_price_delta_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_market_by_price_delta_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_market_by_price_delta_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_market_by_price_delta_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Industry Indices: INDUSTRY_INDICES

nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_indices = {}

-- Size: Industry Indices
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_indices.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_name.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.size

-- Display: Industry Indices
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_indices.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Industry Indices
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_indices.fields = function(buffer, offset, packet, parent, industry_indices_index)
  local index = offset

  -- Implicit Industry Indices Index
  if industry_indices_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.industry_indices_index, industry_indices_index)
    tree.set_generated(iteration)
  end

  -- Industry Name: CHAR
  index, industry_name = nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_name.dissect(buffer, index, packet, parent)

  -- Index Value: LONG
  index, index_value = nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Industry Indices
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_indices.dissect = function(buffer, offset, packet, parent, industry_indices_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.industry_indices, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_indices.fields(buffer, offset, packet, parent, industry_indices_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_indices.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_indices.fields(buffer, offset, packet, parent, industry_indices_index)
  end
end

-----------------------------------------------------------------------
-- Industry Index Update Message: Broadcasts the value of each industry index

nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_index_update_message = {}

-- Size: Industry Index Update Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_index_update_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_recs.size + 
  20 * nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_indices.size

-- Display: Industry Index Update Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_index_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Industry Index Update Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_index_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Recs: SHORT
  index, no_of_recs = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_recs.dissect(buffer, index, packet, parent)

  -- Array Of: Industry Indices
  for industry_indices_index = 1, 20 do
    index, industry_indices = nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_indices.dissect(buffer, index, packet, parent, industry_indices_index)
  end

  return index
end

-- Dissect: Industry Index Update Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_index_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.industry_index_update_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_index_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_index_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_index_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Ms Indices: MS_INDICES

nseindia_nsefo_broadcast_nnfbcast_v9_51.ms_indices = {}

-- Size: Ms Indices
nseindia_nsefo_broadcast_nnfbcast_v9_51.ms_indices.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.index_name.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.high_index_value.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.low_index_value.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_index.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_index.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.percent_change.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_high.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_low.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_upmoves.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_downmoves.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.market_capitalisation.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size

-- Display: Ms Indices
nseindia_nsefo_broadcast_nnfbcast_v9_51.ms_indices.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ms Indices
nseindia_nsefo_broadcast_nnfbcast_v9_51.ms_indices.fields = function(buffer, offset, packet, parent, ms_indices_index)
  local index = offset

  -- Implicit Ms Indices Index
  if ms_indices_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ms_indices_index, ms_indices_index)
    tree.set_generated(iteration)
  end

  -- Index Name: CHAR
  index, index_name = nseindia_nsefo_broadcast_nnfbcast_v9_51.index_name.dissect(buffer, index, packet, parent)

  -- Index Value: LONG
  index, index_value = nseindia_nsefo_broadcast_nnfbcast_v9_51.index_value.dissect(buffer, index, packet, parent)

  -- High Index Value: LONG
  index, high_index_value = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_index_value.dissect(buffer, index, packet, parent)

  -- Low Index Value: LONG
  index, low_index_value = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_index_value.dissect(buffer, index, packet, parent)

  -- Opening Index: LONG
  index, opening_index = nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_index.dissect(buffer, index, packet, parent)

  -- Closing Index: LONG
  index, closing_index = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_index.dissect(buffer, index, packet, parent)

  -- Percent Change: LONG
  index, percent_change = nseindia_nsefo_broadcast_nnfbcast_v9_51.percent_change.dissect(buffer, index, packet, parent)

  -- Yearly High: LONG
  index, yearly_high = nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_high.dissect(buffer, index, packet, parent)

  -- Yearly Low: LONG
  index, yearly_low = nseindia_nsefo_broadcast_nnfbcast_v9_51.yearly_low.dissect(buffer, index, packet, parent)

  -- No Of Upmoves: LONG
  index, no_of_upmoves = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_upmoves.dissect(buffer, index, packet, parent)

  -- No Of Downmoves: LONG
  index, no_of_downmoves = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_downmoves.dissect(buffer, index, packet, parent)

  -- Market Capitalisation: DOUBLE
  index, market_capitalisation = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_capitalisation.dissect(buffer, index, packet, parent)

  -- Net Change Indicator: CHAR
  index, net_change_indicator = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size
  end

  return index
end

-- Dissect: Ms Indices
nseindia_nsefo_broadcast_nnfbcast_v9_51.ms_indices.dissect = function(buffer, offset, packet, parent, ms_indices_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ms_indices, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.ms_indices.fields(buffer, offset, packet, parent, ms_indices_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.ms_indices.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.ms_indices.fields(buffer, offset, packet, parent, ms_indices_index)
  end
end

-----------------------------------------------------------------------
-- Indices Message: Broadcasts the value of each market index

nseindia_nsefo_broadcast_nnfbcast_v9_51.indices_message = {}

-- Size: Indices Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.indices_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.size + 
  6 * nseindia_nsefo_broadcast_nnfbcast_v9_51.ms_indices.size

-- Display: Indices Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.indices_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indices Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.indices_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Ms Indices
  for ms_indices_index = 1, 6 do
    index, ms_indices = nseindia_nsefo_broadcast_nnfbcast_v9_51.ms_indices.dissect(buffer, index, packet, parent, ms_indices_index)
  end

  return index
end

-- Dissect: Indices Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.indices_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.indices_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.indices_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.indices_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.indices_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Indicator: Side and last trade direction indicators

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator = {}

-- Size: St Indicator
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.size = 2

-- Parse: St Indicator
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.parse = TvbRange.uint

-- Display: St Indicator
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Sell flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Sell"
  end
  -- Is Buy flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Buy"
  end
  -- Is Last Trade Less flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Last Trade Less"
  end
  -- Is Last Trade More flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Last Trade More"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Indicator
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.bits = function(range, value, packet, parent)

  -- Reserved 112: 12 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_112, range, value)

  -- Sell: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.sell, range, value)

  -- Buy: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.buy, range, value)

  -- Last Trade Less: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_less, range, value)

  -- Last Trade More: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.last_trade_more, range, value)
end

-- Dissect: St Indicator
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.size
  local range = buffer(offset, size)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_indicator, range, display)

  if show.structs then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- St Mkt Wise Info: ST_MKT_WISE_INFO

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mkt_wise_info = {}

-- Size: St Mkt Wise Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mkt_wise_info.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_short.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_short.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.size

-- Display: St Mkt Wise Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mkt_wise_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Mkt Wise Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mkt_wise_info.fields = function(buffer, offset, packet, parent, st_mkt_wise_info_index)
  local index = offset

  -- Implicit St Mkt Wise Info Index
  if st_mkt_wise_info_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mkt_wise_info_index, st_mkt_wise_info_index)
    tree.set_generated(iteration)
  end

  -- St Indicator: Struct of 5 fields
  index, st_indicator = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.dissect(buffer, index, packet, parent)

  -- Buy Volume Short: LONG
  index, buy_volume_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_short.dissect(buffer, index, packet, parent)

  -- Buy Price: LONG
  index, buy_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.dissect(buffer, index, packet, parent)

  -- Sell Volume Short: LONG
  index, sell_volume_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_short.dissect(buffer, index, packet, parent)

  -- Sell Price: LONG
  index, sell_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.dissect(buffer, index, packet, parent)

  -- Last Trade Price: LONG
  index, last_trade_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Mkt Wise Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mkt_wise_info.dissect = function(buffer, offset, packet, parent, st_mkt_wise_info_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mkt_wise_info, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mkt_wise_info.fields(buffer, offset, packet, parent, st_mkt_wise_info_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mkt_wise_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mkt_wise_info.fields(buffer, offset, packet, parent, st_mkt_wise_info_index)
  end
end

-----------------------------------------------------------------------
-- St Enhncd Market Watch Bcast: ST_ENHNCD_MARKET_WATCH_BCAST

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_market_watch_bcast = {}

-- Size: St Enhncd Market Watch Bcast
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_market_watch_bcast.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  3 * nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mkt_wise_info.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.size

-- Display: St Enhncd Market Watch Bcast
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_market_watch_bcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Enhncd Market Watch Bcast
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_market_watch_bcast.fields = function(buffer, offset, packet, parent, st_enhncd_market_watch_bcast_index)
  local index = offset

  -- Implicit St Enhncd Market Watch Bcast Index
  if st_enhncd_market_watch_bcast_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_market_watch_bcast_index, st_enhncd_market_watch_bcast_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Array Of: St Mkt Wise Info
  for st_mkt_wise_info_index = 1, 3 do
    index, st_mkt_wise_info = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mkt_wise_info.dissect(buffer, index, packet, parent, st_mkt_wise_info_index)
  end

  -- Open Interest Long: LONG LONG
  index, open_interest_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Enhncd Market Watch Bcast
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_market_watch_bcast.dissect = function(buffer, offset, packet, parent, st_enhncd_market_watch_bcast_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_market_watch_bcast, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_market_watch_bcast.fields(buffer, offset, packet, parent, st_enhncd_market_watch_bcast_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_market_watch_bcast.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_market_watch_bcast.fields(buffer, offset, packet, parent, st_enhncd_market_watch_bcast_index)
  end
end

-----------------------------------------------------------------------
-- Enhanced Market Watch Round Robin Message: Broadcasts the market watch for five contracts in
-- rotation

nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_market_watch_round_robin_message = {}

-- Size: Enhanced Market Watch Round Robin Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_market_watch_round_robin_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.size + 
  5 * nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_market_watch_bcast.size

-- Display: Enhanced Market Watch Round Robin Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_market_watch_round_robin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhanced Market Watch Round Robin Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_market_watch_round_robin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Records: SHORT
  index, no_of_records = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: St Enhncd Market Watch Bcast
  for st_enhncd_market_watch_bcast_index = 1, 5 do
    index, st_enhncd_market_watch_bcast = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_market_watch_bcast.dissect(buffer, index, packet, parent, st_enhncd_market_watch_bcast_index)
  end

  return index
end

-- Dissect: Enhanced Market Watch Round Robin Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_market_watch_round_robin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhanced_market_watch_round_robin_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_market_watch_round_robin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_market_watch_round_robin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_market_watch_round_robin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Enhncd Mkt Wise Info: ST_ENHNCD_MKT_WISE_INFO

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_mkt_wise_info = {}

-- Size: St Enhncd Mkt Wise Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_mkt_wise_info.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.size

-- Display: St Enhncd Mkt Wise Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_mkt_wise_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Enhncd Mkt Wise Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_mkt_wise_info.fields = function(buffer, offset, packet, parent, st_enhncd_mkt_wise_info_index)
  local index = offset

  -- Implicit St Enhncd Mkt Wise Info Index
  if st_enhncd_mkt_wise_info_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_mkt_wise_info_index, st_enhncd_mkt_wise_info_index)
    tree.set_generated(iteration)
  end

  -- St Indicator: Struct of 5 fields
  index, st_indicator = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.dissect(buffer, index, packet, parent)

  -- Buy Volume Long: LONG LONG
  index, buy_volume_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_volume_long.dissect(buffer, index, packet, parent)

  -- Buy Price: LONG
  index, buy_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.buy_price.dissect(buffer, index, packet, parent)

  -- Sell Volume Long: LONG LONG
  index, sell_volume_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_volume_long.dissect(buffer, index, packet, parent)

  -- Sell Price: LONG
  index, sell_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.sell_price.dissect(buffer, index, packet, parent)

  -- Last Trade Price: LONG
  index, last_trade_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Enhncd Mkt Wise Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_mkt_wise_info.dissect = function(buffer, offset, packet, parent, st_enhncd_mkt_wise_info_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_mkt_wise_info, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_mkt_wise_info.fields(buffer, offset, packet, parent, st_enhncd_mkt_wise_info_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_mkt_wise_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_mkt_wise_info.fields(buffer, offset, packet, parent, st_enhncd_mkt_wise_info_index)
  end
end

-----------------------------------------------------------------------
-- St Market Watch Bcast: ST_MARKET_WATCH_BCAST

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_watch_bcast = {}

-- Size: St Market Watch Bcast
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_watch_bcast.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  3 * nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_mkt_wise_info.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.size

-- Display: St Market Watch Bcast
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_watch_bcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Market Watch Bcast
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_watch_bcast.fields = function(buffer, offset, packet, parent, st_market_watch_bcast_index)
  local index = offset

  -- Implicit St Market Watch Bcast Index
  if st_market_watch_bcast_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_market_watch_bcast_index, st_market_watch_bcast_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Array Of: St Enhncd Mkt Wise Info
  for st_enhncd_mkt_wise_info_index = 1, 3 do
    index, st_enhncd_mkt_wise_info = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_mkt_wise_info.dissect(buffer, index, packet, parent, st_enhncd_mkt_wise_info_index)
  end

  -- Open Interest Long: LONG LONG
  index, open_interest_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Market Watch Bcast
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_watch_bcast.dissect = function(buffer, offset, packet, parent, st_market_watch_bcast_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_market_watch_bcast, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_watch_bcast.fields(buffer, offset, packet, parent, st_market_watch_bcast_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_watch_bcast.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_watch_bcast.fields(buffer, offset, packet, parent, st_market_watch_bcast_index)
  end
end

-----------------------------------------------------------------------
-- Market Watch Round Robin Message: Broadcasts the market watch for four contracts in rotation

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_watch_round_robin_message = {}

-- Size: Market Watch Round Robin Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_watch_round_robin_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.size + 
  4 * nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_watch_bcast.size

-- Display: Market Watch Round Robin Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_watch_round_robin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Watch Round Robin Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_watch_round_robin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Records: SHORT
  index, no_of_records = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: St Market Watch Bcast
  for st_market_watch_bcast_index = 1, 4 do
    index, st_market_watch_bcast = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_market_watch_bcast.dissect(buffer, index, packet, parent, st_market_watch_bcast_index)
  end

  return index
end

-- Dissect: Market Watch Round Robin Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_watch_round_robin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_watch_round_robin_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_watch_round_robin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_watch_round_robin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.market_watch_round_robin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Enhncd Ticker Index Info: ST_ENHNCD_TICKER_INDEX_INFO

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_ticker_index_info = {}

-- Size: St Enhncd Ticker Index Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_ticker_index_info.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_long.size

-- Display: St Enhncd Ticker Index Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_ticker_index_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Enhncd Ticker Index Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_ticker_index_info.fields = function(buffer, offset, packet, parent, st_enhncd_ticker_index_info_index)
  local index = offset

  -- Implicit St Enhncd Ticker Index Info Index
  if st_enhncd_ticker_index_info_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_ticker_index_info_index, st_enhncd_ticker_index_info_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Volume: LONG
  index, fill_volume = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.dissect(buffer, index, packet, parent)

  -- Open Interest Long: LONG LONG
  index, open_interest_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_long.dissect(buffer, index, packet, parent)

  -- Day Hi Oi Long: LONG LONG
  index, day_hi_oi_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_long.dissect(buffer, index, packet, parent)

  -- Day Lo Oi Long: LONG LONG
  index, day_lo_oi_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Enhncd Ticker Index Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_ticker_index_info.dissect = function(buffer, offset, packet, parent, st_enhncd_ticker_index_info_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_enhncd_ticker_index_info, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_ticker_index_info.fields(buffer, offset, packet, parent, st_enhncd_ticker_index_info_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_ticker_index_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_ticker_index_info.fields(buffer, offset, packet, parent, st_enhncd_ticker_index_info_index)
  end
end

-----------------------------------------------------------------------
-- Enhanced Ticker And Market Index Message: Broadcasts the ticker with wider open interest fields

nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_ticker_and_market_index_message = {}

-- Size: Enhanced Ticker And Market Index Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_ticker_and_market_index_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.size + 
  12 * nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_ticker_index_info.size

-- Display: Enhanced Ticker And Market Index Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_ticker_and_market_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhanced Ticker And Market Index Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_ticker_and_market_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: St Enhncd Ticker Index Info
  for st_enhncd_ticker_index_info_index = 1, 12 do
    index, st_enhncd_ticker_index_info = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_enhncd_ticker_index_info.dissect(buffer, index, packet, parent, st_enhncd_ticker_index_info_index)
  end

  return index
end

-- Dissect: Enhanced Ticker And Market Index Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_ticker_and_market_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhanced_ticker_and_market_index_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_ticker_and_market_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_ticker_and_market_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_ticker_and_market_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Ticker Index Info: ST_TICKER_INDEX_INFO

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ticker_index_info = {}

-- Size: St Ticker Index Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ticker_index_info.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_short.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_short.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_short.size

-- Display: St Ticker Index Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ticker_index_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Ticker Index Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ticker_index_info.fields = function(buffer, offset, packet, parent, st_ticker_index_info_index)
  local index = offset

  -- Implicit St Ticker Index Info Index
  if st_ticker_index_info_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_ticker_index_info_index, st_ticker_index_info_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_type.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Volume: LONG
  index, fill_volume = nseindia_nsefo_broadcast_nnfbcast_v9_51.fill_volume.dissect(buffer, index, packet, parent)

  -- Open Interest Short: UNSIGNED LONG
  index, open_interest_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_interest_short.dissect(buffer, index, packet, parent)

  -- Day Hi Oi Short: UNSIGNED LONG
  index, day_hi_oi_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_hi_oi_short.dissect(buffer, index, packet, parent)

  -- Day Lo Oi Short: UNSIGNED LONG
  index, day_lo_oi_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.day_lo_oi_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Ticker Index Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ticker_index_info.dissect = function(buffer, offset, packet, parent, st_ticker_index_info_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_ticker_index_info, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ticker_index_info.fields(buffer, offset, packet, parent, st_ticker_index_info_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ticker_index_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ticker_index_info.fields(buffer, offset, packet, parent, st_ticker_index_info_index)
  end
end

-----------------------------------------------------------------------
-- Ticker And Market Index Message: Broadcasts the last trade of each contract as a ticker

nseindia_nsefo_broadcast_nnfbcast_v9_51.ticker_and_market_index_message = {}

-- Size: Ticker And Market Index Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.ticker_and_market_index_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.size + 
  17 * nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ticker_index_info.size

-- Display: Ticker And Market Index Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.ticker_and_market_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ticker And Market Index Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.ticker_and_market_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: St Ticker Index Info
  for st_ticker_index_info_index = 1, 17 do
    index, st_ticker_index_info = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_ticker_index_info.dissect(buffer, index, packet, parent, st_ticker_index_info_index)
  end

  return index
end

-- Dissect: Ticker And Market Index Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.ticker_and_market_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ticker_and_market_index_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.ticker_and_market_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.ticker_and_market_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.ticker_and_market_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Enhncd Mbp Information: ENHNCD_MBP_INFORMATION

nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_information = {}

-- Size: Enhncd Mbp Information
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_information.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.size

-- Display: Enhncd Mbp Information
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhncd Mbp Information
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_information.fields = function(buffer, offset, packet, parent, enhncd_mbp_information_index)
  local index = offset

  -- Implicit Enhncd Mbp Information Index
  if enhncd_mbp_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_information_index, enhncd_mbp_information_index)
    tree.set_generated(iteration)
  end

  -- Quantity Long: LONG LONG
  index, quantity_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_long.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.dissect(buffer, index, packet, parent)

  -- Number Of Orders: SHORT
  index, number_of_orders = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.dissect(buffer, index, packet, parent)

  -- Bb Buy Sell Flag: SHORT
  index, bb_buy_sell_flag = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhncd Mbp Information
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_information.dissect = function(buffer, offset, packet, parent, enhncd_mbp_information_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_mbp_information, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_information.fields(buffer, offset, packet, parent, enhncd_mbp_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_information.fields(buffer, offset, packet, parent, enhncd_mbp_information_index)
  end
end

-----------------------------------------------------------------------
-- Enhncd Interactive Only Mbp Data: ENHNCD_INTERACTIVE_ONLY_MBP_DATA

nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_interactive_only_mbp_data = {}

-- Size: Enhncd Interactive Only Mbp Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_interactive_only_mbp_data.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.imbalance_qty_at_iop.size + 
  10 * nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_information.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_long.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.size

-- Display: Enhncd Interactive Only Mbp Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_interactive_only_mbp_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhncd Interactive Only Mbp Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_interactive_only_mbp_data.fields = function(buffer, offset, packet, parent, enhncd_interactive_only_mbp_data_index)
  local index = offset

  -- Implicit Enhncd Interactive Only Mbp Data Index
  if enhncd_interactive_only_mbp_data_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_interactive_only_mbp_data_index, enhncd_interactive_only_mbp_data_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Trading Status: SHORT
  index, trading_status = nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.dissect(buffer, index, packet, parent)

  -- Volume Traded Today Long: LONG LONG
  index, volume_traded_today_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_long.dissect(buffer, index, packet, parent)

  -- Last Traded Price: LONG
  index, last_traded_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.dissect(buffer, index, packet, parent)

  -- Net Change Indicator: CHAR
  index, net_change_indicator = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size
  end

  -- Net Price Change From Closing Price: LONG
  index, net_price_change_from_closing_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.dissect(buffer, index, packet, parent)

  -- Last Trade Quantity: LONG
  index, last_trade_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.dissect(buffer, index, packet, parent)

  -- Average Trade Price: LONG
  index, average_trade_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_14.size
  end

  -- Imbalance Qty At Iop: LONG LONG
  index, imbalance_qty_at_iop = nseindia_nsefo_broadcast_nnfbcast_v9_51.imbalance_qty_at_iop.dissect(buffer, index, packet, parent)

  -- Array Of: Enhncd Mbp Information
  for enhncd_mbp_information_index = 1, 10 do
    index, enhncd_mbp_information = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_mbp_information.dissect(buffer, index, packet, parent, enhncd_mbp_information_index)
  end

  -- Bb Total Buy Flag: SHORT
  index, bb_total_buy_flag = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.dissect(buffer, index, packet, parent)

  -- Bb Total Sell Flag: SHORT
  index, bb_total_sell_flag = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.dissect(buffer, index, packet, parent)

  -- Total Buy Quantity Long: LONG LONG
  index, total_buy_quantity_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_long.dissect(buffer, index, packet, parent)

  -- Total Sell Quantity Long: LONG LONG
  index, total_sell_quantity_long = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_long.dissect(buffer, index, packet, parent)

  -- St Indicator: Struct of 5 fields
  index, st_indicator = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhncd Interactive Only Mbp Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_interactive_only_mbp_data.dissect = function(buffer, offset, packet, parent, enhncd_interactive_only_mbp_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhncd_interactive_only_mbp_data, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_interactive_only_mbp_data.fields(buffer, offset, packet, parent, enhncd_interactive_only_mbp_data_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_interactive_only_mbp_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_interactive_only_mbp_data.fields(buffer, offset, packet, parent, enhncd_interactive_only_mbp_data_index)
  end
end

-----------------------------------------------------------------------
-- Enhanced Only Market By Price Message: Broadcasts the price aggregated order book for two
-- contracts with wider quantity fields

nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_only_market_by_price_message = {}

-- Size: Enhanced Only Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_only_market_by_price_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.size + 
  2 * nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_interactive_only_mbp_data.size

-- Display: Enhanced Only Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_only_market_by_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhanced Only Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_only_market_by_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Records: SHORT
  index, no_of_records = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Enhncd Interactive Only Mbp Data
  for enhncd_interactive_only_mbp_data_index = 1, 2 do
    index, enhncd_interactive_only_mbp_data = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhncd_interactive_only_mbp_data.dissect(buffer, index, packet, parent, enhncd_interactive_only_mbp_data_index)
  end

  return index
end

-- Dissect: Enhanced Only Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_only_market_by_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.enhanced_only_market_by_price_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_only_market_by_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_only_market_by_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_only_market_by_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mbp Information: MBP_INFORMATION

nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_information = {}

-- Size: Mbp Information
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_information.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_short.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.size

-- Display: Mbp Information
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mbp Information
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_information.fields = function(buffer, offset, packet, parent, mbp_information_index)
  local index = offset

  -- Implicit Mbp Information Index
  if mbp_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_information_index, mbp_information_index)
    tree.set_generated(iteration)
  end

  -- Quantity Short: LONG
  index, quantity_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.quantity_short.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.dissect(buffer, index, packet, parent)

  -- Number Of Orders: SHORT
  index, number_of_orders = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_orders.dissect(buffer, index, packet, parent)

  -- Bb Buy Sell Flag: SHORT
  index, bb_buy_sell_flag = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_buy_sell_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mbp Information
nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_information.dissect = function(buffer, offset, packet, parent, mbp_information_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mbp_information, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_information.fields(buffer, offset, packet, parent, mbp_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_information.fields(buffer, offset, packet, parent, mbp_information_index)
  end
end

-----------------------------------------------------------------------
-- Interactive Only Mbp Data: INTERACTIVE_ONLY_MBP_DATA

nseindia_nsefo_broadcast_nnfbcast_v9_51.interactive_only_mbp_data = {}

-- Size: Interactive Only Mbp Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.interactive_only_mbp_data.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.vol_trd_today_excd_indc.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.size + 
  10 * nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_information.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.size

-- Display: Interactive Only Mbp Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.interactive_only_mbp_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Interactive Only Mbp Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.interactive_only_mbp_data.fields = function(buffer, offset, packet, parent, interactive_only_mbp_data_index)
  local index = offset

  -- Implicit Interactive Only Mbp Data Index
  if interactive_only_mbp_data_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.interactive_only_mbp_data_index, interactive_only_mbp_data_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Trading Status: SHORT
  index, trading_status = nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.dissect(buffer, index, packet, parent)

  -- Volume Traded Today Short: UNSIGNED LONG
  index, volume_traded_today_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.dissect(buffer, index, packet, parent)

  -- Last Traded Price: LONG
  index, last_traded_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.dissect(buffer, index, packet, parent)

  -- Net Change Indicator: CHAR
  index, net_change_indicator = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.dissect(buffer, index, packet, parent)

  -- Vol Trd Today Excd Indc: CHAR
  index, vol_trd_today_excd_indc = nseindia_nsefo_broadcast_nnfbcast_v9_51.vol_trd_today_excd_indc.dissect(buffer, index, packet, parent)

  -- Net Price Change From Closing Price: LONG
  index, net_price_change_from_closing_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.dissect(buffer, index, packet, parent)

  -- Last Trade Quantity: LONG
  index, last_trade_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.dissect(buffer, index, packet, parent)

  -- Average Trade Price: LONG
  index, average_trade_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status: SHORT
  index, auction_status = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.dissect(buffer, index, packet, parent)

  -- Initiator Type: SHORT
  index, initiator_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.dissect(buffer, index, packet, parent)

  -- Initiator Price: LONG
  index, initiator_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.dissect(buffer, index, packet, parent)

  -- Initiator Quantity: LONG
  index, initiator_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.dissect(buffer, index, packet, parent)

  -- Auction Price: LONG
  index, auction_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.dissect(buffer, index, packet, parent)

  -- Auction Quantity: LONG
  index, auction_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.dissect(buffer, index, packet, parent)

  -- Array Of: Mbp Information
  for mbp_information_index = 1, 10 do
    index, mbp_information = nseindia_nsefo_broadcast_nnfbcast_v9_51.mbp_information.dissect(buffer, index, packet, parent, mbp_information_index)
  end

  -- Bb Total Buy Flag: SHORT
  index, bb_total_buy_flag = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_buy_flag.dissect(buffer, index, packet, parent)

  -- Bb Total Sell Flag: SHORT
  index, bb_total_sell_flag = nseindia_nsefo_broadcast_nnfbcast_v9_51.bb_total_sell_flag.dissect(buffer, index, packet, parent)

  -- Total Buy Quantity Double: DOUBLE
  index, total_buy_quantity_double = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.dissect(buffer, index, packet, parent)

  -- Total Sell Quantity Double: DOUBLE
  index, total_sell_quantity_double = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.dissect(buffer, index, packet, parent)

  -- St Indicator: Struct of 5 fields
  index, st_indicator = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Interactive Only Mbp Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.interactive_only_mbp_data.dissect = function(buffer, offset, packet, parent, interactive_only_mbp_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.interactive_only_mbp_data, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.interactive_only_mbp_data.fields(buffer, offset, packet, parent, interactive_only_mbp_data_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.interactive_only_mbp_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.interactive_only_mbp_data.fields(buffer, offset, packet, parent, interactive_only_mbp_data_index)
  end
end

-----------------------------------------------------------------------
-- Only Market By Price Message: Broadcasts the price aggregated order book for two contracts

nseindia_nsefo_broadcast_nnfbcast_v9_51.only_market_by_price_message = {}

-- Size: Only Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.only_market_by_price_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.size + 
  2 * nseindia_nsefo_broadcast_nnfbcast_v9_51.interactive_only_mbp_data.size

-- Display: Only Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.only_market_by_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Only Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.only_market_by_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Records: SHORT
  index, no_of_records = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Interactive Only Mbp Data
  for interactive_only_mbp_data_index = 1, 2 do
    index, interactive_only_mbp_data = nseindia_nsefo_broadcast_nnfbcast_v9_51.interactive_only_mbp_data.dissect(buffer, index, packet, parent, interactive_only_mbp_data_index)
  end

  return index
end

-- Dissect: Only Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.only_market_by_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.only_market_by_price_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.only_market_by_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.only_market_by_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.only_market_by_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Mbp Info: ST_MBP_INFO

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbp_info = {}

-- Size: St Mbp Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbp_info.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_orders.size

-- Display: St Mbp Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbp_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Mbp Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbp_info.fields = function(buffer, offset, packet, parent, st_mbp_info_index)
  local index = offset

  -- Implicit St Mbp Info Index
  if st_mbp_info_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mbp_info_index, st_mbp_info_index)
    tree.set_generated(iteration)
  end

  -- Qty: LONG
  index, qty = nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.dissect(buffer, index, packet, parent)

  -- No Of Orders: SHORT
  index, no_of_orders = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_of_orders.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Mbp Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbp_info.dissect = function(buffer, offset, packet, parent, st_mbp_info_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mbp_info, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbp_info.fields(buffer, offset, packet, parent, st_mbp_info_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbp_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbp_info.fields(buffer, offset, packet, parent, st_mbp_info_index)
  end
end

-----------------------------------------------------------------------
-- St Mbo Mbp Terms: Terms attached to an order in the book

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms = {}

-- Size: St Mbo Mbp Terms
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.size = 2

-- Parse: St Mbo Mbp Terms
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.parse = TvbRange.uint

-- Display: St Mbo Mbp Terms
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Terms Aon flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Terms Aon"
  end
  -- Is Mf flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Mf"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Mbo Mbp Terms
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.bits = function(range, value, packet, parent)

  -- Reserved 114: 14 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_114, range, value)

  -- Terms Aon: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.terms_aon, range, value)

  -- Mf: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.mf, range, value)
end

-- Dissect: St Mbo Mbp Terms
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.size
  local range = buffer(offset, size)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mbo_mbp_terms, range, display)

  if show.structs then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- St Mbo Info: ST_MBO_INFO

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_info = {}

-- Size: St Mbo Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_info.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.trader_id.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.min_fill_qty.size

-- Display: St Mbo Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Mbo Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_info.fields = function(buffer, offset, packet, parent, st_mbo_info_index)
  local index = offset

  -- Implicit St Mbo Info Index
  if st_mbo_info_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mbo_info_index, st_mbo_info_index)
    tree.set_generated(iteration)
  end

  -- Trader Id: LONG
  index, trader_id = nseindia_nsefo_broadcast_nnfbcast_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Qty: LONG
  index, qty = nseindia_nsefo_broadcast_nnfbcast_v9_51.qty.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nsefo_broadcast_nnfbcast_v9_51.price.dissect(buffer, index, packet, parent)

  -- St Mbo Mbp Terms: Struct of 3 fields
  index, st_mbo_mbp_terms = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_mbp_terms.dissect(buffer, index, packet, parent)

  -- Min Fill Qty: LONG
  index, min_fill_qty = nseindia_nsefo_broadcast_nnfbcast_v9_51.min_fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Mbo Info
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_info.dissect = function(buffer, offset, packet, parent, st_mbo_info_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_mbo_info, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_info.fields(buffer, offset, packet, parent, st_mbo_info_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_info.fields(buffer, offset, packet, parent, st_mbo_info_index)
  end
end

-----------------------------------------------------------------------
-- St Interactive Mbo Data: ST_INTERACTIVE_MBO_DATA

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_interactive_mbo_data = {}

-- Size: St Interactive Mbo Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_interactive_mbo_data.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.size + 
  10 * nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_info.size

-- Display: St Interactive Mbo Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_interactive_mbo_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Interactive Mbo Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_interactive_mbo_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Trading Status: SHORT
  index, trading_status = nseindia_nsefo_broadcast_nnfbcast_v9_51.trading_status.dissect(buffer, index, packet, parent)

  -- Volume Traded Today Short: UNSIGNED LONG
  index, volume_traded_today_short = nseindia_nsefo_broadcast_nnfbcast_v9_51.volume_traded_today_short.dissect(buffer, index, packet, parent)

  -- Last Traded Price: LONG
  index, last_traded_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_traded_price.dissect(buffer, index, packet, parent)

  -- Net Change Indicator: CHAR
  index, net_change_indicator = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_change_indicator.dissect(buffer, index, packet, parent)

  -- Net Price Change From Closing Price: LONG
  index, net_price_change_from_closing_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_price_change_from_closing_price.dissect(buffer, index, packet, parent)

  -- Last Trade Quantity: LONG
  index, last_trade_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_quantity.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.last_trade_time.dissect(buffer, index, packet, parent)

  -- Average Trade Price: LONG
  index, average_trade_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.average_trade_price.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status: SHORT
  index, auction_status = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_status.dissect(buffer, index, packet, parent)

  -- Initiator Type: SHORT
  index, initiator_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_type.dissect(buffer, index, packet, parent)

  -- Initiator Price: LONG
  index, initiator_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_price.dissect(buffer, index, packet, parent)

  -- Initiator Quantity: LONG
  index, initiator_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.initiator_quantity.dissect(buffer, index, packet, parent)

  -- Auction Price: LONG
  index, auction_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_price.dissect(buffer, index, packet, parent)

  -- Auction Quantity: LONG
  index, auction_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.auction_quantity.dissect(buffer, index, packet, parent)

  -- Array Of: St Mbo Info
  for st_mbo_info_index = 1, 10 do
    index, st_mbo_info = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbo_info.dissect(buffer, index, packet, parent, st_mbo_info_index)
  end

  return index
end

-- Dissect: St Interactive Mbo Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_interactive_mbo_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_interactive_mbo_data, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_interactive_mbo_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_interactive_mbo_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_interactive_mbo_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market By Order And Market By Price Message: Broadcasts the order book of a contract, order by
-- order and aggregated by price

nseindia_nsefo_broadcast_nnfbcast_v9_51.market_by_order_and_market_by_price_message = {}

-- Size: Market By Order And Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_by_order_and_market_by_price_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_interactive_mbo_data.size + 
  10 * nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbp_info.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.size

-- Display: Market By Order And Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_by_order_and_market_by_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market By Order And Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_by_order_and_market_by_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- St Interactive Mbo Data: Struct of 18 fields
  index, st_interactive_mbo_data = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_interactive_mbo_data.dissect(buffer, index, packet, parent)

  -- Array Of: St Mbp Info
  for st_mbp_info_index = 1, 10 do
    index, st_mbp_info = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_mbp_info.dissect(buffer, index, packet, parent, st_mbp_info_index)
  end

  -- Total Buy Quantity Double: DOUBLE
  index, total_buy_quantity_double = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_buy_quantity_double.dissect(buffer, index, packet, parent)

  -- Total Sell Quantity Double: DOUBLE
  index, total_sell_quantity_double = nseindia_nsefo_broadcast_nnfbcast_v9_51.total_sell_quantity_double.dissect(buffer, index, packet, parent)

  -- St Indicator: Struct of 5 fields
  index, st_indicator = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_indicator.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.closing_price.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market By Order And Market By Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.market_by_order_and_market_by_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.market_by_order_and_market_by_price_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_by_order_and_market_by_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_by_order_and_market_by_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.market_by_order_and_market_by_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Sec Status Per Market: ST_SEC_STATUS_PER_MARKET

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_status_per_market = {}

-- Size: St Sec Status Per Market
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_status_per_market.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.status.size

-- Display: St Sec Status Per Market
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_status_per_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Sec Status Per Market
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_status_per_market.fields = function(buffer, offset, packet, parent, st_sec_status_per_market_index)
  local index = offset

  -- Implicit St Sec Status Per Market Index
  if st_sec_status_per_market_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_sec_status_per_market_index, st_sec_status_per_market_index)
    tree.set_generated(iteration)
  end

  -- Status: SHORT
  index, status = nseindia_nsefo_broadcast_nnfbcast_v9_51.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Sec Status Per Market
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_status_per_market.dissect = function(buffer, offset, packet, parent, st_sec_status_per_market_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_sec_status_per_market, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_status_per_market.fields(buffer, offset, packet, parent, st_sec_status_per_market_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_status_per_market.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_status_per_market.fields(buffer, offset, packet, parent, st_sec_status_per_market_index)
  end
end

-----------------------------------------------------------------------
-- Token And Eligibility: TOKEN_AND_ELIGIBILITY

nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_eligibility = {}

-- Size: Token And Eligibility
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_eligibility.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  4 * nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_status_per_market.size

-- Display: Token And Eligibility
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_eligibility.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Token And Eligibility
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_eligibility.fields = function(buffer, offset, packet, parent, token_and_eligibility_index)
  local index = offset

  -- Implicit Token And Eligibility Index
  if token_and_eligibility_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_and_eligibility_index, token_and_eligibility_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Array Of: St Sec Status Per Market
  for st_sec_status_per_market_index = 1, 4 do
    index, st_sec_status_per_market = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_status_per_market.dissect(buffer, index, packet, parent, st_sec_status_per_market_index)
  end

  return index
end

-- Dissect: Token And Eligibility
nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_eligibility.dissect = function(buffer, offset, packet, parent, token_and_eligibility_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.token_and_eligibility, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_eligibility.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
  end
end

-----------------------------------------------------------------------
-- Security Status Change Message: Broadcasts the status of securities across markets, and in pre
-- open

nseindia_nsefo_broadcast_nnfbcast_v9_51.security_status_change_message = {}

-- Size: Security Status Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_status_change_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.size + 
  35 * nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_eligibility.size

-- Display: Security Status Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_status_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_status_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Token And Eligibility
  for token_and_eligibility_index = 1, 35 do
    index, token_and_eligibility = nseindia_nsefo_broadcast_nnfbcast_v9_51.token_and_eligibility.dissect(buffer, index, packet, parent, token_and_eligibility_index)
  end

  return index
end

-- Dissect: Security Status Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_status_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.security_status_change_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_status_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_status_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.security_status_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Participant Master Change Message: Broadcasts a change to the participant master

nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_master_change_message = {}

-- Size: Participant Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_master_change_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_id.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_name.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_update_date_time.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.size

-- Display: Participant Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: CHAR
  index, participant_id = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Name: CHAR
  index, participant_name = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_name.dissect(buffer, index, packet, parent)

  -- Participant Status: CHAR
  index, participant_status = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_status.dissect(buffer, index, packet, parent)

  -- Participant Update Date Time: LONG
  index, participant_update_date_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_update_date_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participant_master_change_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_master_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Instrument Master Change Message: Broadcasts a change to the instrument master

nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_master_change_message = {}

-- Size: Instrument Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_master_change_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_id.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_description.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_update_time.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.size

-- Display: Instrument Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: SHORT
  index, instrument_id = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Name: CHAR
  index, instrument_name = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Instrument Description: CHAR
  index, instrument_description = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_description.dissect(buffer, index, packet, parent)

  -- Instrument Update Time: LONG
  index, instrument_update_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_update_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.instrument_master_change_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_master_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Purpose: Purpose flags of the security

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose = {}

-- Size: St Purpose
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.size = 2

-- Parse: St Purpose
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.parse = TvbRange.uint

-- Display: St Purpose
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Is Corporate Adjusted flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Is Corporate Adjusted"
  end
  -- Is Is This Asset flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Is This Asset"
  end
  -- Is Pl Allowed flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Pl Allowed"
  end
  -- Is Ex Rejection Allowed flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Ex Rejection Allowed"
  end
  -- Is Ex Allowed flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Ex Allowed"
  end
  -- Is Exercise Style flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Exercise Style"
  end
  -- Is Egm flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Egm"
  end
  -- Is Agm flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Agm"
  end
  -- Is Interest flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Interest"
  end
  -- Is Bonus flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Bonus"
  end
  -- Is Rights flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Rights"
  end
  -- Is Dividend flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Dividend"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Purpose
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.bits = function(range, value, packet, parent)

  -- Reserved 13: 3 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_13, range, value)

  -- Is Corporate Adjusted: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.is_corporate_adjusted, range, value)

  -- Is This Asset: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.is_this_asset, range, value)

  -- Pl Allowed: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.pl_allowed, range, value)

  -- Ex Rejection Allowed: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_rejection_allowed, range, value)

  -- Ex Allowed: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.ex_allowed, range, value)

  -- Exercise Style: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.exercise_style, range, value)

  -- Reserved 10: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_10, range, value)

  -- Egm: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.egm, range, value)

  -- Agm: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.agm, range, value)

  -- Interest: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.interest, range, value)

  -- Bonus: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bonus, range, value)

  -- Rights: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.rights, range, value)

  -- Dividend: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.dividend, range, value)
end

-- Dissect: St Purpose
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.size
  local range = buffer(offset, size)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_purpose, range, display)

  if show.structs then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- St Eligibility Indicators: Order attributes the security is eligible for

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators = {}

-- Size: St Eligibility Indicators
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.size = 2

-- Parse: St Eligibility Indicators
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.parse = TvbRange.uint

-- Display: St Eligibility Indicators
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Minimum Fill flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Minimum Fill"
  end
  -- Is Aon flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Aon"
  end
  -- Is Participate In Market Index flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Participate In Market Index"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Eligibility Indicators
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.bits = function(range, value, packet, parent)

  -- Reserved 113: 13 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_113, range, value)

  -- Minimum Fill: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.minimum_fill, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.aon, range, value)

  -- Participate In Market Index: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.participate_in_market_index, range, value)
end

-- Dissect: St Eligibility Indicators
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.size
  local range = buffer(offset, size)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_eligibility_indicators, range, display)

  if show.structs then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Security Eligibility Flags: Whether the security is eligible in this market

nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags = {}

-- Size: Security Eligibility Flags
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.size = 1

-- Parse: Security Eligibility Flags
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.parse = TvbRange.le_uint

-- Display: Security Eligibility Flags
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Eligibility flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Eligibility"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Eligibility Flags
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.bits = function(range, value, packet, parent)

  -- Reserved 17: 7 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.reserved_17, range, value)

  -- Eligibility: 1 Bit
  tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.eligibility, range, value)
end

-- Dissect: Security Eligibility Flags
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.size
  local range = buffer(offset, size)
  local value = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.parse(range)
  local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.security_eligibility_flags, range, display)

  if show.structs then
    nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- St Sec Eligibility Per Mkt: ST_SEC_ELIGIBILITY_PER_MKT

nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_eligibility_per_mkt = {}

-- Size: St Sec Eligibility Per Mkt
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_eligibility_per_mkt.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.status.size

-- Display: St Sec Eligibility Per Mkt
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_eligibility_per_mkt.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Sec Eligibility Per Mkt
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_eligibility_per_mkt.fields = function(buffer, offset, packet, parent, st_sec_eligibility_per_mkt_index)
  local index = offset

  -- Implicit St Sec Eligibility Per Mkt Index
  if st_sec_eligibility_per_mkt_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_sec_eligibility_per_mkt_index, st_sec_eligibility_per_mkt_index)
    tree.set_generated(iteration)
  end

  -- Security Eligibility Flags: Struct of 2 fields
  index, security_eligibility_flags = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_eligibility_flags.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.filler.size
  end

  -- Status: SHORT
  index, status = nseindia_nsefo_broadcast_nnfbcast_v9_51.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Sec Eligibility Per Mkt
nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_eligibility_per_mkt.dissect = function(buffer, offset, packet, parent, st_sec_eligibility_per_mkt_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.st_sec_eligibility_per_mkt, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_eligibility_per_mkt.fields(buffer, offset, packet, parent, st_sec_eligibility_per_mkt_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_eligibility_per_mkt.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_eligibility_per_mkt.fields(buffer, offset, packet, parent, st_sec_eligibility_per_mkt_index)
  end
end

-----------------------------------------------------------------------
-- Security Master Change Message: Broadcasts a change to the security master, and periodically the
-- securities changed during the day

nseindia_nsefo_broadcast_nnfbcast_v9_51.security_master_change_message = {}

-- Size: Security Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_master_change_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.issued_capital.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_quantity.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.freeze_quantity.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.credit_rating.size + 
  4 * nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_eligibility_per_mkt.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_rate.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_start_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.interest_payment_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_maturity_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.margin_percentage.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.minimum_lot_quantity.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.name.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.listing_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.expulsion_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.re_admission_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.record_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_start_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_end_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_start_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_end_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_start_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_end_date.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.old_token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_instrument.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_name.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.intrinsic_value.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.extrinsic_value.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.local_update_date_time.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.remark.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.size

-- Display: Security Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 7 fields
  index, sec_info = nseindia_nsefo_broadcast_nnfbcast_v9_51.sec_info.dissect(buffer, index, packet, parent)

  -- Permitted To Trade: SHORT
  index, permitted_to_trade = nseindia_nsefo_broadcast_nnfbcast_v9_51.permitted_to_trade.dissect(buffer, index, packet, parent)

  -- Issued Capital: DOUBLE
  index, issued_capital = nseindia_nsefo_broadcast_nnfbcast_v9_51.issued_capital.dissect(buffer, index, packet, parent)

  -- Warning Quantity: LONG
  index, warning_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.warning_quantity.dissect(buffer, index, packet, parent)

  -- Freeze Quantity: LONG
  index, freeze_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.freeze_quantity.dissect(buffer, index, packet, parent)

  -- Credit Rating: CHAR
  index, credit_rating = nseindia_nsefo_broadcast_nnfbcast_v9_51.credit_rating.dissect(buffer, index, packet, parent)

  -- Array Of: St Sec Eligibility Per Mkt
  for st_sec_eligibility_per_mkt_index = 1, 4 do
    index, st_sec_eligibility_per_mkt = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_sec_eligibility_per_mkt.dissect(buffer, index, packet, parent, st_sec_eligibility_per_mkt_index)
  end

  -- Issue Rate: SHORT
  index, issue_rate = nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_rate.dissect(buffer, index, packet, parent)

  -- Issue Start Date: LONG
  index, issue_start_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_start_date.dissect(buffer, index, packet, parent)

  -- Interest Payment Date: LONG
  index, interest_payment_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.interest_payment_date.dissect(buffer, index, packet, parent)

  -- Issue Maturity Date: LONG
  index, issue_maturity_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.issue_maturity_date.dissect(buffer, index, packet, parent)

  -- Margin Percentage: LONG
  index, margin_percentage = nseindia_nsefo_broadcast_nnfbcast_v9_51.margin_percentage.dissect(buffer, index, packet, parent)

  -- Minimum Lot Quantity: LONG
  index, minimum_lot_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.minimum_lot_quantity.dissect(buffer, index, packet, parent)

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nseindia_nsefo_broadcast_nnfbcast_v9_51.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nseindia_nsefo_broadcast_nnfbcast_v9_51.tick_size.dissect(buffer, index, packet, parent)

  -- Name: CHAR
  index, name = nseindia_nsefo_broadcast_nnfbcast_v9_51.name.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_1.size
  end

  -- Listing Date: LONG
  index, listing_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.listing_date.dissect(buffer, index, packet, parent)

  -- Expulsion Date: LONG
  index, expulsion_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.expulsion_date.dissect(buffer, index, packet, parent)

  -- Re Admission Date: LONG
  index, re_admission_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.re_admission_date.dissect(buffer, index, packet, parent)

  -- Record Date: LONG
  index, record_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.record_date.dissect(buffer, index, packet, parent)

  -- Low Price Range: LONG
  index, low_price_range = nseindia_nsefo_broadcast_nnfbcast_v9_51.low_price_range.dissect(buffer, index, packet, parent)

  -- High Price Range: LONG
  index, high_price_range = nseindia_nsefo_broadcast_nnfbcast_v9_51.high_price_range.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- No Delivery Start Date: LONG
  index, no_delivery_start_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_start_date.dissect(buffer, index, packet, parent)

  -- No Delivery End Date: LONG
  index, no_delivery_end_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.no_delivery_end_date.dissect(buffer, index, packet, parent)

  -- St Eligibility Indicators: Struct of 4 fields
  index, st_eligibility_indicators = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_eligibility_indicators.dissect(buffer, index, packet, parent)

  -- Book Closure Start Date: LONG
  index, book_closure_start_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_start_date.dissect(buffer, index, packet, parent)

  -- Book Closure End Date: LONG
  index, book_closure_end_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.book_closure_end_date.dissect(buffer, index, packet, parent)

  -- Exercise Start Date: LONG
  index, exercise_start_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_start_date.dissect(buffer, index, packet, parent)

  -- Exercise End Date: LONG
  index, exercise_end_date = nseindia_nsefo_broadcast_nnfbcast_v9_51.exercise_end_date.dissect(buffer, index, packet, parent)

  -- Old Token: LONG
  index, old_token = nseindia_nsefo_broadcast_nnfbcast_v9_51.old_token.dissect(buffer, index, packet, parent)

  -- Asset Instrument: CHAR
  index, asset_instrument = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_instrument.dissect(buffer, index, packet, parent)

  -- Asset Name: CHAR
  index, asset_name = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_name.dissect(buffer, index, packet, parent)

  -- Asset Token: LONG
  index, asset_token = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_token.dissect(buffer, index, packet, parent)

  -- Intrinsic Value: LONG
  index, intrinsic_value = nseindia_nsefo_broadcast_nnfbcast_v9_51.intrinsic_value.dissect(buffer, index, packet, parent)

  -- Extrinsic Value: LONG
  index, extrinsic_value = nseindia_nsefo_broadcast_nnfbcast_v9_51.extrinsic_value.dissect(buffer, index, packet, parent)

  -- St Purpose: Struct of 14 fields
  index, st_purpose = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_purpose.dissect(buffer, index, packet, parent)

  -- Local Update Date Time: LONG
  index, local_update_date_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.local_update_date_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nseindia_nsefo_broadcast_nnfbcast_v9_51.delete_flag.dissect(buffer, index, packet, parent)

  -- Remark: CHAR
  index, remark = nseindia_nsefo_broadcast_nnfbcast_v9_51.remark.dissect(buffer, index, packet, parent)

  -- Base Price: LONG
  index, base_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.base_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Master Change Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.security_master_change_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_master_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.security_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Open Price Message: Carries the open price of a security once it opens

nseindia_nsefo_broadcast_nnfbcast_v9_51.security_open_price_message = {}

-- Size: Security Open Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_open_price_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.series.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.token.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.size

-- Display: Security Open Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_open_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Open Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_open_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: CHAR
  index, symbol = nseindia_nsefo_broadcast_nnfbcast_v9_51.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nseindia_nsefo_broadcast_nnfbcast_v9_51.series.dissect(buffer, index, packet, parent)

  -- Token: LONG
  index, token = nseindia_nsefo_broadcast_nnfbcast_v9_51.token.dissect(buffer, index, packet, parent)

  -- Opening Price: LONG
  index, opening_price = nseindia_nsefo_broadcast_nnfbcast_v9_51.opening_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Open Price Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.security_open_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.security_open_price_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_open_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_open_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.security_open_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broadcast Journal Vct Message: Carries a general message broadcast to the trading terminals;
-- BCAST_MKT_ORD_RSTRCTN_MSG (6532) is sent in this structure when the preopen market order entry
-- restriction period begins

nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_journal_vct_message = {}

-- Size: Broadcast Journal Vct Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_journal_vct_message.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.branch_number.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_number.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.action_code.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message.size

-- Display: Broadcast Journal Vct Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_journal_vct_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broadcast Journal Vct Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_journal_vct_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Branch Number: SHORT
  index, branch_number = nseindia_nsefo_broadcast_nnfbcast_v9_51.branch_number.dissect(buffer, index, packet, parent)

  -- Broker Number: CHAR
  index, broker_number = nseindia_nsefo_broadcast_nnfbcast_v9_51.broker_number.dissect(buffer, index, packet, parent)

  -- Action Code: CHAR
  index, action_code = nseindia_nsefo_broadcast_nnfbcast_v9_51.action_code.dissect(buffer, index, packet, parent)

  -- St Bcast Destination: Struct of 5 fields
  index, st_bcast_destination = nseindia_nsefo_broadcast_nnfbcast_v9_51.st_bcast_destination.dissect(buffer, index, packet, parent)

  -- Reserved 26: CHAR
  if show.padding then
    index, reserved_26 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_26.size
  end

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broadcast Journal Vct Message
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_journal_vct_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broadcast_journal_vct_message, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_journal_vct_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_journal_vct_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_journal_vct_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Payload: Branch

nseindia_nsefo_broadcast_nnfbcast_v9_51.message_payload = {}

-- Dispatch: Message Payload
nseindia_nsefo_broadcast_nnfbcast_v9_51.message_payload.dispatch = {
  [6501] = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_journal_vct_message.dissect,
  [6532] = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_journal_vct_message.dissect,
  [6013] = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_open_price_message.dissect,
  [7305] = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_master_change_message.dissect,
  [7340] = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_master_change_message.dissect,
  [7324] = nseindia_nsefo_broadcast_nnfbcast_v9_51.instrument_master_change_message.dissect,
  [7306] = nseindia_nsefo_broadcast_nnfbcast_v9_51.participant_master_change_message.dissect,
  [7320] = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_status_change_message.dissect,
  [7210] = nseindia_nsefo_broadcast_nnfbcast_v9_51.security_status_change_message.dissect,
  [7200] = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_by_order_and_market_by_price_message.dissect,
  [7208] = nseindia_nsefo_broadcast_nnfbcast_v9_51.only_market_by_price_message.dissect,
  [17208] = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_only_market_by_price_message.dissect,
  [7202] = nseindia_nsefo_broadcast_nnfbcast_v9_51.ticker_and_market_index_message.dissect,
  [17202] = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_ticker_and_market_index_message.dissect,
  [7201] = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_watch_round_robin_message.dissect,
  [17201] = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_market_watch_round_robin_message.dissect,
  [7207] = nseindia_nsefo_broadcast_nnfbcast_v9_51.indices_message.dissect,
  [7203] = nseindia_nsefo_broadcast_nnfbcast_v9_51.industry_index_update_message.dissect,
  [7211] = nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_market_by_price_delta_message.dissect,
  [17211] = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_spread_market_by_price_delta_message.dissect,
  [7130] = nseindia_nsefo_broadcast_nnfbcast_v9_51.asset_open_interest_message.dissect,
  [17130] = nseindia_nsefo_broadcast_nnfbcast_v9_51.enhanced_asset_open_interest_message.dissect,
  [7220] = nseindia_nsefo_broadcast_nnfbcast_v9_51.limit_price_protection_range_message.dissect,
  [7338] = nseindia_nsefo_broadcast_nnfbcast_v9_51.cas_reference_price_message.dissect,
  [9010] = nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_exceeded_message.dissect,
  [9011] = nseindia_nsefo_broadcast_nnfbcast_v9_51.turnover_exceeded_message.dissect,
  [6511] = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.dissect,
  [6521] = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.dissect,
  [6522] = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.dissect,
  [6531] = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.dissect,
  [6571] = nseindia_nsefo_broadcast_nnfbcast_v9_51.market_status_message.dissect,
  [6541] = nseindia_nsefo_broadcast_nnfbcast_v9_51.circuit_check_message.dissect,
  [7309] = nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_combination_master_change_message.dissect,
  [7341] = nseindia_nsefo_broadcast_nnfbcast_v9_51.spread_combination_master_change_message.dissect,
  [7206] = nseindia_nsefo_broadcast_nnfbcast_v9_51.system_information_broadcast_message.dissect,
}

-- Dissect: Message Payload
nseindia_nsefo_broadcast_nnfbcast_v9_51.message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nseindia_nsefo_broadcast_nnfbcast_v9_51.message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Bcast Header: BCAST_HEADER

nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_header = {}

-- Size: Bcast Header
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_header.size =
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.log_time.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.alpha_char.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.error_code.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.bc_seq_no.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.time_stamp_2.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2.size + 
  nseindia_nsefo_broadcast_nnfbcast_v9_51.message_length.size

-- Display: Bcast Header
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bcast Header
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 0: CHAR
  if show.padding then
    index, reserved_0 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_0.size
  end

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_2.size
  end

  -- Log Time: LONG
  index, log_time = nseindia_nsefo_broadcast_nnfbcast_v9_51.log_time.dissect(buffer, index, packet, parent)

  -- Alpha Char: CHAR
  index, alpha_char = nseindia_nsefo_broadcast_nnfbcast_v9_51.alpha_char.dissect(buffer, index, packet, parent)

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nsefo_broadcast_nnfbcast_v9_51.transaction_code.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nsefo_broadcast_nnfbcast_v9_51.error_code.dissect(buffer, index, packet, parent)

  -- Bc Seq No: LONG
  index, bc_seq_no = nseindia_nsefo_broadcast_nnfbcast_v9_51.bc_seq_no.dissect(buffer, index, packet, parent)

  -- Reserved 18: CHAR
  if show.padding then
    index, reserved_18 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_18.size
  end

  -- Reserved 19: CHAR
  if show.padding then
    index, reserved_19 = nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.reserved_19.size
  end

  -- Time Stamp 2: CHAR
  index, time_stamp_2 = nseindia_nsefo_broadcast_nnfbcast_v9_51.time_stamp_2.dissect(buffer, index, packet, parent)

  -- Filler 2: BYTE
  if show.padding then
    index, filler_2 = nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.filler_2.size
  end

  -- Message Length: SHORT
  index, message_length = nseindia_nsefo_broadcast_nnfbcast_v9_51.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bcast Header
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bcast_header, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broadcast Data: Broadcast data, inflated first when it arrives compressed

nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_data = {}

-- Calculate size of: Broadcast Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_data.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_market_type.size

  index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved.size

  index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_header.size

  -- Calculate runtime size of Message Payload field
  local message_payload_offset = offset + index
  local message_payload_type = buffer(message_payload_offset - 30, 2):int()
  index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.message_payload.size(buffer, message_payload_offset, message_payload_type)

  return index
end

-- Display: Broadcast Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broadcast Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bcast Market Type: CHAR
  index, bcast_market_type = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_market_type.dissect(buffer, index, packet, parent)

  -- Bcast Reserved: CHAR
  if show.padding then
    index, bcast_reserved = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_reserved.size
  end

  -- Bcast Header: Struct of 12 fields
  index, bcast_header = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 30, 2):int()

  -- Message Payload: Runtime Type with 26 branches
  index = nseindia_nsefo_broadcast_nnfbcast_v9_51.message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Broadcast Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.broadcast_data, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packed Packet: One sequentially packed broadcast packet

nseindia_nsefo_broadcast_nnfbcast_v9_51.packed_packet = {}

-- Calculate size of: Packed Packet
nseindia_nsefo_broadcast_nnfbcast_v9_51.packed_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.compression_length.size

  index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_data.size(buffer, offset + index)

  return index
end

-- Display: Packed Packet
nseindia_nsefo_broadcast_nnfbcast_v9_51.packed_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packed Packet
nseindia_nsefo_broadcast_nnfbcast_v9_51.packed_packet.fields = function(buffer, offset, packet, parent, packed_packet_index)
  local index = offset

  -- Implicit Packed Packet Index
  if packed_packet_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.packed_packet_index, packed_packet_index)
    tree.set_generated(iteration)
  end

  -- Compression Length: SHORT
  index, compression_length = nseindia_nsefo_broadcast_nnfbcast_v9_51.compression_length.dissect(buffer, index, packet, parent)

  local broadcast_data_conversion = compression_length > 0

  local broadcast_data_source_buffer = buffer
  local broadcast_data_source_index = index
  if broadcast_data_conversion then
    local compressed = buffer(index, buffer:len() - index):bytes()
    buffer = lzo1z_decompress(compressed, 16384):tvb("Decompressed")
    index = 0
  end

  -- Broadcast Data: Struct of 4 fields
  index, broadcast_data = nseindia_nsefo_broadcast_nnfbcast_v9_51.broadcast_data.dissect(buffer, index, packet, parent)

  -- Resume the original buffer after the converted Broadcast Data
  if broadcast_data_conversion then
    buffer = broadcast_data_source_buffer
    index = broadcast_data_source_buffer:len()
  end

  return index
end

-- Dissect: Packed Packet
nseindia_nsefo_broadcast_nnfbcast_v9_51.packed_packet.dissect = function(buffer, offset, packet, parent, packed_packet_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.packed_packet, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.packed_packet.fields(buffer, offset, packet, parent, packed_packet_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.packed_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.packed_packet.fields(buffer, offset, packet, parent, packed_packet_index)
  end
end

-----------------------------------------------------------------------
-- Bcast Pack Data: BcastPackData sequential packing envelope

nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_pack_data = {}

-- Calculate size of: Bcast Pack Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_pack_data.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.net_id.size

  index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets.size

  -- Calculate field size from count
  local packed_packet_count = buffer(offset + index - 2, 2):int()
  for i = 1, packed_packet_count do
    index = index + nseindia_nsefo_broadcast_nnfbcast_v9_51.packed_packet.size(buffer, offset + index)
  end
  return index
end

-- Display: Bcast Pack Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_pack_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bcast Pack Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_pack_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Net Id: CHAR
  index, net_id = nseindia_nsefo_broadcast_nnfbcast_v9_51.net_id.dissect(buffer, index, packet, parent)

  -- Number Of Packets: SHORT
  index, number_of_packets = nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets.dissect(buffer, index, packet, parent)

  -- Repeating: Packed Packet
  for packed_packet_index = 1, number_of_packets do
    index, packed_packet = nseindia_nsefo_broadcast_nnfbcast_v9_51.packed_packet.dissect(buffer, index, packet, parent, packed_packet_index)
  end

  return index
end

-- Dissect: Bcast Pack Data
nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_pack_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.fields.bcast_pack_data, buffer(offset, 0))
    local index = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_pack_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_pack_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_pack_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: NnfBcast Udp datagram

nseindia_nsefo_broadcast_nnfbcast_v9_51.packet = {}

-- Verify required size of Udp packet
nseindia_nsefo_broadcast_nnfbcast_v9_51.packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nsefo_broadcast_nnfbcast_v9_51.net_id.size + nseindia_nsefo_broadcast_nnfbcast_v9_51.number_of_packets.size
end

-- Dissect Packet
nseindia_nsefo_broadcast_nnfbcast_v9_51.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Bcast Pack Data: Struct of 3 fields
  index, bcast_pack_data = nseindia_nsefo_broadcast_nnfbcast_v9_51.bcast_pack_data.dissect(buffer, index, packet, parent)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.init()
end

-- Dissector for NseIndia NseFo Broadcast NnfBcast 9.51
function omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nseindia_nsefo_broadcast_nnfbcast_v9_51, buffer(), omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.description, "("..buffer:len().." Bytes)")
  return nseindia_nsefo_broadcast_nnfbcast_v9_51.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nseindia_nsefo_broadcast_nnfbcast_v9_51.packet.fingerprint = function(buffer)
  if buffer:len() < 26 then
    return false
  end

  local transaction_code = buffer(24, 2):int()

  -- Broadcast Journal Vct Message
  if transaction_code == 6501 then
    return true
  end

  -- Broadcast Journal Vct Message
  if transaction_code == 6532 then
    return true
  end

  -- Security Open Price Message
  if transaction_code == 6013 then
    return true
  end

  -- Security Master Change Message
  if transaction_code == 7305 then
    return true
  end

  -- Security Master Change Message
  if transaction_code == 7340 then
    return true
  end

  -- Instrument Master Change Message
  if transaction_code == 7324 then
    return true
  end

  -- Participant Master Change Message
  if transaction_code == 7306 then
    return true
  end

  -- Security Status Change Message
  if transaction_code == 7320 then
    return true
  end

  -- Security Status Change Message
  if transaction_code == 7210 then
    return true
  end

  -- Market By Order And Market By Price Message
  if transaction_code == 7200 then
    return true
  end

  -- Only Market By Price Message
  if transaction_code == 7208 then
    return true
  end

  -- Enhanced Only Market By Price Message
  if transaction_code == 17208 then
    return true
  end

  -- Ticker And Market Index Message
  if transaction_code == 7202 then
    return true
  end

  -- Enhanced Ticker And Market Index Message
  if transaction_code == 17202 then
    return true
  end

  -- Market Watch Round Robin Message
  if transaction_code == 7201 then
    return true
  end

  -- Enhanced Market Watch Round Robin Message
  if transaction_code == 17201 then
    return true
  end

  -- Indices Message
  if transaction_code == 7207 then
    return true
  end

  -- Industry Index Update Message
  if transaction_code == 7203 then
    return true
  end

  -- Spread Market By Price Delta Message
  if transaction_code == 7211 then
    return true
  end

  -- Enhanced Spread Market By Price Delta Message
  if transaction_code == 17211 then
    return true
  end

  -- Asset Open Interest Message
  if transaction_code == 7130 then
    return true
  end

  -- Enhanced Asset Open Interest Message
  if transaction_code == 17130 then
    return true
  end

  -- Limit Price Protection Range Message
  if transaction_code == 7220 then
    return true
  end

  -- Cas Reference Price Message
  if transaction_code == 7338 then
    return true
  end

  -- Turnover Exceeded Message
  if transaction_code == 9010 then
    return true
  end

  -- Turnover Exceeded Message
  if transaction_code == 9011 then
    return true
  end

  -- Market Status Message
  if transaction_code == 6511 then
    return true
  end

  -- Market Status Message
  if transaction_code == 6521 then
    return true
  end

  -- Market Status Message
  if transaction_code == 6522 then
    return true
  end

  -- Market Status Message
  if transaction_code == 6531 then
    return true
  end

  -- Market Status Message
  if transaction_code == 6571 then
    return true
  end

  -- Circuit Check Message
  if transaction_code == 6541 then
    return true
  end

  -- Spread Combination Master Change Message
  if transaction_code == 7309 then
    return true
  end

  -- Spread Combination Master Change Message
  if transaction_code == 7341 then
    return true
  end

  -- System Information Broadcast Message
  if transaction_code == 7206 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for NseIndia NseFo Broadcast NnfBcast 9.51 (Udp)
local function omi_nseindia_nsefo_broadcast_nnfbcast_v9_51_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nsefo_broadcast_nnfbcast_v9_51.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nseindia_nsefo_broadcast_nnfbcast_v9_51.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nsefo_broadcast_nnfbcast_v9_51
  omi_nseindia_nsefo_broadcast_nnfbcast_v9_51.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for NseIndia NseFo Broadcast NnfBcast 9.51
omi_nseindia_nsefo_broadcast_nnfbcast_v9_51:register_heuristic("udp", omi_nseindia_nsefo_broadcast_nnfbcast_v9_51_udp_heuristic)

-- Register NseIndia NseFo Broadcast NnfBcast 9.51 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nseindia_nsefo_broadcast_nnfbcast_v9_51)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 9.51
--   Date: Wednesday, November 4, 2026
--   Specification: TP_FO_Trimmed_NNF_PROTOCOL_9.51_20261104171914.pdf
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
