-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- NseIndia NseSlbm Broadcast NnfBcast 2.7 Protocol
local omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7 = Proto("Omi.NseIndia.NseSlbm.Broadcast.NnfBcast.v2.7", "NseIndia NseSlbm Broadcast NnfBcast 2.7")

-- Protocol table
local nseindia_nseslbm_broadcast_nnfbcast_v2_7 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseSlbm Broadcast NnfBcast 2.7 Fields
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.action_code = ProtoField.new("Action Code", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.actioncode", ftypes.STRING, nil, nil, nil, "Action taken")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.agm = ProtoField.new("Agm", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.agm", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Annual general meeting")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.allow_recall = ProtoField.new("Allow Recall", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.allowrecall", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "The recall order is eligible for the contract")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.allow_repay = ProtoField.new("Allow Repay", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.allowrepay", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "The repay order is eligible for the contract")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.alpha_char = ProtoField.new("Alpha Char", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.alphachar", ftypes.STRING, nil, nil, nil, "First two characters of Symbol when the message carries one")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.aon = ProtoField.new("Aon", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.aon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Orders have the all or none attribute set")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction = ProtoField.new("Auction", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.auction", ftypes.INT16, nil, nil, nil, "Market status of the auction market")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_number = ProtoField.new("Auction Number", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.auctionnumber", ftypes.INT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_price = ProtoField.new("Auction Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.auctionprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the auction trade took place")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_qty = ProtoField.new("Auction Qty", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.auctionqty", ftypes.INT32, nil, nil, nil, "Quantity of securities auctioned")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_quantity = ProtoField.new("Auction Quantity", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.auctionquantity", ftypes.INT32, nil, nil, nil, "Quantity at which the auction takes place, else zero")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_status = ProtoField.new("Auction Status", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.auctionstatus", ftypes.INT16, nil, nil, nil, "Status of the auction")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_status_char = ProtoField.new("Auction Status Char", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.auctionstatuschar", ftypes.STRING, nil, nil, nil, "Status of the auction")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.average_trade_price = ProtoField.new("Average Trade Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.averagetradeprice", ftypes.DOUBLE, nil, nil, nil, "Average price of all the trades in the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bb_buy_sell_flag = ProtoField.new("Bb Buy Sell Flag", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bbbuysellflag", ftypes.INT16, nil, nil, nil, "Buy back buy sell flag")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bb_total_buy_flag = ProtoField.new("Bb Total Buy Flag", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bbtotalbuyflag", ftypes.INT16, nil, nil, nil, "Whether there is a buy back order on the buy side")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bb_total_sell_flag = ProtoField.new("Bb Total Sell Flag", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bbtotalsellflag", ftypes.INT16, nil, nil, nil, "Currently set to zero")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bc_seq_no = ProtoField.new("Bc Seq No", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bcseqno", ftypes.INT32, nil, nil, nil, "Broadcast sequence number, used to detect a gap in the stream")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bcast_header = ProtoField.new("Bcast Header", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bcastheader", ftypes.STRING, nil, nil, nil, "BCAST_HEADER")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bcast_market_type = ProtoField.new("Bcast Market Type", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bcastmarkettype", ftypes.STRING, nil, nil, nil, "Market the broadcast belongs to, 2 for Futures and Options")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bcast_pack_data = ProtoField.new("Bcast Pack Data", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bcastpackdata", ftypes.STRING, nil, nil, nil, "BcastPackData sequential packing envelope")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bcast_reserved = ProtoField.new("Bcast Reserved", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bcastreserved", ftypes.BYTES, nil, nil, nil, "Ignored, the header begins at the ninth byte")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.best_buy_price = ProtoField.new("Best Buy Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bestbuyprice", ftypes.DOUBLE, nil, nil, nil, "Best buy price, the highest price for a buy auction")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.best_sell_price = ProtoField.new("Best Sell Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bestsellprice", ftypes.DOUBLE, nil, nil, nil, "Best sell price, the lowest price for a sell auction")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.board_lot_quantity = ProtoField.new("Board Lot Quantity", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.boardlotquantity", ftypes.INT32, nil, nil, nil, "Board lot quantity; a regular lot order quantity must be a multiple of it")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bonus = ProtoField.new("Bonus", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bonus", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.book_closure_end_date_utc = ProtoField.new("Book Closure End Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bookclosureenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the record books of the company end")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.book_closure_end_date = ProtoField.new("Book Closure End Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bookclosureenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the record books of the company end")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.book_closure_start_date_utc = ProtoField.new("Book Closure Start Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bookclosurestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the record books of the company start")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.book_closure_start_date = ProtoField.new("Book Closure Start Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.bookclosurestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the record books of the company start")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.book_type = ProtoField.new("Book Type", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.booktype", ftypes.INT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.books_merged = ProtoField.new("Books Merged", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.booksmerged", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.branch_number = ProtoField.new("Branch Number", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.branchnumber", ftypes.INT16, nil, nil, nil, "Branch number of the trader or broker")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_data = ProtoField.new("Broadcast Data", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.broadcastdata", ftypes.STRING, nil, nil, nil, "Broadcast data, inflated first when it arrives compressed")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_destination = ProtoField.new("Broadcast Destination", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.broadcastdestination", ftypes.STRING, nil, nil, nil, "Destination of a broadcast message, packed into 2 bytes")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_message = ProtoField.new("Broadcast Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.broadcastmessage", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_message_length = ProtoField.new("Broadcast Message Length", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.broadcastmessagelength", ftypes.INT16, nil, nil, nil, "Length of the broadcast message")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broker_code = ProtoField.new("Broker Code", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.brokercode", ftypes.STRING, nil, nil, nil, "Broker about to exceed or exceeding its turnover limit, or reactivated")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broker_id = ProtoField.new("Broker Id", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.brokerid", ftypes.STRING, nil, nil, nil, "Trading member ID, set to blanks")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broker_name = ProtoField.new("Broker Name", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.brokername", ftypes.STRING, nil, nil, nil, "Name of the broker, set to blanks")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broker_number = ProtoField.new("Broker Number", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.brokernumber", ftypes.STRING, nil, nil, nil, "Trading member ID of the broker")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buy = ProtoField.new("Buy", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.buy", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buy_price = ProtoField.new("Buy Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.buyprice", ftypes.DOUBLE, nil, nil, nil, "Price of the best buy order")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buy_volume = ProtoField.new("Buy Volume", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.buyvolume", ftypes.INT32, nil, nil, nil, "Quantity of the best buy order")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buybackdata = ProtoField.new("Buybackdata", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.buybackdata", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.cday_cum_vol = ProtoField.new("Cday Cum Vol", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.cdaycumvol", ftypes.DOUBLE, nil, nil, nil, "Current day's cumulative volume")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.cday_high_price = ProtoField.new("Cday High Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.cdayhighprice", ftypes.DOUBLE, nil, nil, nil, "Current day's high price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.cday_low_price = ProtoField.new("Cday Low Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.cdaylowprice", ftypes.DOUBLE, nil, nil, nil, "Current day's low price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.cday_wt_avg = ProtoField.new("Cday Wt Avg", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.cdaywtavg", ftypes.DOUBLE, nil, nil, nil, "Current day's weighted average price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.closing_index = ProtoField.new("Closing Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.closingindex", ftypes.INT32, nil, nil, nil, "Previous day's closing index while the market is open, today's after the batch")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.closing_price = ProtoField.new("Closing Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.closingprice", ftypes.DOUBLE, nil, nil, nil, "Closing price of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.competitor_period = ProtoField.new("Competitor Period", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.competitorperiod", ftypes.INT16, nil, nil, nil, "Default competitor period for auction")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.compression_length = ProtoField.new("Compression Length", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.compressionlength", ftypes.INT16, nil, nil, nil, "Length after compression, zero when the data is uncompressed")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.corporate_action_indicator = ProtoField.new("Corporate Action Indicator", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.corporateactionindicator", ftypes.STRING, nil, nil, nil, "Corporate action")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.counter_broker_code = ProtoField.new("Counter Broker Code", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.counterbrokercode", ftypes.STRING, nil, nil, nil, "Not in use")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.credit_rating = ProtoField.new("Credit Rating", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.creditrating", ftypes.STRING, nil, nil, nil, "Credit rating of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.default_settlement_period_auction = ProtoField.new("Default Settlement Period Auction", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.defaultsettlementperiodauction", ftypes.INT16, nil, nil, nil, "Default settlement period of the auction market")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.default_settlement_period_normal = ProtoField.new("Default Settlement Period Normal", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.defaultsettlementperiodnormal", ftypes.INT16, nil, nil, nil, "Default settlement period of the normal market")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.default_settlement_period_spot = ProtoField.new("Default Settlement Period Spot", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.defaultsettlementperiodspot", ftypes.INT16, nil, nil, nil, "Default settlement period of the spot market")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.delete_flag = ProtoField.new("Delete Flag", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.deleteflag", ftypes.STRING, nil, nil, nil, "Whether the security is deleted")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.disclosed_quantity_percent_allowed = ProtoField.new("Disclosed Quantity Percent Allowed", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.disclosedquantitypercentallowed", ftypes.INT16, nil, nil, nil, "Disclosed quantity allowed, as a percentage of the total quantity")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.dividend = ProtoField.new("Dividend", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.dividend", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.egm = ProtoField.new("Egm", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.egm", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Extraordinary general meeting")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.eligibility = ProtoField.new("Eligibility", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.eligibility", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "The security is allowed to trade in the market")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.eligiblity_indicators = ProtoField.new("Eligiblity Indicators", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.eligiblityindicators", ftypes.STRING, nil, nil, nil, "Order attributes a security allows, packed into 2 bytes")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.end_date_utc = ProtoField.new("End Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.enddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "End date of the buy back period")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.end_date = ProtoField.new("End Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.enddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "End date of the buy back period")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.error_code = ProtoField.new("Error Code", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.errorcode", ftypes.INT16, nil, nil, nil, "Zero on broadcast messages")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.expiry_date_utc = ProtoField.new("Expiry Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.expirydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Last date of trading before any corporate action")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.expiry_date = ProtoField.new("Expiry Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.expirydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Last date of trading before any corporate action")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.expulsion_date_utc = ProtoField.new("Expulsion Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.expulsiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of expulsion")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.expulsion_date = ProtoField.new("Expulsion Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.expulsiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of expulsion")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.face_value = ProtoField.new("Face Value", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.facevalue", ftypes.INT32, nil, nil, nil, "Face value of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.fill_price = ProtoField.new("Fill Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.fillprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the order traded")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.fill_volume = ProtoField.new("Fill Volume", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.fillvolume", ftypes.INT32, nil, nil, nil, "Quantity of the security traded")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.filler = ProtoField.new("Filler", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.filler", ftypes.BYTES)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.filler_2 = ProtoField.new("Filler 2", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.filler2", ftypes.BYTES, nil, nil, nil, "Padding, documented as Byte but eight bytes wide")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.final = ProtoField.new("Final", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.final", ftypes.STRING, nil, nil, nil, "Whether it is the final auction trade")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.freeze_percent = ProtoField.new("Freeze Percent", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.freezepercent", ftypes.INT16, nil, nil, nil, "Volume freeze percent")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.high_index_value = ProtoField.new("High Index Value", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.highindexvalue", ftypes.INT32, nil, nil, nil, "Day's highest index value")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.high_price = ProtoField.new("High Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.highprice", ftypes.DOUBLE, nil, nil, nil, "Highest trade price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.index_name = ProtoField.new("Index Name", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.indexname", ftypes.STRING, nil, nil, nil, "Name of the index")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.index_value = ProtoField.new("Index Value", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.indexvalue", ftypes.INT32, nil, nil, nil, "Online market index value at the time of broadcast")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.indicators_reserved_1113 = ProtoField.new("Indicators Reserved 1113", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.indicatorsreserved1113", ftypes.UINT16, nil, base.DEC, 0x1C00, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.indicators_reserved_18 = ProtoField.new("Indicators Reserved 18", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.indicatorsreserved18", ftypes.UINT16, nil, base.DEC, 0x00FF, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.indices = ProtoField.new("Indices", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.indices", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.industry_indices = ProtoField.new("Industry Indices", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.industryindices", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.initiator_price = ProtoField.new("Initiator Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.initiatorprice", ftypes.DOUBLE, nil, nil, nil, "Price of the initiator's auction order, else zero")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.initiator_quantity = ProtoField.new("Initiator Quantity", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.initiatorquantity", ftypes.INT32, nil, nil, nil, "Quantity of the initiator's auction order, else zero")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.initiator_type = ProtoField.new("Initiator Type", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.initiatortype", ftypes.INT16, nil, nil, nil, "Whether the auction was initiated by a trader or by control")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.instrument_type = ProtoField.new("Instrument Type", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.instrumenttype", ftypes.INT16, nil, nil, nil, "Instrument type of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interactive_mbo_data = ProtoField.new("Interactive Mbo Data", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.interactivembodata", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interactive_only_mbp_data = ProtoField.new("Interactive Only Mbp Data", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.interactiveonlymbpdata", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interest = ProtoField.new("Interest", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.interest", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interest_payment_date_utc = ProtoField.new("Interest Payment Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.interestpaymentdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Interest payment date of the issue")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interest_payment_date = ProtoField.new("Interest Payment Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.interestpaymentdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Interest payment date of the issue")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.isin_number = ProtoField.new("Isin Number", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.isinnumber", ftypes.STRING, nil, nil, nil, "ISIN number of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issue_maturity_date_utc = ProtoField.new("Issue Maturity Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.issuematuritydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Maturity date of the issue")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issue_maturity_date = ProtoField.new("Issue Maturity Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.issuematuritydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Maturity date of the issue")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issue_rate = ProtoField.new("Issue Rate", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.issuerate", ftypes.INT16, nil, nil, nil, "Price of the issue")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issue_start_date_utc = ProtoField.new("Issue Start Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.issuestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of issue of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issue_start_date = ProtoField.new("Issue Start Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.issuestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of issue of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issued_capital = ProtoField.new("Issued Capital", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.issuedcapital", ftypes.DOUBLE, nil, nil, nil, "Issue size of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.l_ife_time_low = ProtoField.new("L Ife Time Low", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lifetimelow", ftypes.DOUBLE, nil, nil, nil, "Lowest trade price in the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_less = ProtoField.new("Last Trade Less", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lasttradeless", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Latest trade less than the previous last traded price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_more = ProtoField.new("Last Trade More", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lasttrademore", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Latest trade greater than the previous last traded price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_price = ProtoField.new("Last Trade Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lasttradeprice", ftypes.DOUBLE, nil, nil, nil, "Latest trade price of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_quantity = ProtoField.new("Last Trade Quantity", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lasttradequantity", ftypes.INT32, nil, nil, nil, "Quantity of the last trade in the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_time_utc = ProtoField.new("Last Trade Time", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lasttradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time of the last trade in the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_time = ProtoField.new("Last Trade Time", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lasttradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time of the last trade in the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_traded_price = ProtoField.new("Last Traded Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lasttradedprice", ftypes.DOUBLE, nil, nil, nil, "Price of the latest trade in the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.life_time_high = ProtoField.new("Life Time High", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lifetimehigh", ftypes.DOUBLE, nil, nil, nil, "Highest trade price in the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.listing_date_utc = ProtoField.new("Listing Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.listingdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of listing")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.listing_date = ProtoField.new("Listing Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.listingdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of listing")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.local_update_date_time_utc = ProtoField.new("Local Update Date Time", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.localupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Local database update date and time")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.local_update_date_time = ProtoField.new("Local Update Date Time", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.localupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Local database update date and time")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.log_time_utc = ProtoField.new("Log Time", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.logtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated by the trading system")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.log_time = ProtoField.new("Log Time", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.logtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated by the trading system")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.low_index_value = ProtoField.new("Low Index Value", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lowindexvalue", ftypes.INT32, nil, nil, nil, "Day's lowest index value")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.low_price = ProtoField.new("Low Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.lowprice", ftypes.DOUBLE, nil, nil, nil, "Lowest trade price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_capitalisation = ProtoField.new("Market Capitalisation", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketcapitalisation", ftypes.DOUBLE, nil, nil, nil, "Market capitalisation of the securities in the index")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_index = ProtoField.new("Market Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketindex", ftypes.INT32, nil, nil, nil, "Current market index")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_index_value = ProtoField.new("Market Index Value", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketindexvalue", ftypes.INT32, nil, nil, nil, "Value of the market index")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_statistics_data = ProtoField.new("Market Statistics Data", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketstatisticsdata", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_type = ProtoField.new("Market Type", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.markettype", ftypes.INT16, nil, nil, nil, "Type of market")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_wise_information = ProtoField.new("Market Wise Information", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketwiseinformation", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.marketwatchbroadcast = ProtoField.new("Marketwatchbroadcast", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketwatchbroadcast", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.maximum_gtc_days = ProtoField.new("Maximum Gtc Days", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.maximumgtcdays", ftypes.INT16, nil, nil, nil, "Maximum number of days after which a Good Till Cancelled order is cancelled")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbo_information = ProtoField.new("Mbo Information", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.mboinformation", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbo_mbp_indicator = ProtoField.new("Mbo Mbp Indicator", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.mbombpindicator", ftypes.STRING, nil, nil, nil, "Buy, sell and last trade direction flags, packed into 2 bytes")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbp_indicator = ProtoField.new("Mbp Indicator", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.mbpindicator", ftypes.STRING, nil, nil, nil, "Buy, sell and last trade direction flags, packed into 2 bytes")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbp_information = ProtoField.new("Mbp Information", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.mbpinformation", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.message_length = ProtoField.new("Message Length", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.messagelength", ftypes.INT16, nil, nil, nil, "Length of the entire message including the broadcast header")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.message_type = ProtoField.new("Message Type", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.messagetype", ftypes.STRING, nil, nil, nil, "Header, report data, depository data or trailer")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mf = ProtoField.new("Mf", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.mf", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Minimum fill")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.min_fill_qty = ProtoField.new("Min Fill Qty", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.minfillqty", ftypes.INT32, nil, nil, nil, "Minimum fill quantity")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.minimum_fill = ProtoField.new("Minimum Fill", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.minimumfill", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Orders have the minimum fill attribute set")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.name = ProtoField.new("Name", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.name", ftypes.STRING, nil, nil, nil, "Security name")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.net_change_indicator = ProtoField.new("Net Change Indicator", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.netchangeindicator", ftypes.STRING, nil, nil, nil, "Direction of the change of the order price from the last traded price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.net_id = ProtoField.new("Net Id", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.netid", ftypes.STRING, nil, nil, nil, "Identifies the segment, 2 for Equity Derivative")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.net_price_change_from_closing_price = ProtoField.new("Net Price Change From Closing Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.netpricechangefromclosingprice", ftypes.DOUBLE, nil, nil, nil, "Net change between the order price and the last traded price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_delivery_end_date_utc = ProtoField.new("No Delivery End Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.nodeliveryenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date physical delivery of share certificates resumes after book closure")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_delivery_end_date = ProtoField.new("No Delivery End Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.nodeliveryenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date physical delivery of share certificates resumes after book closure")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_delivery_start_date_utc = ProtoField.new("No Delivery Start Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.nodeliverystartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date physical delivery of share certificates stops for book closure")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_delivery_start_date = ProtoField.new("No Delivery Start Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.nodeliverystartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date physical delivery of share certificates stops for book closure")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_of_downmoves = ProtoField.new("No Of Downmoves", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.noofdownmoves", ftypes.INT32, nil, nil, nil, "Number of times the index moved down")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_of_records = ProtoField.new("No Of Records", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.noofrecords", ftypes.INT16, nil, nil, nil, "Number of securities sent")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_of_upmoves = ProtoField.new("No Of Upmoves", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.noofupmoves", ftypes.INT32, nil, nil, nil, "Number of times the index moved up")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.normal = ProtoField.new("Normal", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.normal", ftypes.INT16, nil, nil, nil, "Market status of the normal market")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.number_of_orders = ProtoField.new("Number Of Orders", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.numberoforders", ftypes.INT16, nil, nil, nil, "Number of orders at the price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.number_of_packets = ProtoField.new("Number Of Packets", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.numberofpackets", ftypes.INT16, nil, nil, nil, "Number of packets sequentially packed in this datagram")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.number_of_records = ProtoField.new("Number Of Records", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.numberofrecords", ftypes.INT16, nil, nil, nil, "Number of records of the structure TOKEN AND ELIGIBILITY")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.number_of_records_long = ProtoField.new("Number Of Records Long", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.numberofrecordslong", ftypes.INT32, nil, nil, nil, "Number of data packets sent in the bhav copy")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.oddlot = ProtoField.new("Oddlot", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.oddlot", ftypes.INT16, nil, nil, nil, "Market status of the odd lot market")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.open_price = ProtoField.new("Open Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.openprice", ftypes.DOUBLE, nil, nil, nil, "Open price of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.opening_index = ProtoField.new("Opening Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.openingindex", ftypes.INT32, nil, nil, nil, "Opening index value at market open")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.opening_price = ProtoField.new("Opening Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.openingprice", ftypes.DOUBLE, nil, nil, nil, "Open price of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.outage_status = ProtoField.new("Outage Status", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.outagestatus", ftypes.INT16, nil, nil, nil, "Start or end of the outage")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participant_id = ProtoField.new("Participant Id", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.participantid", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participant_name = ProtoField.new("Participant Name", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.participantname", ftypes.STRING, nil, nil, nil, "Name of the participant that changed")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participant_status = ProtoField.new("Participant Status", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.participantstatus", ftypes.STRING, nil, nil, nil, "Status of the participant")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participant_update_date_time_utc = ProtoField.new("Participant Update Date Time", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.participantupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the participant information changed, in seconds from January 1 1980")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participant_update_date_time = ProtoField.new("Participant Update Date Time", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.participantupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the participant information changed, in seconds from January 1 1980")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participate_in_market_index = ProtoField.new("Participate In Market Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.participateinmarketindex", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "The security participates in the market index")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.pday_cum_vol = ProtoField.new("Pday Cum Vol", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.pdaycumvol", ftypes.DOUBLE, nil, nil, nil, "Previous day cumulative volume")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.pday_high_price = ProtoField.new("Pday High Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.pdayhighprice", ftypes.DOUBLE, nil, nil, nil, "Previous day's high price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.pday_low_price = ProtoField.new("Pday Low Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.pdaylowprice", ftypes.DOUBLE, nil, nil, nil, "Previous day's low price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.pday_wt_avg = ProtoField.new("Pday Wt Avg", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.pdaywtavg", ftypes.DOUBLE, nil, nil, nil, "Previous day's weighted average price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.percent_change = ProtoField.new("Percent Change", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.percentchange", ftypes.INT32, nil, nil, nil, "Percent change against yesterday's closing index")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.permitted_to_trade = ProtoField.new("Permitted To Trade", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.permittedtotrade", ftypes.INT16, nil, nil, nil, "Whether the security is permitted to trade")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.previous_close_price = ProtoField.new("Previous Close Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.previouscloseprice", ftypes.DOUBLE, nil, nil, nil, "Previous day's closing price of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.price = ProtoField.new("Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.purpose = ProtoField.new("Purpose", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.purpose", ftypes.STRING, nil, nil, nil, "Corporate action flags, packed into 2 bytes")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.qty = ProtoField.new("Qty", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.qty", ftypes.INT32, nil, nil, nil, "Quantity of the order")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.quantity = ProtoField.new("Quantity", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.quantity", ftypes.INT32, nil, nil, nil, "Quantity at the price")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.re_admission_date_utc = ProtoField.new("Re Admission Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.readmissiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of readmission")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.re_admission_date = ProtoField.new("Re Admission Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.readmissiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of readmission")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.record_date_utc = ProtoField.new("Record Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.recorddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of record changed")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.record_date = ProtoField.new("Record Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.recorddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of record changed")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.remark = ProtoField.new("Remark", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.remark", ftypes.STRING, nil, nil, nil, "Remarks")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.report_date_utc = ProtoField.new("Report Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reportdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.report_date = ProtoField.new("Report Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reportdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.report_header_body = ProtoField.new("Report Header Body", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reportheaderbody", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.report_statistics_body = ProtoField.new("Report Statistics Body", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reportstatisticsbody", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.report_trailer_body = ProtoField.new("Report Trailer Body", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reporttrailerbody", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_0 = ProtoField.new("Reserved 0", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved0", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_1 = ProtoField.new("Reserved 1", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_110 = ProtoField.new("Reserved 110", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved110", ftypes.UINT16, nil, base.DEC, 0x03FF, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_112 = ProtoField.new("Reserved 112", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved112", ftypes.UINT16, nil, base.DEC, 0x0FFF, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_113 = ProtoField.new("Reserved 113", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved113", ftypes.UINT16, nil, base.DEC, 0x1FFF, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_114 = ProtoField.new("Reserved 114", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved114", ftypes.UINT16, nil, base.DEC, 0x3FFF, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_115 = ProtoField.new("Reserved 115", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved115", ftypes.UINT16, nil, base.DEC, 0x7FFF, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_17 = ProtoField.new("Reserved 17", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved17", ftypes.UINT8, nil, base.DEC, 0x7F, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_18 = ProtoField.new("Reserved 18", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved18", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_19 = ProtoField.new("Reserved 19", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved19", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_2 = ProtoField.new("Reserved 2", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_200 = ProtoField.new("Reserved 200", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved200", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_4 = ProtoField.new("Reserved 4", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reverse_leg_settl_date_utc = ProtoField.new("Reverse Leg Settl Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reverselegsettldate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Reverse leg settlement date of the contract")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reverse_leg_settl_date = ProtoField.new("Reverse Leg Settl Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.reverselegsettldate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Reverse leg settlement date of the contract")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.rights = ProtoField.new("Rights", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.rights", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.sec_info = ProtoField.new("Sec Info", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.secinfo", ftypes.STRING, nil, nil, nil, "SEC_INFO")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_eligibility_flags = ProtoField.new("Security Eligibility Flags", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.securityeligibilityflags", ftypes.STRING, nil, nil, nil, "Eligibility of a security in one market, packed into 1 byte")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_eligibility_per_market = ProtoField.new("Security Eligibility Per Market", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.securityeligibilitypermarket", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_eligible_indicators = ProtoField.new("Security Eligible Indicators", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.securityeligibleindicators", ftypes.STRING, nil, nil, nil, "Order attributes the system allows, packed into 2 bytes")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_status_per_market = ProtoField.new("Security Status Per Market", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.securitystatuspermarket", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.sell = ProtoField.new("Sell", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.sell", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.sell_price = ProtoField.new("Sell Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.sellprice", ftypes.DOUBLE, nil, nil, nil, "Price of the best sell order")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.sell_volume = ProtoField.new("Sell Volume", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.sellvolume", ftypes.INT32, nil, nil, nil, "Quantity of the best sell order")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.series = ProtoField.new("Series", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.series", ftypes.STRING, nil, nil, nil, "Series of a security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.settlement_period = ProtoField.new("Settlement Period", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.settlementperiod", ftypes.INT16, nil, nil, nil, "Settlement period defaulted by the exchange")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.solicitor_period = ProtoField.new("Solicitor Period", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.solicitorperiod", ftypes.INT16, nil, nil, nil, "Default solicitor period for auction")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.spot = ProtoField.new("Spot", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.spot", ftypes.INT16, nil, nil, nil, "Market status of the spot market")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.st_auction_inq_info = ProtoField.new("St Auction Inq Info", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.stauctioninqinfo", ftypes.STRING, nil, nil, nil, "ST_AUCTION_INQ_INFO")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.st_mbo_mbp_terms = ProtoField.new("St Mbo Mbp Terms", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.stmbombpterms", ftypes.STRING, nil, nil, nil, "Minimum fill and all or none terms, packed into 2 bytes")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.start_date_utc = ProtoField.new("Start Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.startdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start date of the buy back period")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.start_date = ProtoField.new("Start Date", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.startdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start date of the buy back period")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.status = ProtoField.new("Status", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.status", ftypes.INT16, nil, nil, nil, "Start or end of the outage")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.stream_number = ProtoField.new("Stream Number", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.streamnumber", ftypes.INT16, nil, nil, nil, "Impacted stream number, or zero when all streams are impacted")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.symbol = ProtoField.new("Symbol", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.symbol", ftypes.STRING, nil, nil, nil, "Symbol of a security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.terminal_idle_time = ProtoField.new("Terminal Idle Time", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.terminalidletime", ftypes.INT16, nil, nil, nil, "Idle time of the trader workstation")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.tick_size = ProtoField.new("Tick Size", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.ticksize", ftypes.DOUBLE, nil, nil, nil, "Tick size; order and trigger prices must be a multiple of it")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.ticker_index_information = ProtoField.new("Ticker Index Information", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tickerindexinformation", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.time_stamp_2 = ProtoField.new("Time Stamp 2", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.timestamp2", ftypes.STRING, nil, nil, nil, "Time the message reached the gateway")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.token = ProtoField.new("Token", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.token", ftypes.INT32, nil, nil, nil, "Token of the security being updated, unique to a symbol and series")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.token_and_eligibility = ProtoField.new("Token And Eligibility", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tokenandeligibility", ftypes.STRING)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_buy_qty = ProtoField.new("Total Buy Qty", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.totalbuyqty", ftypes.INT32, nil, nil, nil, "Total buy quantity for the auction")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_buy_quantity = ProtoField.new("Total Buy Quantity", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.totalbuyquantity", ftypes.DOUBLE, nil, nil, nil, "Total quantity of buy orders in the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_quantity_traded = ProtoField.new("Total Quantity Traded", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.totalquantitytraded", ftypes.INT32, nil, nil, nil, "Total quantity of the security traded today")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_sell_qty = ProtoField.new("Total Sell Qty", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.totalsellqty", ftypes.INT32, nil, nil, nil, "Total sell quantity for the auction")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_sell_quantity = ProtoField.new("Total Sell Quantity", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.totalsellquantity", ftypes.DOUBLE, nil, nil, nil, "Total quantity of sell orders in the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_value_traded = ProtoField.new("Total Value Traded", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.totalvaluetraded", ftypes.DOUBLE, nil, nil, nil, "Total value of the securities traded")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trade_number = ProtoField.new("Trade Number", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tradenumber", ftypes.INT32, nil, nil, nil, "Trade in which the broker last traded")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trade_price = ProtoField.new("Trade Price", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Price of the trade")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trade_volume = ProtoField.new("Trade Volume", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tradevolume", ftypes.INT32, nil, nil, nil, "Trade quantity of the trade")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trader_id = ProtoField.new("Trader Id", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.traderid", ftypes.INT32, nil, nil, nil, "Trader of the order")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trader_name = ProtoField.new("Trader Name", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tradername", ftypes.STRING, nil, nil, nil, "Name of the trader, set to blanks")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trader_number = ProtoField.new("Trader Number", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tradernumber", ftypes.INT32, nil, nil, nil, "Trader or user ID, set to zero")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trader_ws = ProtoField.new("Trader Ws", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.traderws", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "The message is for the trader workstation")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trading_status = ProtoField.new("Trading Status", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tradingstatus", ftypes.INT16, nil, nil, nil, "Trading status of the security")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.transaction_code = ProtoField.new("Transaction Code", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.transactioncode", ftypes.INT16, nil, nil, nil, "Type of broadcast message")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.user_type = ProtoField.new("User Type", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.usertype", ftypes.INT16, nil, nil, nil, "Type of user, set to minus one")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.volume_freeze_percent = ProtoField.new("Volume Freeze Percent", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.volumefreezepercent", ftypes.INT16, nil, nil, nil, "Turnover percentage at which the broker is deactivated")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.volume_traded_today = ProtoField.new("Volume Traded Today", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.volumetradedtoday", ftypes.INT32, nil, nil, nil, "Total quantity of the security traded today")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.warning_percent = ProtoField.new("Warning Percent", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.warningpercent", ftypes.INT16, nil, nil, nil, "Turnover percentage at which a warning is broadcast to all traders")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.warning_type = ProtoField.new("Warning Type", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.warningtype", ftypes.INT16, nil, nil, nil, "Whether the turnover limit is about to be exceeded or exceeded")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.yearly_high = ProtoField.new("Yearly High", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.yearlyhigh", ftypes.INT32, nil, nil, nil, "Highest index in the year")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.yearly_low = ProtoField.new("Yearly Low", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.yearlylow", ftypes.INT32, nil, nil, nil, "Lowest index in the year")

-- NseIndia NseSlbm Broadcast NnfBcast 2.7 Framing
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.packed_packet = ProtoField.new("Packed Packet", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.packedpacket", ftypes.STRING, nil, nil, nil, "One sequentially packed broadcast packet")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.packet = ProtoField.new("Packet", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.packet", ftypes.STRING, nil, nil, nil, "NnfBcast Udp datagram")

-- NseIndia NseSlbm Broadcast 2.7 Application Messages
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_activity_message = ProtoField.new("Auction Activity Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.auctionactivitymessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_AUCTION_INQUIRY_OUT for any auction related activity in CM")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_buy_back_information_message = ProtoField.new("Broadcast Buy Back Information Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.broadcastbuybackinformationmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_BUY_BACK every hour with the buy backs running that day; there is no buy back in SLBM")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_industry_index_message = ProtoField.new("Broadcast Industry Index Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.broadcastindustryindexmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_IND_INDICES with industry index values and names")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broker_reactivated_message = ProtoField.new("Broker Reactivated Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.brokerreactivatedmessage", ftypes.STRING, nil, nil, nil, "Sent as BROADCAST_BROKER_ACTIVATED when a deactivated broker is reactivated")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_in_security_master_message = ProtoField.new("Change In Security Master Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.changeinsecuritymastermessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_SECURITY_MSTR_CHG whenever a parameter of a security changes")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_in_system_status_parameters_message = ProtoField.new("Change In System Status Parameters Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.changeinsystemstatusparametersmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_SYSTEM_INFORMATION_OUT when global operating parameters or market status change")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_of_auction_status_message = ProtoField.new("Change Of Auction Status Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.changeofauctionstatusmessage", ftypes.STRING, nil, nil, nil, "Sent as BC_AUCTION_STATUS_CHANGE when the status of an auction in CM changes")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_of_security_status_message = ProtoField.new("Change Of Security Status Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.changeofsecuritystatusmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_SECURITY_STATUS_CHG when the status of a security changes")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_of_security_status_preopen_message = ProtoField.new("Change Of Security Status Preopen Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.changeofsecuritystatuspreopenmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_SECURITY_STATUS_CHG_PREOPEN")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_participant_status_message = ProtoField.new("Change Participant Status Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.changeparticipantstatusmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_PART_MSTR_CHG whenever there is a participant change")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.contingency_broadcast_message = ProtoField.new("Contingency Broadcast Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.contingencybroadcastmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_CONTI_MSG at the start and the end of an outage of one or more streams")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.general_message_broadcast_message = ProtoField.new("General Message Broadcast Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.generalmessagebroadcastmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_JRNL_VCT_MSG for a general message to all traders")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_by_order_market_by_price_update_message = ProtoField.new("Market By Order Market By Price Update Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketbyordermarketbypriceupdatemessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_MBO_MBP_UPDATE with the best buy and sell orders and prices")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_close_message = ProtoField.new("Market Close Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketclosemessage", ftypes.STRING, nil, nil, nil, "Sent as BC_CLOSE_MESSAGE when the market is closed")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_open_message = ProtoField.new("Market Open Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketopenmessage", ftypes.STRING, nil, nil, nil, "Sent as BC_OPEN_MESSAGE when the market is opened")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_statistics_report_message = ProtoField.new("Market Statistics Report Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketstatisticsreportmessage", ftypes.STRING, nil, nil, nil, "Sent as MARKET_STATS_REPORT_DATA for the security bhav copy: header, records and trailer")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_watch_update_message = ProtoField.new("Market Watch Update Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketwatchupdatemessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_MW_ROUND_ROBIN with the best buy and sell orders and the last trade")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.multiple_index_broadcast_message = ProtoField.new("Multiple Index Broadcast Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.multipleindexbroadcastmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_INDICES with the CM indices; SLBM itself broadcasts no index")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.normal_market_preopen_ended_message = ProtoField.new("Normal Market Preopen Ended Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.normalmarketpreopenendedmessage", ftypes.STRING, nil, nil, nil, "Sent as BC_NORMAL_MKT_PREOPEN_ENDED when the preopen period ends")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.only_market_by_price_update_message = ProtoField.new("Only Market By Price Update Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.onlymarketbypriceupdatemessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_ONLY_MBP with the best buy and sell prices")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.preopen_shutdown_message = ProtoField.new("Preopen Shutdown Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.preopenshutdownmessage", ftypes.STRING, nil, nil, nil, "Sent as BC_PREOPEN_SHUTDOWN_MSG when the market is preopened")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_open_message = ProtoField.new("Security Open Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.securityopenmessage", ftypes.STRING, nil, nil, nil, "Sent as SECURITY_OPEN_PRICE with the open price of a security when the market opens")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.ticker_and_market_index_message = ProtoField.new("Ticker And Market Index Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tickerandmarketindexmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_TICKER_AND_MKT_INDEX with ticker and market index information")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.turnover_limit_exceeded_message = ProtoField.new("Turnover Limit Exceeded Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.turnoverlimitexceededmessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_TURNOVER_EXCEEDED when a broker's turnover is about to exceed or has exceeded its limit")

-- NseIndia NseSlbm Broadcast 2.7 Session Messages
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_circuit_check_message = ProtoField.new("Broadcast Circuit Check Message", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.broadcastcircuitcheckmessage", ftypes.BYTES, nil, nil, nil, "A pulse showing the broadcast circuit is still there with no data to send")

-- NseIndia NseSlbm Broadcast NnfBcast 2.7 Generated Fields
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buybackdata_index = ProtoField.new("Buybackdata Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.buybackdataindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.indices_index = ProtoField.new("Indices Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.indicesindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.industry_indices_index = ProtoField.new("Industry Indices Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.industryindicesindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interactive_only_mbp_data_index = ProtoField.new("Interactive Only Mbp Data Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.interactiveonlymbpdataindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_statistics_data_index = ProtoField.new("Market Statistics Data Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketstatisticsdataindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_wise_information_index = ProtoField.new("Market Wise Information Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketwiseinformationindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.marketwatchbroadcast_index = ProtoField.new("Marketwatchbroadcast Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.marketwatchbroadcastindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbo_information_index = ProtoField.new("Mbo Information Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.mboinformationindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbp_information_index = ProtoField.new("Mbp Information Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.mbpinformationindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.packed_packet_index = ProtoField.new("Packed Packet Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.packedpacketindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_eligibility_per_market_index = ProtoField.new("Security Eligibility Per Market Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.securityeligibilitypermarketindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_status_per_market_index = ProtoField.new("Security Status Per Market Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.securitystatuspermarketindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.ticker_index_information_index = ProtoField.new("Ticker Index Information Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tickerindexinformationindex", ftypes.UINT16)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.token_and_eligibility_index = ProtoField.new("Token And Eligibility Index", "nseindia.nseslbm.broadcast.nnfbcast.v2.7.tokenandeligibilityindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- NseIndia NseSlbm Broadcast NnfBcast 2.7 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- NseIndia NseSlbm Broadcast NnfBcast 2.7 Element Dissection Options
show.application_messages = true
show.structs = true
show.padding = false
show.indexes = true

-- Register NseIndia NseSlbm Broadcast NnfBcast 2.7 Show Options
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_application_messages then
    show.application_messages = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_application_messages
  end
  if show.padding ~= omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_padding then
    show.padding = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_padding
  end
  if show.structs ~= omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_structs then
    show.structs = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_structs
  end
  if show.indexes ~= omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_indexes then
    show.indexes = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.show_indexes
  end
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format ~= omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.timestamp_format then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset = 0

  if hours then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset = -nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset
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
-- NseIndia NseSlbm Broadcast NnfBcast 2.7 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Action Code: Action taken

nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code = {}

-- Size: Action Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.size = 3

-- Display: Action Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.labels = {
  ["SYS"] = "Action Code: System (SYS)",
  ["AUI"] = "Action Code: Auction Initiation (AUI)",
  ["AUC"] = "Action Code: Auction Complete (AUC)",
  ["LIS"] = "Action Code: Listing (LIS)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.labels[value] or "Action Code: Unknown("..value..")"
end

-- Dissect: Action Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.action_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alpha Char: First two characters of Symbol when the message carries one

nseindia_nseslbm_broadcast_nnfbcast_v2_7.alpha_char = {}

-- Size: Alpha Char
nseindia_nseslbm_broadcast_nnfbcast_v2_7.alpha_char.size = 2

-- Display: Alpha Char
nseindia_nseslbm_broadcast_nnfbcast_v2_7.alpha_char.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Alpha Char: No Value"
  end

  return "Alpha Char: "..value
end

-- Dissect: Alpha Char
nseindia_nseslbm_broadcast_nnfbcast_v2_7.alpha_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.alpha_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.alpha_char.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Alpha Char: No Value"
  end

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.alpha_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction: Market status of the auction market

nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction = {}

-- Size: Auction
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.size = 2

-- Parse: Auction
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.parse = TvbRange.int

-- Display: Auction
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.labels = {
  [0] = "Auction: Preopen (0)",
  [1] = "Auction: Open (1)",
  [2] = "Auction: Closed (2)",
  [3] = "Auction: Preopen Ended (3)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.labels[value] or "Auction: Unknown("..value..")"
end

-- Dissect: Auction
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Number

nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number = {}

-- Size: Auction Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.size = 2

-- Parse: Auction Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.parse = TvbRange.int

-- Display: Auction Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.display = function(value)
  return "Auction Number: "..value
end

-- Dissect: Auction Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Price: Price at which the auction trade took place

nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price = {}

-- Size: Auction Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.size = 4

-- Parse: Auction Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.parse = TvbRange.int

-- Display: Auction Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.display = function(value)
  return "Auction Price: "..value
end

-- Translate: Auction Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.translate = function(raw)
  return raw/100
end

-- Dissect: Auction Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Qty: Quantity of securities auctioned

nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_qty = {}

-- Size: Auction Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_qty.size = 4

-- Parse: Auction Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_qty.parse = TvbRange.int

-- Display: Auction Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_qty.display = function(value)
  return "Auction Qty: "..value
end

-- Dissect: Auction Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_qty.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Quantity: Quantity at which the auction takes place, else zero

nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity = {}

-- Size: Auction Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.size = 4

-- Parse: Auction Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.parse = TvbRange.int

-- Display: Auction Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.display = function(value)
  return "Auction Quantity: "..value
end

-- Dissect: Auction Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Status: Status of the auction

nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status = {}

-- Size: Auction Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.size = 2

-- Parse: Auction Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.parse = TvbRange.int

-- Display: Auction Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.labels = {
  [1] = "Auction Status: Auction Pending Approval (1)",
  [2] = "Auction Status: Auction Pending (2)",
  [3] = "Auction Status: Open Competitor Period (3)",
  [4] = "Auction Status: Open Solicitor Period (4)",
  [5] = "Auction Status: Auction Matching (5)",
  [6] = "Auction Status: Auction Finished (6)",
  [7] = "Auction Status: Auction Cancelled (7)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.labels[value] or "Auction Status: Unknown("..value..")"
end

-- Dissect: Auction Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Status Char: Status of the auction

nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status_char = {}

-- Size: Auction Status Char
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status_char.size = 1

-- Parse: Auction Status Char
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status_char.parse = TvbRange.string

-- Display: Auction Status Char
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status_char.display = function(value)
  return "Auction Status Char: "..value
end

-- Dissect: Auction Status Char
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status_char.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status_char.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_status_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Trade Price: Average price of all the trades in the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price = {}

-- Size: Average Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.size = 4

-- Parse: Average Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.parse = TvbRange.int

-- Display: Average Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.display = function(value)
  return "Average Trade Price: "..value
end

-- Translate: Average Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Average Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.average_trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bb Buy Sell Flag: Buy back buy sell flag

nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_buy_sell_flag = {}

-- Size: Bb Buy Sell Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_buy_sell_flag.size = 2

-- Parse: Bb Buy Sell Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_buy_sell_flag.parse = TvbRange.int

-- Display: Bb Buy Sell Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_buy_sell_flag.display = function(value)
  return "Bb Buy Sell Flag: "..value
end

-- Dissect: Bb Buy Sell Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_buy_sell_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_buy_sell_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_buy_sell_flag.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_buy_sell_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bb_buy_sell_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bb Total Buy Flag: Whether there is a buy back order on the buy side

nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag = {}

-- Size: Bb Total Buy Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.size = 2

-- Parse: Bb Total Buy Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.parse = TvbRange.int

-- Display: Bb Total Buy Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.labels = {
  [0] = "Bb Total Buy Flag: No Buy Back Order (0)",
  [1] = "Bb Total Buy Flag: Buy Back Order (1)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.labels[value] or "Bb Total Buy Flag: Unknown("..value..")"
end

-- Dissect: Bb Total Buy Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bb_total_buy_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bb Total Sell Flag: Currently set to zero

nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag = {}

-- Size: Bb Total Sell Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.size = 2

-- Parse: Bb Total Sell Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.parse = TvbRange.int

-- Display: Bb Total Sell Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.display = function(value)
  return "Bb Total Sell Flag: "..value
end

-- Dissect: Bb Total Sell Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bb_total_sell_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bc Seq No: Broadcast sequence number, used to detect a gap in the stream

nseindia_nseslbm_broadcast_nnfbcast_v2_7.bc_seq_no = {}

-- Size: Bc Seq No
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bc_seq_no.size = 4

-- Parse: Bc Seq No
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bc_seq_no.parse = TvbRange.int

-- Display: Bc Seq No
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bc_seq_no.display = function(value)
  return "Bc Seq No: "..value
end

-- Dissect: Bc Seq No
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bc_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bc_seq_no.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bc_seq_no.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bc_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bc_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bcast Market Type: Market the broadcast belongs to, 2 for Futures and Options

nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_market_type = {}

-- Size: Bcast Market Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_market_type.size = 1

-- Parse: Bcast Market Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_market_type.parse = TvbRange.string

-- Display: Bcast Market Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_market_type.display = function(value)
  return "Bcast Market Type: "..value
end

-- Dissect: Bcast Market Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_market_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_market_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_market_type.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_market_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bcast_market_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bcast Reserved: Ignored, the header begins at the ninth byte

nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved = {}

-- Size: Bcast Reserved
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved.size = 7

-- Parse: Bcast Reserved
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved.parse = TvbRange.bytes

-- Display: Bcast Reserved
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved.display = function(value)
  return "Bcast Reserved: "..value
end

-- Dissect: Bcast Reserved
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved.parse(range):tohex(false, " ")
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bcast_reserved, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Buy Price: Best buy price, the highest price for a buy auction

nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price = {}

-- Size: Best Buy Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.size = 4

-- Parse: Best Buy Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.parse = TvbRange.int

-- Display: Best Buy Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.display = function(value)
  return "Best Buy Price: "..value
end

-- Translate: Best Buy Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.translate = function(raw)
  return raw/100
end

-- Dissect: Best Buy Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.best_buy_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Sell Price: Best sell price, the lowest price for a sell auction

nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price = {}

-- Size: Best Sell Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.size = 4

-- Parse: Best Sell Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.parse = TvbRange.int

-- Display: Best Sell Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.display = function(value)
  return "Best Sell Price: "..value
end

-- Translate: Best Sell Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.translate = function(raw)
  return raw/100
end

-- Dissect: Best Sell Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.best_sell_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Board Lot Quantity: Board lot quantity; a regular lot order quantity must be a multiple of it

nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity = {}

-- Size: Board Lot Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.size = 4

-- Parse: Board Lot Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.parse = TvbRange.int

-- Display: Board Lot Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.display = function(value)
  return "Board Lot Quantity: "..value
end

-- Dissect: Board Lot Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.board_lot_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Closure End Date: Date the record books of the company end

nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_end_date = {}

-- Size: Book Closure End Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_end_date.size = 4

-- Parse: Book Closure End Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_end_date.parse = TvbRange.int

-- Dissect: Book Closure End Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_end_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.book_closure_end_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.book_closure_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Closure Start Date: Date the record books of the company start

nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_start_date = {}

-- Size: Book Closure Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_start_date.size = 4

-- Parse: Book Closure Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_start_date.parse = TvbRange.int

-- Dissect: Book Closure Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.book_closure_start_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.book_closure_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Type

nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type = {}

-- Size: Book Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.size = 2

-- Parse: Book Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.parse = TvbRange.int

-- Display: Book Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.labels = {
  [1] = "Book Type: Regular Lot Order (1)",
  [2] = "Book Type: Special Terms Order (2)",
  [3] = "Book Type: Stop Loss Order (3)",
  [4] = "Book Type: Negotiated Order (4)",
  [5] = "Book Type: Odd Lot Order (5)",
  [6] = "Book Type: Spot Order (6)",
  [7] = "Book Type: Auction Order (7)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.labels[value] or "Book Type: Unknown("..value..")"
end

-- Dissect: Book Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Branch Number: Branch number of the trader or broker

nseindia_nseslbm_broadcast_nnfbcast_v2_7.branch_number = {}

-- Size: Branch Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.branch_number.size = 2

-- Parse: Branch Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.branch_number.parse = TvbRange.int

-- Display: Branch Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.branch_number.display = function(value)
  return "Branch Number: "..value
end

-- Dissect: Branch Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.branch_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.branch_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.branch_number.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.branch_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.branch_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broadcast Message

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message = {}

-- Size: Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.size = 239

-- Display: Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.display = function(value)
  return "Broadcast Message: "..value
end

-- Dissect: Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broadcast Message Length: Length of the broadcast message

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length = {}

-- Size: Broadcast Message Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.size = 2

-- Parse: Broadcast Message Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.parse = TvbRange.int

-- Display: Broadcast Message Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.display = function(value)
  return "Broadcast Message Length: "..value
end

-- Dissect: Broadcast Message Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Code: Broker about to exceed or exceeding its turnover limit, or reactivated

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_code = {}

-- Size: Broker Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_code.size = 5

-- Display: Broker Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_code.display = function(value)
  return "Broker Code: "..value
end

-- Dissect: Broker Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broker_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Id: Trading member ID, set to blanks

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_id = {}

-- Size: Broker Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_id.size = 5

-- Display: Broker Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Id: No Value"
  end

  return "Broker Id: "..value
end

-- Dissect: Broker Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Id: No Value"
  end

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broker_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Name: Name of the broker, set to blanks

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_name = {}

-- Size: Broker Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_name.size = 25

-- Display: Broker Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Name: No Value"
  end

  return "Broker Name: "..value
end

-- Dissect: Broker Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Name: No Value"
  end

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broker_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Number: Trading member ID of the broker

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_number = {}

-- Size: Broker Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_number.size = 5

-- Display: Broker Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_number.display = function(value)
  return "Broker Number: "..value
end

-- Dissect: Broker Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broker_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Price: Price of the best buy order

nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price = {}

-- Size: Buy Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.size = 4

-- Parse: Buy Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.parse = TvbRange.int

-- Display: Buy Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.display = function(value)
  return "Buy Price: "..value
end

-- Translate: Buy Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.translate = function(raw)
  return raw/100
end

-- Dissect: Buy Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buy_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Volume: Quantity of the best buy order

nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_volume = {}

-- Size: Buy Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_volume.size = 4

-- Parse: Buy Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_volume.parse = TvbRange.int

-- Display: Buy Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_volume.display = function(value)
  return "Buy Volume: "..value
end

-- Dissect: Buy Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_volume.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buy_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cday Cum Vol: Current day's cumulative volume

nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_cum_vol = {}

-- Size: Cday Cum Vol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_cum_vol.size = 8

-- Parse: Cday Cum Vol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_cum_vol.parse = TvbRange.float

-- Display: Cday Cum Vol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_cum_vol.display = function(value)
  return "Cday Cum Vol: "..string.format("%.0f", value)
end

-- Dissect: Cday Cum Vol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_cum_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_cum_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_cum_vol.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_cum_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.cday_cum_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cday High Price: Current day's high price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price = {}

-- Size: Cday High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.size = 4

-- Parse: Cday High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.parse = TvbRange.int

-- Display: Cday High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.display = function(value)
  return "Cday High Price: "..value
end

-- Translate: Cday High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.translate = function(raw)
  return raw/100
end

-- Dissect: Cday High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.cday_high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cday Low Price: Current day's low price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price = {}

-- Size: Cday Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.size = 4

-- Parse: Cday Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.parse = TvbRange.int

-- Display: Cday Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.display = function(value)
  return "Cday Low Price: "..value
end

-- Translate: Cday Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.translate = function(raw)
  return raw/100
end

-- Dissect: Cday Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.cday_low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cday Wt Avg: Current day's weighted average price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg = {}

-- Size: Cday Wt Avg
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.size = 4

-- Parse: Cday Wt Avg
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.parse = TvbRange.int

-- Display: Cday Wt Avg
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.display = function(value)
  return "Cday Wt Avg: "..value
end

-- Translate: Cday Wt Avg
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.translate = function(raw)
  return raw/100
end

-- Dissect: Cday Wt Avg
nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.cday_wt_avg, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Index: Previous day's closing index while the market is open, today's after the batch

nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_index = {}

-- Size: Closing Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_index.size = 4

-- Parse: Closing Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_index.parse = TvbRange.int

-- Display: Closing Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_index.display = function(value)
  return "Closing Index: "..value
end

-- Dissect: Closing Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_index.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_index.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_index.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.closing_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price: Closing price of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price = {}

-- Size: Closing Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.size = 4

-- Parse: Closing Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.parse = TvbRange.int

-- Display: Closing Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.display = function(value)
  return "Closing Price: "..value
end

-- Translate: Closing Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.translate = function(raw)
  return raw/100
end

-- Dissect: Closing Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Competitor Period: Default competitor period for auction

nseindia_nseslbm_broadcast_nnfbcast_v2_7.competitor_period = {}

-- Size: Competitor Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.competitor_period.size = 2

-- Parse: Competitor Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.competitor_period.parse = TvbRange.int

-- Display: Competitor Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.competitor_period.display = function(value)
  return "Competitor Period: "..value
end

-- Dissect: Competitor Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.competitor_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.competitor_period.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.competitor_period.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.competitor_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.competitor_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Compression Length: Length after compression, zero when the data is uncompressed

nseindia_nseslbm_broadcast_nnfbcast_v2_7.compression_length = {}

-- Size: Compression Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.compression_length.size = 2

-- Parse: Compression Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.compression_length.parse = TvbRange.int

-- Display: Compression Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.compression_length.display = function(value)
  return "Compression Length: "..value
end

-- Dissect: Compression Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.compression_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.compression_length.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.compression_length.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.compression_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.compression_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Corporate Action Indicator: Corporate action

nseindia_nseslbm_broadcast_nnfbcast_v2_7.corporate_action_indicator = {}

-- Size: Corporate Action Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.corporate_action_indicator.size = 4

-- Display: Corporate Action Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.corporate_action_indicator.display = function(value)
  return "Corporate Action Indicator: "..value
end

-- Dissect: Corporate Action Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.corporate_action_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.corporate_action_indicator.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.corporate_action_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.corporate_action_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Counter Broker Code: Not in use

nseindia_nseslbm_broadcast_nnfbcast_v2_7.counter_broker_code = {}

-- Size: Counter Broker Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.counter_broker_code.size = 5

-- Display: Counter Broker Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.counter_broker_code.display = function(value)
  return "Counter Broker Code: "..value
end

-- Dissect: Counter Broker Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.counter_broker_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.counter_broker_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.counter_broker_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.counter_broker_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Credit Rating: Credit rating of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.credit_rating = {}

-- Size: Credit Rating
nseindia_nseslbm_broadcast_nnfbcast_v2_7.credit_rating.size = 17

-- Display: Credit Rating
nseindia_nseslbm_broadcast_nnfbcast_v2_7.credit_rating.display = function(value)
  return "Credit Rating: "..value
end

-- Dissect: Credit Rating
nseindia_nseslbm_broadcast_nnfbcast_v2_7.credit_rating.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.credit_rating.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.credit_rating.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.credit_rating, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Default Settlement Period Auction: Default settlement period of the auction market

nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_auction = {}

-- Size: Default Settlement Period Auction
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_auction.size = 2

-- Parse: Default Settlement Period Auction
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_auction.parse = TvbRange.int

-- Display: Default Settlement Period Auction
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_auction.display = function(value)
  return "Default Settlement Period Auction: "..value
end

-- Dissect: Default Settlement Period Auction
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_auction.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_auction.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_auction.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_auction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.default_settlement_period_auction, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Default Settlement Period Normal: Default settlement period of the normal market

nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_normal = {}

-- Size: Default Settlement Period Normal
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_normal.size = 2

-- Parse: Default Settlement Period Normal
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_normal.parse = TvbRange.int

-- Display: Default Settlement Period Normal
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_normal.display = function(value)
  return "Default Settlement Period Normal: "..value
end

-- Dissect: Default Settlement Period Normal
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_normal.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_normal.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_normal.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_normal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.default_settlement_period_normal, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Default Settlement Period Spot: Default settlement period of the spot market

nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_spot = {}

-- Size: Default Settlement Period Spot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_spot.size = 2

-- Parse: Default Settlement Period Spot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_spot.parse = TvbRange.int

-- Display: Default Settlement Period Spot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_spot.display = function(value)
  return "Default Settlement Period Spot: "..value
end

-- Dissect: Default Settlement Period Spot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_spot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_spot.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_spot.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_spot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.default_settlement_period_spot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delete Flag: Whether the security is deleted

nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag = {}

-- Size: Delete Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.size = 1

-- Parse: Delete Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.parse = TvbRange.string

-- Display: Delete Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.labels = {
  ["Y"] = "Delete Flag: Deleted (Y)",
  ["N"] = "Delete Flag: Not Deleted (N)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.labels[value] or "Delete Flag: Unknown("..value..")"
end

-- Dissect: Delete Flag
nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.delete_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Disclosed Quantity Percent Allowed: Disclosed quantity allowed, as a percentage of the total
-- quantity

nseindia_nseslbm_broadcast_nnfbcast_v2_7.disclosed_quantity_percent_allowed = {}

-- Size: Disclosed Quantity Percent Allowed
nseindia_nseslbm_broadcast_nnfbcast_v2_7.disclosed_quantity_percent_allowed.size = 2

-- Parse: Disclosed Quantity Percent Allowed
nseindia_nseslbm_broadcast_nnfbcast_v2_7.disclosed_quantity_percent_allowed.parse = TvbRange.int

-- Display: Disclosed Quantity Percent Allowed
nseindia_nseslbm_broadcast_nnfbcast_v2_7.disclosed_quantity_percent_allowed.display = function(value)
  return "Disclosed Quantity Percent Allowed: "..value
end

-- Dissect: Disclosed Quantity Percent Allowed
nseindia_nseslbm_broadcast_nnfbcast_v2_7.disclosed_quantity_percent_allowed.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.disclosed_quantity_percent_allowed.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.disclosed_quantity_percent_allowed.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.disclosed_quantity_percent_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.disclosed_quantity_percent_allowed, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Date: End date of the buy back period

nseindia_nseslbm_broadcast_nnfbcast_v2_7.end_date = {}

-- Size: End Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.end_date.size = 4

-- Parse: End Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.end_date.parse = TvbRange.int

-- Dissect: End Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.end_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.end_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.end_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code: Zero on broadcast messages

nseindia_nseslbm_broadcast_nnfbcast_v2_7.error_code = {}

-- Size: Error Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.error_code.size = 2

-- Parse: Error Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.error_code.parse = TvbRange.int

-- Display: Error Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.error_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.error_code.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.error_code.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiry Date: Last date of trading before any corporate action

nseindia_nseslbm_broadcast_nnfbcast_v2_7.expiry_date = {}

-- Size: Expiry Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.expiry_date.size = 4

-- Parse: Expiry Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.expiry_date.parse = TvbRange.int

-- Dissect: Expiry Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.expiry_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.expiry_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.expiry_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.expiry_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expiry Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expulsion Date: Date of expulsion

nseindia_nseslbm_broadcast_nnfbcast_v2_7.expulsion_date = {}

-- Size: Expulsion Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.expulsion_date.size = 4

-- Parse: Expulsion Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.expulsion_date.parse = TvbRange.int

-- Dissect: Expulsion Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.expulsion_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.expulsion_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.expulsion_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.expulsion_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.expulsion_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expulsion Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Face Value: Face value of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.face_value = {}

-- Size: Face Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.face_value.size = 4

-- Parse: Face Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.face_value.parse = TvbRange.int

-- Display: Face Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.face_value.display = function(value)
  return "Face Value: "..value
end

-- Dissect: Face Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.face_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.face_value.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.face_value.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.face_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.face_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Price: Price at which the order traded

nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price = {}

-- Size: Fill Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.size = 4

-- Parse: Fill Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.parse = TvbRange.int

-- Display: Fill Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.translate = function(raw)
  return raw/100
end

-- Dissect: Fill Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.fill_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fill Volume: Quantity of the security traded

nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_volume = {}

-- Size: Fill Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_volume.size = 4

-- Parse: Fill Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_volume.parse = TvbRange.int

-- Display: Fill Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_volume.display = function(value)
  return "Fill Volume: "..value
end

-- Dissect: Fill Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_volume.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.fill_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler

nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler = {}

-- Size: Filler
nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler.size = 1

-- Parse: Filler
nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler.parse = TvbRange.bytes

-- Display: Filler
nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler.parse(range):tohex(false, " ")
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 2: Padding, documented as Byte but eight bytes wide

nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2 = {}

-- Size: Filler 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2.size = 8

-- Parse: Filler 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2.parse = TvbRange.bytes

-- Display: Filler 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2.display = function(value)
  return "Filler 2: "..value
end

-- Dissect: Filler 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2.parse(range):tohex(false, " ")
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.filler_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Final: Whether it is the final auction trade

nseindia_nseslbm_broadcast_nnfbcast_v2_7.final = {}

-- Size: Final
nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.size = 1

-- Parse: Final
nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.parse = TvbRange.string

-- Display: Final
nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.display = function(value)
  return "Final: "..value
end

-- Dissect: Final
nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.final, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Freeze Percent: Volume freeze percent

nseindia_nseslbm_broadcast_nnfbcast_v2_7.freeze_percent = {}

-- Size: Freeze Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.freeze_percent.size = 2

-- Parse: Freeze Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.freeze_percent.parse = TvbRange.int

-- Display: Freeze Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.freeze_percent.display = function(value)
  return "Freeze Percent: "..value
end

-- Dissect: Freeze Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.freeze_percent.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.freeze_percent.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.freeze_percent.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.freeze_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.freeze_percent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Index Value: Day's highest index value

nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_index_value = {}

-- Size: High Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_index_value.size = 4

-- Parse: High Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_index_value.parse = TvbRange.int

-- Display: High Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_index_value.display = function(value)
  return "High Index Value: "..value
end

-- Dissect: High Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_index_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_index_value.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_index_value.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.high_index_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: Highest trade price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price = {}

-- Size: High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.size = 4

-- Parse: High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.parse = TvbRange.int

-- Display: High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.translate = function(raw)
  return raw/100
end

-- Dissect: High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Name: Name of the index

nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_name = {}

-- Size: Index Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_name.size = 21

-- Display: Index Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_name.display = function(value)
  return "Index Name: "..value
end

-- Dissect: Index Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.index_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Index Value: Online market index value at the time of broadcast

nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value = {}

-- Size: Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.size = 4

-- Parse: Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.parse = TvbRange.int

-- Display: Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.display = function(value)
  return "Index Value: "..value
end

-- Dissect: Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.index_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiator Price: Price of the initiator's auction order, else zero

nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price = {}

-- Size: Initiator Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.size = 4

-- Parse: Initiator Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.parse = TvbRange.int

-- Display: Initiator Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.display = function(value)
  return "Initiator Price: "..value
end

-- Translate: Initiator Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.translate = function(raw)
  return raw/100
end

-- Dissect: Initiator Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.initiator_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiator Quantity: Quantity of the initiator's auction order, else zero

nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity = {}

-- Size: Initiator Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.size = 4

-- Parse: Initiator Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.parse = TvbRange.int

-- Display: Initiator Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.display = function(value)
  return "Initiator Quantity: "..value
end

-- Dissect: Initiator Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.initiator_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiator Type: Whether the auction was initiated by a trader or by control

nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type = {}

-- Size: Initiator Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.size = 2

-- Parse: Initiator Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.parse = TvbRange.int

-- Display: Initiator Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.display = function(value)
  return "Initiator Type: "..value
end

-- Dissect: Initiator Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.initiator_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Type: Instrument type of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type = {}

-- Size: Instrument Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.size = 2

-- Parse: Instrument Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.parse = TvbRange.int

-- Display: Instrument Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.labels = {
  [0] = "Instrument Type: Equities (0)",
  [1] = "Instrument Type: Preference Shares (1)",
  [2] = "Instrument Type: Debentures (2)",
  [3] = "Instrument Type: Warrants (3)",
  [4] = "Instrument Type: Miscellaneous (4)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.instrument_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Interest Payment Date: Interest payment date of the issue

nseindia_nseslbm_broadcast_nnfbcast_v2_7.interest_payment_date = {}

-- Size: Interest Payment Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interest_payment_date.size = 4

-- Parse: Interest Payment Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interest_payment_date.parse = TvbRange.int

-- Dissect: Interest Payment Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interest_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.interest_payment_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.interest_payment_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interest_payment_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interest_payment_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Interest Payment Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Number: ISIN number of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.isin_number = {}

-- Size: Isin Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.isin_number.size = 12

-- Display: Isin Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.isin_number.display = function(value)
  return "Isin Number: "..value
end

-- Dissect: Isin Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.isin_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.isin_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.isin_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.isin_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Maturity Date: Maturity date of the issue

nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_maturity_date = {}

-- Size: Issue Maturity Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_maturity_date.size = 4

-- Parse: Issue Maturity Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_maturity_date.parse = TvbRange.int

-- Dissect: Issue Maturity Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_maturity_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_maturity_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issue_maturity_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issue_maturity_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Maturity Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Rate: Price of the issue

nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_rate = {}

-- Size: Issue Rate
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_rate.size = 2

-- Parse: Issue Rate
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_rate.parse = TvbRange.int

-- Display: Issue Rate
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_rate.display = function(value)
  return "Issue Rate: "..value
end

-- Dissect: Issue Rate
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_rate.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_rate.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_rate.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issue_rate, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Start Date: Date of issue of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_start_date = {}

-- Size: Issue Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_start_date.size = 4

-- Parse: Issue Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_start_date.parse = TvbRange.int

-- Dissect: Issue Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issue_start_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issue_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issued Capital: Issue size of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.issued_capital = {}

-- Size: Issued Capital
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issued_capital.size = 8

-- Parse: Issued Capital
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issued_capital.parse = TvbRange.float

-- Display: Issued Capital
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issued_capital.display = function(value)
  return "Issued Capital: "..string.format("%.0f", value)
end

-- Dissect: Issued Capital
nseindia_nseslbm_broadcast_nnfbcast_v2_7.issued_capital.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issued_capital.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issued_capital.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issued_capital.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.issued_capital, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- L Ife Time Low: Lowest trade price in the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low = {}

-- Size: L Ife Time Low
nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.size = 4

-- Parse: L Ife Time Low
nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.parse = TvbRange.int

-- Display: L Ife Time Low
nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.display = function(value)
  return "L Ife Time Low: "..value
end

-- Translate: L Ife Time Low
nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.translate = function(raw)
  return raw/100
end

-- Dissect: L Ife Time Low
nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.l_ife_time_low, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Price: Latest trade price of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price = {}

-- Size: Last Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.size = 4

-- Parse: Last Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.parse = TvbRange.int

-- Display: Last Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.display = function(value)
  return "Last Trade Price: "..value
end

-- Translate: Last Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Last Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Quantity: Quantity of the last trade in the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity = {}

-- Size: Last Trade Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.size = 4

-- Parse: Last Trade Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.parse = TvbRange.int

-- Display: Last Trade Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.display = function(value)
  return "Last Trade Quantity: "..value
end

-- Dissect: Last Trade Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Time: Time of the last trade in the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time = {}

-- Size: Last Trade Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.size = 4

-- Parse: Last Trade Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.parse = TvbRange.int

-- Dissect: Last Trade Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_time
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Trade Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Traded Price: Price of the latest trade in the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price = {}

-- Size: Last Traded Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.size = 4

-- Parse: Last Traded Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.parse = TvbRange.int

-- Display: Last Traded Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.display = function(value)
  return "Last Traded Price: "..value
end

-- Translate: Last Traded Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.translate = function(raw)
  return raw/100
end

-- Dissect: Last Traded Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_traded_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Life Time High: Highest trade price in the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high = {}

-- Size: Life Time High
nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.size = 4

-- Parse: Life Time High
nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.parse = TvbRange.int

-- Display: Life Time High
nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.display = function(value)
  return "Life Time High: "..value
end

-- Translate: Life Time High
nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.translate = function(raw)
  return raw/100
end

-- Dissect: Life Time High
nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.life_time_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Date: Date of listing

nseindia_nseslbm_broadcast_nnfbcast_v2_7.listing_date = {}

-- Size: Listing Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.listing_date.size = 4

-- Parse: Listing Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.listing_date.parse = TvbRange.int

-- Dissect: Listing Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.listing_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.listing_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.listing_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.listing_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.listing_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Listing Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Local Update Date Time: Local database update date and time

nseindia_nseslbm_broadcast_nnfbcast_v2_7.local_update_date_time = {}

-- Size: Local Update Date Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.local_update_date_time.size = 4

-- Parse: Local Update Date Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.local_update_date_time.parse = TvbRange.int

-- Dissect: Local Update Date Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.local_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.local_update_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.local_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.local_update_date_time
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.local_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Local Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Log Time: Time the message was generated by the trading system

nseindia_nseslbm_broadcast_nnfbcast_v2_7.log_time = {}

-- Size: Log Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.log_time.size = 4

-- Parse: Log Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.log_time.parse = TvbRange.int

-- Dissect: Log Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.log_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.log_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.log_time
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.log_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Index Value: Day's lowest index value

nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_index_value = {}

-- Size: Low Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_index_value.size = 4

-- Parse: Low Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_index_value.parse = TvbRange.int

-- Display: Low Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_index_value.display = function(value)
  return "Low Index Value: "..value
end

-- Dissect: Low Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_index_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_index_value.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_index_value.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.low_index_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: Lowest trade price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price = {}

-- Size: Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.size = 4

-- Parse: Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.parse = TvbRange.int

-- Display: Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.translate = function(raw)
  return raw/100
end

-- Dissect: Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Capitalisation: Market capitalisation of the securities in the index

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_capitalisation = {}

-- Size: Market Capitalisation
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_capitalisation.size = 8

-- Parse: Market Capitalisation
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_capitalisation.parse = TvbRange.float

-- Display: Market Capitalisation
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_capitalisation.display = function(value)
  return "Market Capitalisation: "..string.format("%.0f", value)
end

-- Dissect: Market Capitalisation
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_capitalisation.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_capitalisation.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_capitalisation.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_capitalisation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_capitalisation, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Index: Current market index

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index = {}

-- Size: Market Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index.size = 4

-- Parse: Market Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index.parse = TvbRange.int

-- Display: Market Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index.display = function(value)
  return "Market Index: "..value
end

-- Dissect: Market Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Index Value: Value of the market index

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index_value = {}

-- Size: Market Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index_value.size = 4

-- Parse: Market Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index_value.parse = TvbRange.int

-- Display: Market Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index_value.display = function(value)
  return "Market Index Value: "..value
end

-- Dissect: Market Index Value
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index_value.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index_value.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_index_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Type: Type of market

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type = {}

-- Size: Market Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.size = 2

-- Parse: Market Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.parse = TvbRange.int

-- Display: Market Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.labels = {
  [1] = "Market Type: Normal (1)",
  [2] = "Market Type: Odd Lot (2)",
  [3] = "Market Type: Spot (3)",
  [4] = "Market Type: Auction (4)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.labels[value] or "Market Type: Unknown("..value..")"
end

-- Dissect: Market Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Maximum Gtc Days: Maximum number of days after which a Good Till Cancelled order is cancelled

nseindia_nseslbm_broadcast_nnfbcast_v2_7.maximum_gtc_days = {}

-- Size: Maximum Gtc Days
nseindia_nseslbm_broadcast_nnfbcast_v2_7.maximum_gtc_days.size = 2

-- Parse: Maximum Gtc Days
nseindia_nseslbm_broadcast_nnfbcast_v2_7.maximum_gtc_days.parse = TvbRange.int

-- Display: Maximum Gtc Days
nseindia_nseslbm_broadcast_nnfbcast_v2_7.maximum_gtc_days.display = function(value)
  return "Maximum Gtc Days: "..value
end

-- Dissect: Maximum Gtc Days
nseindia_nseslbm_broadcast_nnfbcast_v2_7.maximum_gtc_days.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.maximum_gtc_days.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.maximum_gtc_days.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.maximum_gtc_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.maximum_gtc_days, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of the entire message including the broadcast header

nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_length = {}

-- Size: Message Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_length.size = 2

-- Parse: Message Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_length.parse = TvbRange.int

-- Display: Message Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_length.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Header, report data, depository data or trailer

nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type = {}

-- Size: Message Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.size = 1

-- Parse: Message Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.parse = TvbRange.string

-- Display: Message Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.labels = {
  ["H"] = "Message Type: Header (H)",
  ["R"] = "Message Type: Report Data (R)",
  ["D"] = "Message Type: Depository Data (D)",
  ["T"] = "Message Type: Trailer (T)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Fill Qty: Minimum fill quantity

nseindia_nseslbm_broadcast_nnfbcast_v2_7.min_fill_qty = {}

-- Size: Min Fill Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.min_fill_qty.size = 4

-- Parse: Min Fill Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.min_fill_qty.parse = TvbRange.int

-- Display: Min Fill Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.min_fill_qty.display = function(value)
  return "Min Fill Qty: "..value
end

-- Dissect: Min Fill Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.min_fill_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.min_fill_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.min_fill_qty.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.min_fill_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.min_fill_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Name: Security name

nseindia_nseslbm_broadcast_nnfbcast_v2_7.name = {}

-- Size: Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.name.size = 25

-- Display: Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Change Indicator: Direction of the change of the order price from the last traded price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator = {}

-- Size: Net Change Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.size = 1

-- Parse: Net Change Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.parse = TvbRange.string

-- Display: Net Change Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.display = function(value)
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
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.net_change_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Id: Identifies the segment, 2 for Equity Derivative

nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_id = {}

-- Size: Net Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_id.size = 2

-- Display: Net Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_id.display = function(value)
  return "Net Id: "..value
end

-- Dissect: Net Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.net_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Price Change From Closing Price: Net change between the order price and the last traded price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price = {}

-- Size: Net Price Change From Closing Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.size = 4

-- Parse: Net Price Change From Closing Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.parse = TvbRange.int

-- Display: Net Price Change From Closing Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.display = function(value)
  return "Net Price Change From Closing Price: "..value
end

-- Translate: Net Price Change From Closing Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.translate = function(raw)
  return raw/100
end

-- Dissect: Net Price Change From Closing Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.net_price_change_from_closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Delivery End Date: Date physical delivery of share certificates resumes after book closure

nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_end_date = {}

-- Size: No Delivery End Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_end_date.size = 4

-- Parse: No Delivery End Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_end_date.parse = TvbRange.int

-- Dissect: No Delivery End Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_end_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_delivery_end_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_delivery_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Delivery Start Date: Date physical delivery of share certificates stops for book closure

nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_start_date = {}

-- Size: No Delivery Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_start_date.size = 4

-- Parse: No Delivery Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_start_date.parse = TvbRange.int

-- Dissect: No Delivery Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_delivery_start_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_delivery_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Downmoves: Number of times the index moved down

nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_downmoves = {}

-- Size: No Of Downmoves
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_downmoves.size = 4

-- Parse: No Of Downmoves
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_downmoves.parse = TvbRange.int

-- Display: No Of Downmoves
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_downmoves.display = function(value)
  return "No Of Downmoves: "..value
end

-- Dissect: No Of Downmoves
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_downmoves.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_downmoves.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_downmoves.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_downmoves.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_of_downmoves, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Records: Number of securities sent

nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records = {}

-- Size: No Of Records
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.size = 2

-- Parse: No Of Records
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.parse = TvbRange.int

-- Display: No Of Records
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.display = function(value)
  return "No Of Records: "..value
end

-- Dissect: No Of Records
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_of_records, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Upmoves: Number of times the index moved up

nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_upmoves = {}

-- Size: No Of Upmoves
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_upmoves.size = 4

-- Parse: No Of Upmoves
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_upmoves.parse = TvbRange.int

-- Display: No Of Upmoves
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_upmoves.display = function(value)
  return "No Of Upmoves: "..value
end

-- Dissect: No Of Upmoves
nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_upmoves.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_upmoves.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_upmoves.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_upmoves.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.no_of_upmoves, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Normal: Market status of the normal market

nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal = {}

-- Size: Normal
nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.size = 2

-- Parse: Normal
nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.parse = TvbRange.int

-- Display: Normal
nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.labels = {
  [0] = "Normal: Preopen (0)",
  [1] = "Normal: Open (1)",
  [2] = "Normal: Closed (2)",
  [3] = "Normal: Preopen Ended (3)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.labels[value] or "Normal: Unknown("..value..")"
end

-- Dissect: Normal
nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.normal, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Orders: Number of orders at the price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_orders = {}

-- Size: Number Of Orders
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_orders.size = 2

-- Parse: Number Of Orders
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_orders.parse = TvbRange.int

-- Display: Number Of Orders
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_orders.display = function(value)
  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_orders.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_orders.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Packets: Number of packets sequentially packed in this datagram

nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets = {}

-- Size: Number Of Packets
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets.size = 2

-- Parse: Number Of Packets
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets.parse = TvbRange.int

-- Display: Number Of Packets
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets.display = function(value)
  return "Number Of Packets: "..value
end

-- Dissect: Number Of Packets
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.number_of_packets, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Records: Number of records of the structure TOKEN AND ELIGIBILITY

nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records = {}

-- Size: Number Of Records
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.size = 2

-- Parse: Number Of Records
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.parse = TvbRange.int

-- Display: Number Of Records
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.display = function(value)
  return "Number Of Records: "..value
end

-- Dissect: Number Of Records
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.number_of_records, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Records Long: Number of data packets sent in the bhav copy

nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records_long = {}

-- Size: Number Of Records Long
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records_long.size = 4

-- Parse: Number Of Records Long
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records_long.parse = TvbRange.int

-- Display: Number Of Records Long
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records_long.display = function(value)
  return "Number Of Records Long: "..value
end

-- Dissect: Number Of Records Long
nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records_long.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records_long.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records_long.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.number_of_records_long, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Oddlot: Market status of the odd lot market

nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot = {}

-- Size: Oddlot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.size = 2

-- Parse: Oddlot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.parse = TvbRange.int

-- Display: Oddlot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.labels = {
  [0] = "Oddlot: Preopen (0)",
  [1] = "Oddlot: Open (1)",
  [2] = "Oddlot: Closed (2)",
  [3] = "Oddlot: Preopen Ended (3)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.labels[value] or "Oddlot: Unknown("..value..")"
end

-- Dissect: Oddlot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.oddlot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Price: Open price of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price = {}

-- Size: Open Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.size = 4

-- Parse: Open Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.parse = TvbRange.int

-- Display: Open Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.translate = function(raw)
  return raw/100
end

-- Dissect: Open Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.open_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Index: Opening index value at market open

nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_index = {}

-- Size: Opening Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_index.size = 4

-- Parse: Opening Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_index.parse = TvbRange.int

-- Display: Opening Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_index.display = function(value)
  return "Opening Index: "..value
end

-- Dissect: Opening Index
nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_index.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_index.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_index.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.opening_index, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Price: Open price of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price = {}

-- Size: Opening Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.size = 4

-- Parse: Opening Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.parse = TvbRange.int

-- Display: Opening Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.display = function(value)
  return "Opening Price: "..value
end

-- Translate: Opening Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.translate = function(raw)
  return raw/100
end

-- Dissect: Opening Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Outage Status: Start or end of the outage

nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status = {}

-- Size: Outage Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.size = 2

-- Parse: Outage Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.parse = TvbRange.int

-- Display: Outage Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.labels = {
  [0] = "Outage Status: End Of Outage (0)",
  [1] = "Outage Status: Start Of Outage (1)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.labels[value] or "Outage Status: Unknown("..value..")"
end

-- Dissect: Outage Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.outage_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Id

nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_id = {}

-- Size: Participant Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_id.size = 12

-- Display: Participant Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participant_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Name: Name of the participant that changed

nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_name = {}

-- Size: Participant Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_name.size = 25

-- Display: Participant Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_name.display = function(value)
  return "Participant Name: "..value
end

-- Dissect: Participant Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participant_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Status: Status of the participant

nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status = {}

-- Size: Participant Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.size = 1

-- Parse: Participant Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.parse = TvbRange.string

-- Display: Participant Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.labels = {
  ["S"] = "Participant Status: Suspended (S)",
  ["A"] = "Participant Status: Active (A)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.labels[value] or "Participant Status: Unknown("..value..")"
end

-- Dissect: Participant Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participant_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Update Date Time: Time the participant information changed, in seconds from January 1
-- 1980

nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_update_date_time = {}

-- Size: Participant Update Date Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_update_date_time.size = 4

-- Parse: Participant Update Date Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_update_date_time.parse = TvbRange.int

-- Dissect: Participant Update Date Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_update_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participant_update_date_time
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participant_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Participant Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pday Cum Vol: Previous day cumulative volume

nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_cum_vol = {}

-- Size: Pday Cum Vol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_cum_vol.size = 8

-- Parse: Pday Cum Vol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_cum_vol.parse = TvbRange.float

-- Display: Pday Cum Vol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_cum_vol.display = function(value)
  return "Pday Cum Vol: "..string.format("%.0f", value)
end

-- Dissect: Pday Cum Vol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_cum_vol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_cum_vol.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_cum_vol.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_cum_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.pday_cum_vol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pday High Price: Previous day's high price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price = {}

-- Size: Pday High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.size = 4

-- Parse: Pday High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.parse = TvbRange.int

-- Display: Pday High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.display = function(value)
  return "Pday High Price: "..value
end

-- Translate: Pday High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.translate = function(raw)
  return raw/100
end

-- Dissect: Pday High Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.pday_high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pday Low Price: Previous day's low price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price = {}

-- Size: Pday Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.size = 4

-- Parse: Pday Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.parse = TvbRange.int

-- Display: Pday Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.display = function(value)
  return "Pday Low Price: "..value
end

-- Translate: Pday Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.translate = function(raw)
  return raw/100
end

-- Dissect: Pday Low Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.pday_low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Pday Wt Avg: Previous day's weighted average price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg = {}

-- Size: Pday Wt Avg
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.size = 4

-- Parse: Pday Wt Avg
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.parse = TvbRange.int

-- Display: Pday Wt Avg
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.display = function(value)
  return "Pday Wt Avg: "..value
end

-- Translate: Pday Wt Avg
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.translate = function(raw)
  return raw/100
end

-- Dissect: Pday Wt Avg
nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.pday_wt_avg, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Percent Change: Percent change against yesterday's closing index

nseindia_nseslbm_broadcast_nnfbcast_v2_7.percent_change = {}

-- Size: Percent Change
nseindia_nseslbm_broadcast_nnfbcast_v2_7.percent_change.size = 4

-- Parse: Percent Change
nseindia_nseslbm_broadcast_nnfbcast_v2_7.percent_change.parse = TvbRange.int

-- Display: Percent Change
nseindia_nseslbm_broadcast_nnfbcast_v2_7.percent_change.display = function(value)
  return "Percent Change: "..value
end

-- Dissect: Percent Change
nseindia_nseslbm_broadcast_nnfbcast_v2_7.percent_change.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.percent_change.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.percent_change.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.percent_change.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.percent_change, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Permitted To Trade: Whether the security is permitted to trade

nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade = {}

-- Size: Permitted To Trade
nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.size = 2

-- Parse: Permitted To Trade
nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.parse = TvbRange.int

-- Display: Permitted To Trade
nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.labels = {
  [0] = "Permitted To Trade: Listed Not Permitted (0)",
  [1] = "Permitted To Trade: Permitted (1)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.labels[value] or "Permitted To Trade: Unknown("..value..")"
end

-- Dissect: Permitted To Trade
nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.permitted_to_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Previous Close Price: Previous day's closing price of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price = {}

-- Size: Previous Close Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.size = 4

-- Parse: Previous Close Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.parse = TvbRange.int

-- Display: Previous Close Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.display = function(value)
  return "Previous Close Price: "..value
end

-- Translate: Previous Close Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.translate = function(raw)
  return raw/100
end

-- Dissect: Previous Close Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.previous_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price of the order

nseindia_nseslbm_broadcast_nnfbcast_v2_7.price = {}

-- Size: Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.size = 4

-- Parse: Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.parse = TvbRange.int

-- Display: Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Qty: Quantity of the order

nseindia_nseslbm_broadcast_nnfbcast_v2_7.qty = {}

-- Size: Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.qty.size = 4

-- Parse: Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.qty.parse = TvbRange.int

-- Display: Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.qty.display = function(value)
  return "Qty: "..value
end

-- Dissect: Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.qty.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Quantity at the price

nseindia_nseslbm_broadcast_nnfbcast_v2_7.quantity = {}

-- Size: Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.quantity.size = 4

-- Parse: Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.quantity.parse = TvbRange.int

-- Display: Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.quantity.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Re Admission Date: Date of readmission

nseindia_nseslbm_broadcast_nnfbcast_v2_7.re_admission_date = {}

-- Size: Re Admission Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.re_admission_date.size = 4

-- Parse: Re Admission Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.re_admission_date.parse = TvbRange.int

-- Dissect: Re Admission Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.re_admission_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.re_admission_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.re_admission_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.re_admission_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.re_admission_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Re Admission Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Record Date: Date of record changed

nseindia_nseslbm_broadcast_nnfbcast_v2_7.record_date = {}

-- Size: Record Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.record_date.size = 4

-- Parse: Record Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.record_date.parse = TvbRange.int

-- Dissect: Record Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.record_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.record_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.record_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.record_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.record_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Record Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Remark: Remarks

nseindia_nseslbm_broadcast_nnfbcast_v2_7.remark = {}

-- Size: Remark
nseindia_nseslbm_broadcast_nnfbcast_v2_7.remark.size = 25

-- Display: Remark
nseindia_nseslbm_broadcast_nnfbcast_v2_7.remark.display = function(value)
  return "Remark: "..value
end

-- Dissect: Remark
nseindia_nseslbm_broadcast_nnfbcast_v2_7.remark.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.remark.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.remark.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.remark, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Report Date

nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_date = {}

-- Size: Report Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_date.size = 4

-- Parse: Report Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_date.parse = TvbRange.int

-- Dissect: Report Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.report_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.report_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Report Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 0: Reserved

nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0 = {}

-- Size: Reserved 0
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0.size = 2

-- Parse: Reserved 0
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0.parse = TvbRange.bytes

-- Display: Reserved 0
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0.display = function(value)
  return "Reserved 0: "..value
end

-- Dissect: Reserved 0
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0.parse(range):tohex(false, " ")
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_0, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved

nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1 = {}

-- Size: Reserved 1
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size = 1

-- Parse: Reserved 1
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 18: Reserved

nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18 = {}

-- Size: Reserved 18
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18.size = 1

-- Parse: Reserved 18
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18.parse = TvbRange.bytes

-- Display: Reserved 18
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18.display = function(value)
  return "Reserved 18: "..value
end

-- Dissect: Reserved 18
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18.parse(range):tohex(false, " ")
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_18, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 19: Reserved

nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19 = {}

-- Size: Reserved 19
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19.size = 3

-- Parse: Reserved 19
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19.parse = TvbRange.bytes

-- Display: Reserved 19
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19.display = function(value)
  return "Reserved 19: "..value
end

-- Dissect: Reserved 19
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19.parse(range):tohex(false, " ")
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_19, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved

nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2 = {}

-- Size: Reserved 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.size = 2

-- Parse: Reserved 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.parse(range):tohex(false, " ")
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 200: Reserved for future use

nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200 = {}

-- Size: Reserved 200
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200.size = 200

-- Parse: Reserved 200
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200.parse = TvbRange.bytes

-- Display: Reserved 200
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200.display = function(value)
  return "Reserved 200: "..value
end

-- Dissect: Reserved 200
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200.parse(range):tohex(false, " ")
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_200, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Reserved

nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4 = {}

-- Size: Reserved 4
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.size = 4

-- Parse: Reserved 4
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.parse(range):tohex(false, " ")
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reverse Leg Settl Date: Reverse leg settlement date of the contract

nseindia_nseslbm_broadcast_nnfbcast_v2_7.reverse_leg_settl_date = {}

-- Size: Reverse Leg Settl Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reverse_leg_settl_date.size = 4

-- Parse: Reverse Leg Settl Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reverse_leg_settl_date.parse = TvbRange.int

-- Dissect: Reverse Leg Settl Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.reverse_leg_settl_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reverse_leg_settl_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reverse_leg_settl_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reverse_leg_settl_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reverse_leg_settl_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Reverse Leg Settl Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Price: Price of the best sell order

nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price = {}

-- Size: Sell Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.size = 4

-- Parse: Sell Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.parse = TvbRange.int

-- Display: Sell Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.display = function(value)
  return "Sell Price: "..value
end

-- Translate: Sell Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.translate = function(raw)
  return raw/100
end

-- Dissect: Sell Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.sell_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Volume: Quantity of the best sell order

nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_volume = {}

-- Size: Sell Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_volume.size = 4

-- Parse: Sell Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_volume.parse = TvbRange.int

-- Display: Sell Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_volume.display = function(value)
  return "Sell Volume: "..value
end

-- Dissect: Sell Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_volume.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.sell_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series: Series of a security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.series = {}

-- Size: Series
nseindia_nseslbm_broadcast_nnfbcast_v2_7.series.size = 2

-- Display: Series
nseindia_nseslbm_broadcast_nnfbcast_v2_7.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
nseindia_nseslbm_broadcast_nnfbcast_v2_7.series.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.series.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.series.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.series, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Period: Settlement period defaulted by the exchange

nseindia_nseslbm_broadcast_nnfbcast_v2_7.settlement_period = {}

-- Size: Settlement Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.settlement_period.size = 2

-- Parse: Settlement Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.settlement_period.parse = TvbRange.int

-- Display: Settlement Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.settlement_period.display = function(value)
  return "Settlement Period: "..value
end

-- Dissect: Settlement Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.settlement_period.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.settlement_period.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.settlement_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Solicitor Period: Default solicitor period for auction

nseindia_nseslbm_broadcast_nnfbcast_v2_7.solicitor_period = {}

-- Size: Solicitor Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.solicitor_period.size = 2

-- Parse: Solicitor Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.solicitor_period.parse = TvbRange.int

-- Display: Solicitor Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.solicitor_period.display = function(value)
  return "Solicitor Period: "..value
end

-- Dissect: Solicitor Period
nseindia_nseslbm_broadcast_nnfbcast_v2_7.solicitor_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.solicitor_period.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.solicitor_period.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.solicitor_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.solicitor_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Spot: Market status of the spot market

nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot = {}

-- Size: Spot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.size = 2

-- Parse: Spot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.parse = TvbRange.int

-- Display: Spot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.labels = {
  [0] = "Spot: Preopen (0)",
  [1] = "Spot: Open (1)",
  [2] = "Spot: Closed (2)",
  [3] = "Spot: Preopen Ended (3)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.labels[value] or "Spot: Unknown("..value..")"
end

-- Dissect: Spot
nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.spot, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Date: Start date of the buy back period

nseindia_nseslbm_broadcast_nnfbcast_v2_7.start_date = {}

-- Size: Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.start_date.size = 4

-- Parse: Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.start_date.parse = TvbRange.int

-- Dissect: Start Date
nseindia_nseslbm_broadcast_nnfbcast_v2_7.start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.start_date
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 3 then field = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseslbm_broadcast_nnfbcast_v2_7.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseslbm_broadcast_nnfbcast_v2_7.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: Start or end of the outage

nseindia_nseslbm_broadcast_nnfbcast_v2_7.status = {}

-- Size: Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.size = 2

-- Parse: Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.parse = TvbRange.int

-- Display: Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.labels = {
  [1] = "Status: Preopen (1)",
  [2] = "Status: Open (2)",
  [3] = "Status: Suspended (3)",
  [4] = "Status: Preopen Extended (4)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stream Number: Impacted stream number, or zero when all streams are impacted

nseindia_nseslbm_broadcast_nnfbcast_v2_7.stream_number = {}

-- Size: Stream Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.stream_number.size = 2

-- Parse: Stream Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.stream_number.parse = TvbRange.int

-- Display: Stream Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.stream_number.display = function(value)
  return "Stream Number: "..value
end

-- Dissect: Stream Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.stream_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.stream_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.stream_number.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.stream_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.stream_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Symbol of a security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.symbol = {}

-- Size: Symbol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.symbol.size = 10

-- Display: Symbol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nseslbm_broadcast_nnfbcast_v2_7.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Terminal Idle Time: Idle time of the trader workstation

nseindia_nseslbm_broadcast_nnfbcast_v2_7.terminal_idle_time = {}

-- Size: Terminal Idle Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.terminal_idle_time.size = 2

-- Parse: Terminal Idle Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.terminal_idle_time.parse = TvbRange.int

-- Display: Terminal Idle Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.terminal_idle_time.display = function(value)
  return "Terminal Idle Time: "..value
end

-- Dissect: Terminal Idle Time
nseindia_nseslbm_broadcast_nnfbcast_v2_7.terminal_idle_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.terminal_idle_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.terminal_idle_time.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.terminal_idle_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.terminal_idle_time, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Size: Tick size; order and trigger prices must be a multiple of it

nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size = {}

-- Size: Tick Size
nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.size = 4

-- Parse: Tick Size
nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.parse = TvbRange.int

-- Display: Tick Size
nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Translate: Tick Size
nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.translate = function(raw)
  return raw/100
end

-- Dissect: Tick Size
nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 2: Time the message reached the gateway

nseindia_nseslbm_broadcast_nnfbcast_v2_7.time_stamp_2 = {}

-- Size: Time Stamp 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.time_stamp_2.size = 8

-- Display: Time Stamp 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.time_stamp_2.display = function(value)
  return "Time Stamp 2: "..value
end

-- Dissect: Time Stamp 2
nseindia_nseslbm_broadcast_nnfbcast_v2_7.time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.time_stamp_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.time_stamp_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.time_stamp_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Token of the security being updated, unique to a symbol and series

nseindia_nseslbm_broadcast_nnfbcast_v2_7.token = {}

-- Size: Token
nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size = 4

-- Parse: Token
nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.parse = TvbRange.int

-- Display: Token
nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Buy Qty: Total buy quantity for the auction

nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_qty = {}

-- Size: Total Buy Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_qty.size = 4

-- Parse: Total Buy Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_qty.parse = TvbRange.int

-- Display: Total Buy Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_qty.display = function(value)
  return "Total Buy Qty: "..value
end

-- Dissect: Total Buy Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_qty.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_buy_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Buy Quantity: Total quantity of buy orders in the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity = {}

-- Size: Total Buy Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.size = 8

-- Parse: Total Buy Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.parse = TvbRange.float

-- Display: Total Buy Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.display = function(value)
  return "Total Buy Quantity: "..string.format("%.0f", value)
end

-- Dissect: Total Buy Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_buy_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Quantity Traded: Total quantity of the security traded today

nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_quantity_traded = {}

-- Size: Total Quantity Traded
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_quantity_traded.size = 4

-- Parse: Total Quantity Traded
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_quantity_traded.parse = TvbRange.int

-- Display: Total Quantity Traded
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_quantity_traded.display = function(value)
  return "Total Quantity Traded: "..value
end

-- Dissect: Total Quantity Traded
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_quantity_traded.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_quantity_traded.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_quantity_traded.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_quantity_traded.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_quantity_traded, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sell Qty: Total sell quantity for the auction

nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_qty = {}

-- Size: Total Sell Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_qty.size = 4

-- Parse: Total Sell Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_qty.parse = TvbRange.int

-- Display: Total Sell Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_qty.display = function(value)
  return "Total Sell Qty: "..value
end

-- Dissect: Total Sell Qty
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_qty.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_sell_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sell Quantity: Total quantity of sell orders in the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity = {}

-- Size: Total Sell Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.size = 8

-- Parse: Total Sell Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.parse = TvbRange.float

-- Display: Total Sell Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.display = function(value)
  return "Total Sell Quantity: "..string.format("%.0f", value)
end

-- Dissect: Total Sell Quantity
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_sell_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Value Traded: Total value of the securities traded

nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_value_traded = {}

-- Size: Total Value Traded
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_value_traded.size = 8

-- Parse: Total Value Traded
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_value_traded.parse = TvbRange.float

-- Display: Total Value Traded
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_value_traded.display = function(value)
  return "Total Value Traded: "..string.format("%.0f", value)
end

-- Dissect: Total Value Traded
nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_value_traded.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_value_traded.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_value_traded.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_value_traded.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.total_value_traded, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Number: Trade in which the broker last traded

nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number = {}

-- Size: Trade Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.size = 4

-- Parse: Trade Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.parse = TvbRange.int

-- Display: Trade Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.display = function(value)
  return "Trade Number: "..value
end

-- Dissect: Trade Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trade_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Price: Price of the trade

nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price = {}

-- Size: Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.size = 4

-- Parse: Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.parse = TvbRange.int

-- Display: Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Trade Price
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.parse(range)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.translate(raw)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Volume: Trade quantity of the trade

nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume = {}

-- Size: Trade Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.size = 4

-- Parse: Trade Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.parse = TvbRange.int

-- Display: Trade Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.display = function(value)
  return "Trade Volume: "..value
end

-- Dissect: Trade Volume
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trade_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Id: Trader of the order

nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_id = {}

-- Size: Trader Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_id.size = 4

-- Parse: Trader Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_id.parse = TvbRange.int

-- Display: Trader Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_id.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_id.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Name: Name of the trader, set to blanks

nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_name = {}

-- Size: Trader Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_name.size = 26

-- Display: Trader Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trader Name: No Value"
  end

  return "Trader Name: "..value
end

-- Dissect: Trader Name
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trader Name: No Value"
  end

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trader_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Number: Trader or user ID, set to zero

nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_number = {}

-- Size: Trader Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_number.size = 4

-- Parse: Trader Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_number.parse = TvbRange.int

-- Display: Trader Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_number.display = function(value)
  return "Trader Number: "..value
end

-- Dissect: Trader Number
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_number.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trader_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status: Trading status of the security

nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status = {}

-- Size: Trading Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.size = 2

-- Parse: Trading Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.parse = TvbRange.int

-- Display: Trading Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.labels = {
  [1] = "Trading Status: Preopen (1)",
  [2] = "Trading Status: Open (2)",
  [3] = "Trading Status: Suspended (3)",
  [4] = "Trading Status: Preopen Extended (4)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Code: Type of broadcast message

nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code = {}

-- Size: Transaction Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.size = 2

-- Parse: Transaction Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.parse = TvbRange.int

-- Display: Transaction Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.labels = {
  [6501] = "Transaction Code: General Message Broadcast Message (6501)",
  [7206] = "Transaction Code: Change In System Status Parameters Message (7206)",
  [7305] = "Transaction Code: Change In Security Master Message (7305)",
  [7306] = "Transaction Code: Change Participant Status Message (7306)",
  [7320] = "Transaction Code: Change Of Security Status Message (7320)",
  [7210] = "Transaction Code: Change Of Security Status Preopen Message (7210)",
  [9010] = "Transaction Code: Turnover Limit Exceeded Message (9010)",
  [9011] = "Transaction Code: Broker Reactivated Message (9011)",
  [6582] = "Transaction Code: Auction Activity Message (6582)",
  [6581] = "Transaction Code: Change Of Auction Status Message (6581)",
  [6511] = "Transaction Code: Market Open Message (6511)",
  [6521] = "Transaction Code: Market Close Message (6521)",
  [6531] = "Transaction Code: Preopen Shutdown Message (6531)",
  [6571] = "Transaction Code: Normal Market Preopen Ended Message (6571)",
  [7202] = "Transaction Code: Ticker And Market Index Message (7202)",
  [7200] = "Transaction Code: Market By Order Market By Price Update Message (7200)",
  [7208] = "Transaction Code: Only Market By Price Update Message (7208)",
  [7201] = "Transaction Code: Market Watch Update Message (7201)",
  [6013] = "Transaction Code: Security Open Message (6013)",
  [6541] = "Transaction Code: Broadcast Circuit Check Message (6541)",
  [7207] = "Transaction Code: Multiple Index Broadcast Message (7207)",
  [7203] = "Transaction Code: Broadcast Industry Index Message (7203)",
  [7211] = "Transaction Code: Broadcast Buy Back Information Message (7211)",
  [1833] = "Transaction Code: Market Statistics Report Message (1833)",
  [5294] = "Transaction Code: Contingency Broadcast Message (5294)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.labels[value] or "Transaction Code: Unknown("..value..")"
end

-- Dissect: Transaction Code
nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.transaction_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Type: Type of user, set to minus one

nseindia_nseslbm_broadcast_nnfbcast_v2_7.user_type = {}

-- Size: User Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.user_type.size = 2

-- Parse: User Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.user_type.parse = TvbRange.int

-- Display: User Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.user_type.display = function(value)
  return "User Type: "..value
end

-- Dissect: User Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.user_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.user_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.user_type.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.user_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.user_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Freeze Percent: Turnover percentage at which the broker is deactivated

nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_freeze_percent = {}

-- Size: Volume Freeze Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_freeze_percent.size = 2

-- Parse: Volume Freeze Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_freeze_percent.parse = TvbRange.int

-- Display: Volume Freeze Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_freeze_percent.display = function(value)
  return "Volume Freeze Percent: "..value
end

-- Dissect: Volume Freeze Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_freeze_percent.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_freeze_percent.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_freeze_percent.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_freeze_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.volume_freeze_percent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Traded Today: Total quantity of the security traded today

nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today = {}

-- Size: Volume Traded Today
nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.size = 4

-- Parse: Volume Traded Today
nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.parse = TvbRange.int

-- Display: Volume Traded Today
nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.display = function(value)
  return "Volume Traded Today: "..value
end

-- Dissect: Volume Traded Today
nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.volume_traded_today, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Warning Percent: Turnover percentage at which a warning is broadcast to all traders

nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent = {}

-- Size: Warning Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.size = 2

-- Parse: Warning Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.parse = TvbRange.int

-- Display: Warning Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.display = function(value)
  return "Warning Percent: "..value
end

-- Dissect: Warning Percent
nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.warning_percent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Warning Type: Whether the turnover limit is about to be exceeded or exceeded

nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type = {}

-- Size: Warning Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.size = 2

-- Parse: Warning Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.parse = TvbRange.int

-- Display: Warning Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.labels = {
  [1] = "Warning Type: Limit About To Exceed (1)",
  [2] = "Warning Type: Limit Exceeded (2)",
}

nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.display = function(value)
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.labels[value] or "Warning Type: Unknown("..value..")"
end

-- Dissect: Warning Type
nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.warning_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yearly High: Highest index in the year

nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_high = {}

-- Size: Yearly High
nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_high.size = 4

-- Parse: Yearly High
nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_high.parse = TvbRange.int

-- Display: Yearly High
nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_high.display = function(value)
  return "Yearly High: "..value
end

-- Dissect: Yearly High
nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_high.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_high.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_high.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_high.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.yearly_high, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Yearly Low: Lowest index in the year

nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_low = {}

-- Size: Yearly Low
nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_low.size = 4

-- Parse: Yearly Low
nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_low.parse = TvbRange.int

-- Display: Yearly Low
nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_low.display = function(value)
  return "Yearly Low: "..value
end

-- Dissect: Yearly Low
nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_low.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_low.size
  local range = buffer(offset, length)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_low.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_low.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.yearly_low, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect NseIndia NseSlbm Broadcast NnfBcast 2.7
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Contingency Broadcast Message: Sent as BCAST_CONTI_MSG at the start and the end of an outage of
-- one or more streams

nseindia_nseslbm_broadcast_nnfbcast_v2_7.contingency_broadcast_message = {}

-- Size: Contingency Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.contingency_broadcast_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.stream_number.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200.size

-- Display: Contingency Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.contingency_broadcast_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contingency Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.contingency_broadcast_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Number: SHORT
  index, stream_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.stream_number.dissect(buffer, index, packet, parent)

  -- Outage Status: SHORT
  index, outage_status = nseindia_nseslbm_broadcast_nnfbcast_v2_7.outage_status.dissect(buffer, index, packet, parent)

  -- Reserved 200: CHAR
  if show.padding then
    index, reserved_200 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_200.size
  end

  return index
end

-- Dissect: Contingency Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.contingency_broadcast_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.contingency_broadcast_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.contingency_broadcast_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.contingency_broadcast_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.contingency_broadcast_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Report Trailer Body

nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_trailer_body = {}

-- Size: Report Trailer Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_trailer_body.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records_long.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size

-- Display: Report Trailer Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_trailer_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Report Trailer Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_trailer_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records Long: LONG
  index, number_of_records_long = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records_long.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size
  end

  return index
end

-- Dissect: Report Trailer Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_trailer_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.report_trailer_body, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_trailer_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_trailer_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_trailer_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sec Info: SEC_INFO

nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info = {}

-- Size: Sec Info
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.symbol.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.series.size

-- Display: Sec Info
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sec Info
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: CHAR
  index, symbol = nseindia_nseslbm_broadcast_nnfbcast_v2_7.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nseindia_nseslbm_broadcast_nnfbcast_v2_7.series.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sec Info
nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.sec_info, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Statistics Data

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_data = {}

-- Size: Market Statistics Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_data.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reverse_leg_settl_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_quantity_traded.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_value_traded.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.corporate_action_indicator.size

-- Display: Market Statistics Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Statistics Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_data.fields = function(buffer, offset, packet, parent, market_statistics_data_index)
  local index = offset

  -- Implicit Market Statistics Data Index
  if market_statistics_data_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_statistics_data_index, market_statistics_data_index)
    tree.set_generated(iteration)
  end

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect(buffer, index, packet, parent)

  -- Reverse Leg Settl Date: LONG
  index, reverse_leg_settl_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reverse_leg_settl_date.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.dissect(buffer, index, packet, parent)

  -- Total Quantity Traded: LONG
  index, total_quantity_traded = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_quantity_traded.dissect(buffer, index, packet, parent)

  -- Total Value Traded: DOUBLE
  index, total_value_traded = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_value_traded.dissect(buffer, index, packet, parent)

  -- Previous Close Price: LONG
  index, previous_close_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.previous_close_price.dissect(buffer, index, packet, parent)

  -- Life Time High: LONG
  index, life_time_high = nseindia_nseslbm_broadcast_nnfbcast_v2_7.life_time_high.dissect(buffer, index, packet, parent)

  -- L Ife Time Low: LONG
  index, l_ife_time_low = nseindia_nseslbm_broadcast_nnfbcast_v2_7.l_ife_time_low.dissect(buffer, index, packet, parent)

  -- Corporate Action Indicator: CHAR
  index, corporate_action_indicator = nseindia_nseslbm_broadcast_nnfbcast_v2_7.corporate_action_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Statistics Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_data.dissect = function(buffer, offset, packet, parent, market_statistics_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_statistics_data, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_data.fields(buffer, offset, packet, parent, market_statistics_data_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_data.fields(buffer, offset, packet, parent, market_statistics_data_index)
  end
end

-----------------------------------------------------------------------
-- Report Statistics Body

nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_statistics_body = {}

-- Size: Report Statistics Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_statistics_body.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.size + 
  7 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_data.size

-- Display: Report Statistics Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_statistics_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Report Statistics Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_statistics_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size
  end

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Market Statistics Data
  for market_statistics_data_index = 1, 7 do
    index, market_statistics_data = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_data.dissect(buffer, index, packet, parent, market_statistics_data_index)
  end

  return index
end

-- Dissect: Report Statistics Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_statistics_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.report_statistics_body, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_statistics_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_statistics_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_statistics_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Report Header Body

nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_header_body = {}

-- Size: Report Header Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_header_body.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.user_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_id.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_name.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_number.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_name.size

-- Display: Report Header Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_header_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Report Header Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_header_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size
  end

  -- Report Date: LONG
  index, report_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_date.dissect(buffer, index, packet, parent)

  -- User Type: SHORT
  index, user_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.user_type.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_id.dissect(buffer, index, packet, parent)

  -- Broker Name: CHAR
  index, broker_name = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_name.dissect(buffer, index, packet, parent)

  -- Trader Number: LONG
  index, trader_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_number.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Report Header Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_header_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.report_header_body, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_header_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_header_body.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_header_body.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Report Body: Branch

nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_body = {}

-- Dispatch: Report Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_body.dispatch = {
  ["H"] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_header_body.dissect,
  ["R"] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_statistics_body.dissect,
  ["D"] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_statistics_body.dissect,
  ["T"] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_trailer_body.dissect,
}

-- Dissect: Report Body
nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_body.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_body.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Market Statistics Report Message: Sent as MARKET_STATS_REPORT_DATA for the security bhav copy:
-- header, records and trailer

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_report_message = {}

-- Calculate size of: Market Statistics Report Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_report_message.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.size

  -- Calculate runtime size of Report Body field
  local report_body_offset = offset + index
  local report_body_type = buffer(report_body_offset - 1, 1):string()
  index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_body.size(buffer, report_body_offset, report_body_type)

  return index
end

-- Display: Market Statistics Report Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Statistics Report Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: CHAR
  index, message_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_type.dissect(buffer, index, packet, parent)

  -- Report Body: Runtime Type with 3 branches
  index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.report_body.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Market Statistics Report Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_statistics_report_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Buybackdata

nseindia_nseslbm_broadcast_nnfbcast_v2_7.buybackdata = {}

-- Size: Buybackdata
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buybackdata.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.symbol.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.series.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_cum_vol.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_cum_vol.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.start_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.end_date.size

-- Display: Buybackdata
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buybackdata.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Buybackdata
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buybackdata.fields = function(buffer, offset, packet, parent, buybackdata_index)
  local index = offset

  -- Implicit Buybackdata Index
  if buybackdata_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buybackdata_index, buybackdata_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nseindia_nseslbm_broadcast_nnfbcast_v2_7.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nseindia_nseslbm_broadcast_nnfbcast_v2_7.series.dissect(buffer, index, packet, parent)

  -- Pday Cum Vol: DOUBLE
  index, pday_cum_vol = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_cum_vol.dissect(buffer, index, packet, parent)

  -- Pday High Price: LONG
  index, pday_high_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_high_price.dissect(buffer, index, packet, parent)

  -- Pday Low Price: LONG
  index, pday_low_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_low_price.dissect(buffer, index, packet, parent)

  -- Pday Wt Avg: LONG
  index, pday_wt_avg = nseindia_nseslbm_broadcast_nnfbcast_v2_7.pday_wt_avg.dissect(buffer, index, packet, parent)

  -- Cday Cum Vol: DOUBLE
  index, cday_cum_vol = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_cum_vol.dissect(buffer, index, packet, parent)

  -- Cday High Price: LONG
  index, cday_high_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_high_price.dissect(buffer, index, packet, parent)

  -- Cday Low Price: LONG
  index, cday_low_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_low_price.dissect(buffer, index, packet, parent)

  -- Cday Wt Avg: LONG
  index, cday_wt_avg = nseindia_nseslbm_broadcast_nnfbcast_v2_7.cday_wt_avg.dissect(buffer, index, packet, parent)

  -- Start Date: LONG
  index, start_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.start_date.dissect(buffer, index, packet, parent)

  -- End Date: LONG
  index, end_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.end_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Buybackdata
nseindia_nseslbm_broadcast_nnfbcast_v2_7.buybackdata.dissect = function(buffer, offset, packet, parent, buybackdata_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buybackdata, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buybackdata.fields(buffer, offset, packet, parent, buybackdata_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buybackdata.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.buybackdata.fields(buffer, offset, packet, parent, buybackdata_index)
  end
end

-----------------------------------------------------------------------
-- Broadcast Buy Back Information Message: Sent as BCAST_BUY_BACK every hour with the buy backs
-- running that day; there is no buy back in SLBM

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_buy_back_information_message = {}

-- Size: Broadcast Buy Back Information Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_buy_back_information_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.size + 
  6 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.buybackdata.size

-- Display: Broadcast Buy Back Information Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_buy_back_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broadcast Buy Back Information Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_buy_back_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Buybackdata
  for buybackdata_index = 1, 6 do
    index, buybackdata = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buybackdata.dissect(buffer, index, packet, parent, buybackdata_index)
  end

  return index
end

-- Dissect: Broadcast Buy Back Information Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_buy_back_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_buy_back_information_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_buy_back_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_buy_back_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_buy_back_information_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Industry Indices

nseindia_nseslbm_broadcast_nnfbcast_v2_7.industry_indices = {}

-- Size: Industry Indices
nseindia_nseslbm_broadcast_nnfbcast_v2_7.industry_indices.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_name.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.size

-- Display: Industry Indices
nseindia_nseslbm_broadcast_nnfbcast_v2_7.industry_indices.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Industry Indices
nseindia_nseslbm_broadcast_nnfbcast_v2_7.industry_indices.fields = function(buffer, offset, packet, parent, industry_indices_index)
  local index = offset

  -- Implicit Industry Indices Index
  if industry_indices_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.industry_indices_index, industry_indices_index)
    tree.set_generated(iteration)
  end

  -- Index Name: CHAR
  index, index_name = nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_name.dissect(buffer, index, packet, parent)

  -- Index Value: LONG
  index, index_value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Industry Indices
nseindia_nseslbm_broadcast_nnfbcast_v2_7.industry_indices.dissect = function(buffer, offset, packet, parent, industry_indices_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.industry_indices, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.industry_indices.fields(buffer, offset, packet, parent, industry_indices_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.industry_indices.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.industry_indices.fields(buffer, offset, packet, parent, industry_indices_index)
  end
end

-----------------------------------------------------------------------
-- Broadcast Industry Index Message: Sent as BCAST_IND_INDICES with industry index values and names

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_industry_index_message = {}

-- Size: Broadcast Industry Index Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_industry_index_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.size + 
  17 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.industry_indices.size

-- Display: Broadcast Industry Index Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_industry_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broadcast Industry Index Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_industry_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Industry Indices
  for industry_indices_index = 1, 17 do
    index, industry_indices = nseindia_nseslbm_broadcast_nnfbcast_v2_7.industry_indices.dissect(buffer, index, packet, parent, industry_indices_index)
  end

  return index
end

-- Dissect: Broadcast Industry Index Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_industry_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_industry_index_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_industry_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_industry_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_industry_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Indices

nseindia_nseslbm_broadcast_nnfbcast_v2_7.indices = {}

-- Size: Indices
nseindia_nseslbm_broadcast_nnfbcast_v2_7.indices.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_name.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_index_value.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_index_value.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_index.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_index.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.percent_change.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_high.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_low.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_upmoves.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_downmoves.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_capitalisation.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler.size

-- Display: Indices
nseindia_nseslbm_broadcast_nnfbcast_v2_7.indices.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Indices
nseindia_nseslbm_broadcast_nnfbcast_v2_7.indices.fields = function(buffer, offset, packet, parent, indices_index)
  local index = offset

  -- Implicit Indices Index
  if indices_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.indices_index, indices_index)
    tree.set_generated(iteration)
  end

  -- Index Name: CHAR
  index, index_name = nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_name.dissect(buffer, index, packet, parent)

  -- Index Value: LONG
  index, index_value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.index_value.dissect(buffer, index, packet, parent)

  -- High Index Value: LONG
  index, high_index_value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_index_value.dissect(buffer, index, packet, parent)

  -- Low Index Value: LONG
  index, low_index_value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_index_value.dissect(buffer, index, packet, parent)

  -- Opening Index: LONG
  index, opening_index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_index.dissect(buffer, index, packet, parent)

  -- Closing Index: LONG
  index, closing_index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_index.dissect(buffer, index, packet, parent)

  -- Percent Change: LONG
  index, percent_change = nseindia_nseslbm_broadcast_nnfbcast_v2_7.percent_change.dissect(buffer, index, packet, parent)

  -- Yearly High: LONG
  index, yearly_high = nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_high.dissect(buffer, index, packet, parent)

  -- Yearly Low: LONG
  index, yearly_low = nseindia_nseslbm_broadcast_nnfbcast_v2_7.yearly_low.dissect(buffer, index, packet, parent)

  -- No Of Upmoves: LONG
  index, no_of_upmoves = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_upmoves.dissect(buffer, index, packet, parent)

  -- No Of Downmoves: LONG
  index, no_of_downmoves = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_downmoves.dissect(buffer, index, packet, parent)

  -- Market Capitalisation: DOUBLE
  index, market_capitalisation = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_capitalisation.dissect(buffer, index, packet, parent)

  -- Net Change Indicator: CHAR
  index, net_change_indicator = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler.size
  end

  return index
end

-- Dissect: Indices
nseindia_nseslbm_broadcast_nnfbcast_v2_7.indices.dissect = function(buffer, offset, packet, parent, indices_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.indices, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.indices.fields(buffer, offset, packet, parent, indices_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.indices.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.indices.fields(buffer, offset, packet, parent, indices_index)
  end
end

-----------------------------------------------------------------------
-- Multiple Index Broadcast Message: Sent as BCAST_INDICES with the CM indices; SLBM itself
-- broadcasts no index

nseindia_nseslbm_broadcast_nnfbcast_v2_7.multiple_index_broadcast_message = {}

-- Size: Multiple Index Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.multiple_index_broadcast_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.size + 
  6 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.indices.size

-- Display: Multiple Index Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.multiple_index_broadcast_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Multiple Index Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.multiple_index_broadcast_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Indices
  for indices_index = 1, 6 do
    index, indices = nseindia_nseslbm_broadcast_nnfbcast_v2_7.indices.dissect(buffer, index, packet, parent, indices_index)
  end

  return index
end

-- Dissect: Multiple Index Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.multiple_index_broadcast_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.multiple_index_broadcast_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.multiple_index_broadcast_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.multiple_index_broadcast_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.multiple_index_broadcast_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broadcast Circuit Check Message: A pulse showing the broadcast circuit is still there with no
-- data to send

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_circuit_check_message = {}

-- Display: Broadcast Circuit Check Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_circuit_check_message.display = function(packet, parent, length)
  return "Broadcast Circuit Check Message"
end


-- Dissect: Broadcast Circuit Check Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_circuit_check_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_circuit_check_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Security Open Message: Sent as SECURITY_OPEN_PRICE with the open price of a security when the
-- market opens

nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_open_message = {}

-- Size: Security Open Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_open_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.size

-- Display: Security Open Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Open Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect(buffer, index, packet, parent)

  -- Token: LONG
  index, token = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.dissect(buffer, index, packet, parent)

  -- Opening Price: LONG
  index, opening_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.opening_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Open Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_open_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_open_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mbo Mbp Indicator: Buy, sell and last trade direction flags, packed into 2 bytes

nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator = {}

-- Size: Mbo Mbp Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.size = 2

-- Parse: Mbo Mbp Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.parse = TvbRange.uint

-- Display: Mbo Mbp Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.display = function(range, value, packet, parent)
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

-- Dissect Bit Fields: Mbo Mbp Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.bits = function(range, value, packet, parent)

  -- Reserved 112: 12 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_112, range, value)

  -- Sell: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.sell, range, value)

  -- Buy: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buy, range, value)

  -- Last Trade Less: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_less, range, value)

  -- Last Trade More: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_more, range, value)
end

-- Dissect: Mbo Mbp Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.size
  local range = buffer(offset, size)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbo_mbp_indicator, range, display)

  if show.structs then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Market Wise Information

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_wise_information = {}

-- Size: Market Wise Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_wise_information.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_volume.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_volume.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.size

-- Display: Market Wise Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_wise_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wise Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_wise_information.fields = function(buffer, offset, packet, parent, market_wise_information_index)
  local index = offset

  -- Implicit Market Wise Information Index
  if market_wise_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_wise_information_index, market_wise_information_index)
    tree.set_generated(iteration)
  end

  -- Mbo Mbp Indicator: Struct of 5 fields
  index, mbo_mbp_indicator = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.dissect(buffer, index, packet, parent)

  -- Buy Volume: LONG
  index, buy_volume = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_volume.dissect(buffer, index, packet, parent)

  -- Buy Price: LONG
  index, buy_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.buy_price.dissect(buffer, index, packet, parent)

  -- Sell Volume: LONG
  index, sell_volume = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_volume.dissect(buffer, index, packet, parent)

  -- Sell Price: LONG
  index, sell_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sell_price.dissect(buffer, index, packet, parent)

  -- Last Trade Price: LONG
  index, last_trade_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Wise Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_wise_information.dissect = function(buffer, offset, packet, parent, market_wise_information_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_wise_information, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_wise_information.fields(buffer, offset, packet, parent, market_wise_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_wise_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_wise_information.fields(buffer, offset, packet, parent, market_wise_information_index)
  end
end

-----------------------------------------------------------------------
-- Marketwatchbroadcast

nseindia_nseslbm_broadcast_nnfbcast_v2_7.marketwatchbroadcast = {}

-- Size: Marketwatchbroadcast
nseindia_nseslbm_broadcast_nnfbcast_v2_7.marketwatchbroadcast.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size + 
  3 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_wise_information.size

-- Display: Marketwatchbroadcast
nseindia_nseslbm_broadcast_nnfbcast_v2_7.marketwatchbroadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Marketwatchbroadcast
nseindia_nseslbm_broadcast_nnfbcast_v2_7.marketwatchbroadcast.fields = function(buffer, offset, packet, parent, marketwatchbroadcast_index)
  local index = offset

  -- Implicit Marketwatchbroadcast Index
  if marketwatchbroadcast_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.marketwatchbroadcast_index, marketwatchbroadcast_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.dissect(buffer, index, packet, parent)

  -- Array Of: Market Wise Information
  for market_wise_information_index = 1, 3 do
    index, market_wise_information = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_wise_information.dissect(buffer, index, packet, parent, market_wise_information_index)
  end

  return index
end

-- Dissect: Marketwatchbroadcast
nseindia_nseslbm_broadcast_nnfbcast_v2_7.marketwatchbroadcast.dissect = function(buffer, offset, packet, parent, marketwatchbroadcast_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.marketwatchbroadcast, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.marketwatchbroadcast.fields(buffer, offset, packet, parent, marketwatchbroadcast_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.marketwatchbroadcast.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.marketwatchbroadcast.fields(buffer, offset, packet, parent, marketwatchbroadcast_index)
  end
end

-----------------------------------------------------------------------
-- Market Watch Update Message: Sent as BCAST_MW_ROUND_ROBIN with the best buy and sell orders and
-- the last trade

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_watch_update_message = {}

-- Size: Market Watch Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_watch_update_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.size + 
  5 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.marketwatchbroadcast.size

-- Display: Market Watch Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_watch_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Watch Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_watch_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Records: SHORT
  index, no_of_records = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Marketwatchbroadcast
  for marketwatchbroadcast_index = 1, 5 do
    index, marketwatchbroadcast = nseindia_nseslbm_broadcast_nnfbcast_v2_7.marketwatchbroadcast.dissect(buffer, index, packet, parent, marketwatchbroadcast_index)
  end

  return index
end

-- Dissect: Market Watch Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_watch_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_watch_update_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_watch_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_watch_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_watch_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mbp Indicator: Buy, sell and last trade direction flags, packed into 2 bytes

nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator = {}

-- Size: Mbp Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.size = 2

-- Parse: Mbp Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.parse = TvbRange.uint

-- Display: Mbp Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.display = function(range, value, packet, parent)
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

-- Dissect Bit Fields: Mbp Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.bits = function(range, value, packet, parent)

  -- Reserved 112: 12 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_112, range, value)

  -- Sell: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.sell, range, value)

  -- Buy: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.buy, range, value)

  -- Last Trade Less: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_less, range, value)

  -- Last Trade More: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.last_trade_more, range, value)
end

-- Dissect: Mbp Indicator
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.size
  local range = buffer(offset, size)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbp_indicator, range, display)

  if show.structs then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mbp Information

nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information = {}

-- Size: Mbp Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_orders.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_buy_sell_flag.size

-- Display: Mbp Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mbp Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.fields = function(buffer, offset, packet, parent, mbp_information_index)
  local index = offset

  -- Implicit Mbp Information Index
  if mbp_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbp_information_index, mbp_information_index)
    tree.set_generated(iteration)
  end

  -- Quantity: LONG
  index, quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.quantity.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.dissect(buffer, index, packet, parent)

  -- Number Of Orders: SHORT
  index, number_of_orders = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_orders.dissect(buffer, index, packet, parent)

  -- Bb Buy Sell Flag: SHORT
  index, bb_buy_sell_flag = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_buy_sell_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mbp Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.dissect = function(buffer, offset, packet, parent, mbp_information_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbp_information, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.fields(buffer, offset, packet, parent, mbp_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.fields(buffer, offset, packet, parent, mbp_information_index)
  end
end

-----------------------------------------------------------------------
-- Interactive Only Mbp Data

nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_only_mbp_data = {}

-- Size: Interactive Only Mbp Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_only_mbp_data.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.size + 
  10 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.size

-- Display: Interactive Only Mbp Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_only_mbp_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Interactive Only Mbp Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_only_mbp_data.fields = function(buffer, offset, packet, parent, interactive_only_mbp_data_index)
  local index = offset

  -- Implicit Interactive Only Mbp Data Index
  if interactive_only_mbp_data_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interactive_only_mbp_data_index, interactive_only_mbp_data_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.dissect(buffer, index, packet, parent)

  -- Trading Status: SHORT
  index, trading_status = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.dissect(buffer, index, packet, parent)

  -- Volume Traded Today: LONG
  index, volume_traded_today = nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.dissect(buffer, index, packet, parent)

  -- Last Traded Price: LONG
  index, last_traded_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.dissect(buffer, index, packet, parent)

  -- Net Change Indicator: CHAR
  index, net_change_indicator = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.dissect(buffer, index, packet, parent)

  -- Net Price Change From Closing Price: LONG
  index, net_price_change_from_closing_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.dissect(buffer, index, packet, parent)

  -- Last Trade Quantity: LONG
  index, last_trade_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.dissect(buffer, index, packet, parent)

  -- Average Trade Price: LONG
  index, average_trade_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status: SHORT
  index, auction_status = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.dissect(buffer, index, packet, parent)

  -- Initiator Type: SHORT
  index, initiator_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.dissect(buffer, index, packet, parent)

  -- Initiator Price: LONG
  index, initiator_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.dissect(buffer, index, packet, parent)

  -- Initiator Quantity: LONG
  index, initiator_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.dissect(buffer, index, packet, parent)

  -- Auction Price: LONG
  index, auction_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.dissect(buffer, index, packet, parent)

  -- Auction Quantity: LONG
  index, auction_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.dissect(buffer, index, packet, parent)

  -- Array Of: Mbp Information
  for mbp_information_index = 1, 10 do
    index, mbp_information = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.dissect(buffer, index, packet, parent, mbp_information_index)
  end

  -- Bb Total Buy Flag: SHORT
  index, bb_total_buy_flag = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.dissect(buffer, index, packet, parent)

  -- Bb Total Sell Flag: SHORT
  index, bb_total_sell_flag = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.dissect(buffer, index, packet, parent)

  -- Total Buy Quantity: DOUBLE
  index, total_buy_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.dissect(buffer, index, packet, parent)

  -- Total Sell Quantity: DOUBLE
  index, total_sell_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.dissect(buffer, index, packet, parent)

  -- Mbp Indicator: Struct of 5 fields
  index, mbp_indicator = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_indicator.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Interactive Only Mbp Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_only_mbp_data.dissect = function(buffer, offset, packet, parent, interactive_only_mbp_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interactive_only_mbp_data, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_only_mbp_data.fields(buffer, offset, packet, parent, interactive_only_mbp_data_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_only_mbp_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_only_mbp_data.fields(buffer, offset, packet, parent, interactive_only_mbp_data_index)
  end
end

-----------------------------------------------------------------------
-- Only Market By Price Update Message: Sent as BCAST_ONLY_MBP with the best buy and sell prices

nseindia_nseslbm_broadcast_nnfbcast_v2_7.only_market_by_price_update_message = {}

-- Size: Only Market By Price Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.only_market_by_price_update_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.size + 
  2 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_only_mbp_data.size

-- Display: Only Market By Price Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.only_market_by_price_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Only Market By Price Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.only_market_by_price_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Records: SHORT
  index, no_of_records = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Interactive Only Mbp Data
  for interactive_only_mbp_data_index = 1, 2 do
    index, interactive_only_mbp_data = nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_only_mbp_data.dissect(buffer, index, packet, parent, interactive_only_mbp_data_index)
  end

  return index
end

-- Dissect: Only Market By Price Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.only_market_by_price_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.only_market_by_price_update_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.only_market_by_price_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.only_market_by_price_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.only_market_by_price_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Mbo Mbp Terms: Minimum fill and all or none terms, packed into 2 bytes

nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms = {}

-- Size: St Mbo Mbp Terms
nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.size = 2

-- Parse: St Mbo Mbp Terms
nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.parse = TvbRange.uint

-- Display: St Mbo Mbp Terms
nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Aon flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Aon"
  end
  -- Is Mf flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Mf"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Mbo Mbp Terms
nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.bits = function(range, value, packet, parent)

  -- Reserved 114: 14 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_114, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.aon, range, value)

  -- Mf: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mf, range, value)
end

-- Dissect: St Mbo Mbp Terms
nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.size
  local range = buffer(offset, size)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.st_mbo_mbp_terms, range, display)

  if show.structs then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mbo Information

nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_information = {}

-- Size: Mbo Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_information.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_id.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.qty.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.min_fill_qty.size

-- Display: Mbo Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mbo Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_information.fields = function(buffer, offset, packet, parent, mbo_information_index)
  local index = offset

  -- Implicit Mbo Information Index
  if mbo_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbo_information_index, mbo_information_index)
    tree.set_generated(iteration)
  end

  -- Trader Id: LONG
  index, trader_id = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trader_id.dissect(buffer, index, packet, parent)

  -- Qty: LONG
  index, qty = nseindia_nseslbm_broadcast_nnfbcast_v2_7.qty.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.price.dissect(buffer, index, packet, parent)

  -- St Mbo Mbp Terms: Struct of 3 fields
  index, st_mbo_mbp_terms = nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_mbo_mbp_terms.dissect(buffer, index, packet, parent)

  -- Min Fill Qty: LONG
  index, min_fill_qty = nseindia_nseslbm_broadcast_nnfbcast_v2_7.min_fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mbo Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_information.dissect = function(buffer, offset, packet, parent, mbo_information_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.mbo_information, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_information.fields(buffer, offset, packet, parent, mbo_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_information.fields(buffer, offset, packet, parent, mbo_information_index)
  end
end

-----------------------------------------------------------------------
-- Interactive Mbo Data

nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_mbo_data = {}

-- Size: Interactive Mbo Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_mbo_data.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.size + 
  10 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_information.size

-- Display: Interactive Mbo Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_mbo_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Interactive Mbo Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_mbo_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_type.dissect(buffer, index, packet, parent)

  -- Trading Status: SHORT
  index, trading_status = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trading_status.dissect(buffer, index, packet, parent)

  -- Volume Traded Today: LONG
  index, volume_traded_today = nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_traded_today.dissect(buffer, index, packet, parent)

  -- Last Traded Price: LONG
  index, last_traded_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_traded_price.dissect(buffer, index, packet, parent)

  -- Net Change Indicator: CHAR
  index, net_change_indicator = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_change_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size
  end

  -- Net Price Change From Closing Price: LONG
  index, net_price_change_from_closing_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_price_change_from_closing_price.dissect(buffer, index, packet, parent)

  -- Last Trade Quantity: LONG
  index, last_trade_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_quantity.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nseslbm_broadcast_nnfbcast_v2_7.last_trade_time.dissect(buffer, index, packet, parent)

  -- Average Trade Price: LONG
  index, average_trade_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.average_trade_price.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status: SHORT
  index, auction_status = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.dissect(buffer, index, packet, parent)

  -- Initiator Type: SHORT
  index, initiator_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.dissect(buffer, index, packet, parent)

  -- Initiator Price: LONG
  index, initiator_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_price.dissect(buffer, index, packet, parent)

  -- Initiator Quantity: LONG
  index, initiator_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_quantity.dissect(buffer, index, packet, parent)

  -- Auction Price: LONG
  index, auction_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.dissect(buffer, index, packet, parent)

  -- Auction Quantity: LONG
  index, auction_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_quantity.dissect(buffer, index, packet, parent)

  -- Array Of: Mbo Information
  for mbo_information_index = 1, 10 do
    index, mbo_information = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_information.dissect(buffer, index, packet, parent, mbo_information_index)
  end

  return index
end

-- Dissect: Interactive Mbo Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_mbo_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interactive_mbo_data, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_mbo_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_mbo_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_mbo_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market By Order Market By Price Update Message: Sent as BCAST_MBO_MBP_UPDATE with the best buy
-- and sell orders and prices

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_by_order_market_by_price_update_message = {}

-- Size: Market By Order Market By Price Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_by_order_market_by_price_update_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_mbo_data.size + 
  10 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.size

-- Display: Market By Order Market By Price Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_by_order_market_by_price_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market By Order Market By Price Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_by_order_market_by_price_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Interactive Mbo Data: Struct of 19 fields
  index, interactive_mbo_data = nseindia_nseslbm_broadcast_nnfbcast_v2_7.interactive_mbo_data.dissect(buffer, index, packet, parent)

  -- Array Of: Mbp Information
  for mbp_information_index = 1, 10 do
    index, mbp_information = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbp_information.dissect(buffer, index, packet, parent, mbp_information_index)
  end

  -- Bb Total Buy Flag: SHORT
  index, bb_total_buy_flag = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_buy_flag.dissect(buffer, index, packet, parent)

  -- Bb Total Sell Flag: SHORT
  index, bb_total_sell_flag = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bb_total_sell_flag.dissect(buffer, index, packet, parent)

  -- Total Buy Quantity: DOUBLE
  index, total_buy_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_quantity.dissect(buffer, index, packet, parent)

  -- Total Sell Quantity: DOUBLE
  index, total_sell_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_quantity.dissect(buffer, index, packet, parent)

  -- Mbo Mbp Indicator: Struct of 5 fields
  index, mbo_mbp_indicator = nseindia_nseslbm_broadcast_nnfbcast_v2_7.mbo_mbp_indicator.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.closing_price.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.low_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market By Order Market By Price Update Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_by_order_market_by_price_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_by_order_market_by_price_update_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_by_order_market_by_price_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_by_order_market_by_price_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_by_order_market_by_price_update_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Ticker Index Information

nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_index_information = {}

-- Size: Ticker Index Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_index_information.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_volume.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index_value.size

-- Display: Ticker Index Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_index_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ticker Index Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_index_information.fields = function(buffer, offset, packet, parent, ticker_index_information_index)
  local index = offset

  -- Implicit Ticker Index Information Index
  if ticker_index_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.ticker_index_information_index, ticker_index_information_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_price.dissect(buffer, index, packet, parent)

  -- Fill Volume: LONG
  index, fill_volume = nseindia_nseslbm_broadcast_nnfbcast_v2_7.fill_volume.dissect(buffer, index, packet, parent)

  -- Market Index Value: LONG
  index, market_index_value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Ticker Index Information
nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_index_information.dissect = function(buffer, offset, packet, parent, ticker_index_information_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.ticker_index_information, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_index_information.fields(buffer, offset, packet, parent, ticker_index_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_index_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_index_information.fields(buffer, offset, packet, parent, ticker_index_information_index)
  end
end

-----------------------------------------------------------------------
-- Ticker And Market Index Message: Sent as BCAST_TICKER_AND_MKT_INDEX with ticker and market index
-- information

nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_and_market_index_message = {}

-- Size: Ticker And Market Index Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_and_market_index_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.size + 
  25 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_index_information.size

-- Display: Ticker And Market Index Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_and_market_index_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ticker And Market Index Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_and_market_index_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Ticker Index Information
  for ticker_index_information_index = 1, 25 do
    index, ticker_index_information = nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_index_information.dissect(buffer, index, packet, parent, ticker_index_information_index)
  end

  return index
end

-- Dissect: Ticker And Market Index Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_and_market_index_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.ticker_and_market_index_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_and_market_index_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_and_market_index_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_and_market_index_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broadcast Destination: Destination of a broadcast message, packed into 2 bytes

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination = {}

-- Size: Broadcast Destination
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.size = 2

-- Parse: Broadcast Destination
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.parse = TvbRange.uint

-- Display: Broadcast Destination
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Trader Ws flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Trader Ws"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Broadcast Destination
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.bits = function(range, value, packet, parent)

  -- Reserved 115: 15 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_115, range, value)

  -- Trader Ws: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.trader_ws, range, value)
end

-- Dissect: Broadcast Destination
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.size
  local range = buffer(offset, size)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_destination, range, display)

  if show.structs then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Normal Market Preopen Ended Message: Sent as BC_NORMAL_MKT_PREOPEN_ENDED when the preopen period
-- ends

nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal_market_preopen_ended_message = {}

-- Size: Normal Market Preopen Ended Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal_market_preopen_ended_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.size

-- Display: Normal Market Preopen Ended Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal_market_preopen_ended_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Normal Market Preopen Ended Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal_market_preopen_ended_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Normal Market Preopen Ended Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal_market_preopen_ended_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.normal_market_preopen_ended_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal_market_preopen_ended_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal_market_preopen_ended_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal_market_preopen_ended_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Preopen Shutdown Message: Sent as BC_PREOPEN_SHUTDOWN_MSG when the market is preopened

nseindia_nseslbm_broadcast_nnfbcast_v2_7.preopen_shutdown_message = {}

-- Size: Preopen Shutdown Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.preopen_shutdown_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.size

-- Display: Preopen Shutdown Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.preopen_shutdown_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Preopen Shutdown Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.preopen_shutdown_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Preopen Shutdown Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.preopen_shutdown_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.preopen_shutdown_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.preopen_shutdown_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.preopen_shutdown_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.preopen_shutdown_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Close Message: Sent as BC_CLOSE_MESSAGE when the market is closed

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_close_message = {}

-- Size: Market Close Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_close_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.size

-- Display: Market Close Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_close_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Close Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_close_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Close Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_close_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_close_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_close_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_close_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_close_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Open Message: Sent as BC_OPEN_MESSAGE when the market is opened

nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_open_message = {}

-- Size: Market Open Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_open_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.size

-- Display: Market Open Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Open Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_type.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Open Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.market_open_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_open_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Change Of Auction Status Message: Sent as BC_AUCTION_STATUS_CHANGE when the status of an auction
-- in CM changes

nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_auction_status_message = {}

-- Size: Change Of Auction Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_auction_status_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status_char.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.size

-- Display: Change Of Auction Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_auction_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Change Of Auction Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_auction_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status Char: CHAR
  index, auction_status_char = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status_char.dissect(buffer, index, packet, parent)

  -- Action Code: CHAR
  index, action_code = nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Change Of Auction Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_auction_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_of_auction_status_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_auction_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_auction_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_auction_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Auction Inq Info: ST_AUCTION_INQ_INFO

nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_auction_inq_info = {}

-- Size: St Auction Inq Info
nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_auction_inq_info.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_qty.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_qty.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_qty.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.settlement_period.size

-- Display: St Auction Inq Info
nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_auction_inq_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Auction Inq Info
nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_auction_inq_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status: SHORT
  index, auction_status = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_status.dissect(buffer, index, packet, parent)

  -- Initiator Type: SHORT
  index, initiator_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.initiator_type.dissect(buffer, index, packet, parent)

  -- Total Buy Qty: LONG
  index, total_buy_qty = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_buy_qty.dissect(buffer, index, packet, parent)

  -- Best Buy Price: LONG
  index, best_buy_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_buy_price.dissect(buffer, index, packet, parent)

  -- Total Sell Qty: LONG
  index, total_sell_qty = nseindia_nseslbm_broadcast_nnfbcast_v2_7.total_sell_qty.dissect(buffer, index, packet, parent)

  -- Best Sell Price: LONG
  index, best_sell_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.best_sell_price.dissect(buffer, index, packet, parent)

  -- Auction Price: LONG
  index, auction_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_price.dissect(buffer, index, packet, parent)

  -- Auction Qty: LONG
  index, auction_qty = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_qty.dissect(buffer, index, packet, parent)

  -- Settlement Period: SHORT
  index, settlement_period = nseindia_nseslbm_broadcast_nnfbcast_v2_7.settlement_period.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Auction Inq Info
nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_auction_inq_info.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.st_auction_inq_info, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_auction_inq_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_auction_inq_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_auction_inq_info.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Auction Activity Message: Sent as BCAST_AUCTION_INQUIRY_OUT for any auction related activity in
-- CM

nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_activity_message = {}

-- Size: Auction Activity Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_activity_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_auction_inq_info.size

-- Display: Auction Activity Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_activity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Activity Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_activity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- St Auction Inq Info: Struct of 11 fields
  index, st_auction_inq_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.st_auction_inq_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Activity Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_activity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.auction_activity_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_activity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_activity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_activity_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broker Reactivated Message: Sent as BROADCAST_BROKER_ACTIVATED when a deactivated broker is
-- reactivated

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_reactivated_message = {}

-- Size: Broker Reactivated Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_reactivated_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_code.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.counter_broker_code.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.size

-- Display: Broker Reactivated Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_reactivated_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broker Reactivated Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_reactivated_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Code: CHAR
  index, broker_code = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_code.dissect(buffer, index, packet, parent)

  -- Counter Broker Code: CHAR
  index, counter_broker_code = nseindia_nseslbm_broadcast_nnfbcast_v2_7.counter_broker_code.dissect(buffer, index, packet, parent)

  -- Warning Type: SHORT
  index, warning_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect(buffer, index, packet, parent)

  -- Trade Number: LONG
  index, trade_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Price: LONG
  index, trade_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: LONG
  index, trade_volume = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.dissect(buffer, index, packet, parent)

  -- Final: CHAR
  index, final = nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broker Reactivated Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_reactivated_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broker_reactivated_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_reactivated_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_reactivated_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_reactivated_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Turnover Limit Exceeded Message: Sent as BCAST_TURNOVER_EXCEEDED when a broker's turnover is
-- about to exceed or has exceeded its limit

nseindia_nseslbm_broadcast_nnfbcast_v2_7.turnover_limit_exceeded_message = {}

-- Size: Turnover Limit Exceeded Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.turnover_limit_exceeded_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_code.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.counter_broker_code.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.size

-- Display: Turnover Limit Exceeded Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.turnover_limit_exceeded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Turnover Limit Exceeded Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.turnover_limit_exceeded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Code: CHAR
  index, broker_code = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_code.dissect(buffer, index, packet, parent)

  -- Counter Broker Code: CHAR
  index, counter_broker_code = nseindia_nseslbm_broadcast_nnfbcast_v2_7.counter_broker_code.dissect(buffer, index, packet, parent)

  -- Warning Type: SHORT
  index, warning_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_type.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect(buffer, index, packet, parent)

  -- Trade Number: LONG
  index, trade_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Price: LONG
  index, trade_price = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: LONG
  index, trade_volume = nseindia_nseslbm_broadcast_nnfbcast_v2_7.trade_volume.dissect(buffer, index, packet, parent)

  -- Final: CHAR
  index, final = nseindia_nseslbm_broadcast_nnfbcast_v2_7.final.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Turnover Limit Exceeded Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.turnover_limit_exceeded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.turnover_limit_exceeded_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.turnover_limit_exceeded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.turnover_limit_exceeded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.turnover_limit_exceeded_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Status Per Market

nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_status_per_market = {}

-- Size: Security Status Per Market
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_status_per_market.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.size

-- Display: Security Status Per Market
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_status_per_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Per Market
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_status_per_market.fields = function(buffer, offset, packet, parent, security_status_per_market_index)
  local index = offset

  -- Implicit Security Status Per Market Index
  if security_status_per_market_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_status_per_market_index, security_status_per_market_index)
    tree.set_generated(iteration)
  end

  -- Status: SHORT
  index, status = nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Per Market
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_status_per_market.dissect = function(buffer, offset, packet, parent, security_status_per_market_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_status_per_market, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_status_per_market.fields(buffer, offset, packet, parent, security_status_per_market_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_status_per_market.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_status_per_market.fields(buffer, offset, packet, parent, security_status_per_market_index)
  end
end

-----------------------------------------------------------------------
-- Token And Eligibility

nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility = {}

-- Size: Token And Eligibility
nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size + 
  4 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_status_per_market.size

-- Display: Token And Eligibility
nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Token And Eligibility
nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.fields = function(buffer, offset, packet, parent, token_and_eligibility_index)
  local index = offset

  -- Implicit Token And Eligibility Index
  if token_and_eligibility_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.token_and_eligibility_index, token_and_eligibility_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.dissect(buffer, index, packet, parent)

  -- Array Of: Security Status Per Market
  for security_status_per_market_index = 1, 4 do
    index, security_status_per_market = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_status_per_market.dissect(buffer, index, packet, parent, security_status_per_market_index)
  end

  return index
end

-- Dissect: Token And Eligibility
nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.dissect = function(buffer, offset, packet, parent, token_and_eligibility_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.token_and_eligibility, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
  end
end

-----------------------------------------------------------------------
-- Change Of Security Status Preopen Message: Sent as BCAST_SECURITY_STATUS_CHG_PREOPEN

nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_preopen_message = {}

-- Size: Change Of Security Status Preopen Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_preopen_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.size + 
  35 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.size

-- Display: Change Of Security Status Preopen Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_preopen_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Change Of Security Status Preopen Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_preopen_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Token And Eligibility
  for token_and_eligibility_index = 1, 35 do
    index, token_and_eligibility = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.dissect(buffer, index, packet, parent, token_and_eligibility_index)
  end

  return index
end

-- Dissect: Change Of Security Status Preopen Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_preopen_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_of_security_status_preopen_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_preopen_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_preopen_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_preopen_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Change Of Security Status Message: Sent as BCAST_SECURITY_STATUS_CHG when the status of a
-- security changes

nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_message = {}

-- Size: Change Of Security Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.size + 
  35 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.size

-- Display: Change Of Security Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Change Of Security Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Token And Eligibility
  for token_and_eligibility_index = 1, 35 do
    index, token_and_eligibility = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token_and_eligibility.dissect(buffer, index, packet, parent, token_and_eligibility_index)
  end

  return index
end

-- Dissect: Change Of Security Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_of_security_status_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Change Participant Status Message: Sent as BCAST_PART_MSTR_CHG whenever there is a participant
-- change

nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_participant_status_message = {}

-- Size: Change Participant Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_participant_status_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_id.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_name.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_update_date_time.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.size

-- Display: Change Participant Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_participant_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Change Participant Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_participant_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: CHAR
  index, participant_id = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Name: CHAR
  index, participant_name = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_name.dissect(buffer, index, packet, parent)

  -- Participant Status: CHAR
  index, participant_status = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_status.dissect(buffer, index, packet, parent)

  -- Participant Update Date Time: LONG
  index, participant_update_date_time = nseindia_nseslbm_broadcast_nnfbcast_v2_7.participant_update_date_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Change Participant Status Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_participant_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_participant_status_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_participant_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_participant_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_participant_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purpose: Corporate action flags, packed into 2 bytes

nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose = {}

-- Size: Purpose
nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.size = 2

-- Parse: Purpose
nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.parse = TvbRange.uint

-- Display: Purpose
nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.display = function(range, value, packet, parent)
  local flags = {}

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

-- Dissect Bit Fields: Purpose
nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.bits = function(range, value, packet, parent)

  -- Reserved 110: 10 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_110, range, value)

  -- Egm: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.egm, range, value)

  -- Agm: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.agm, range, value)

  -- Interest: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.interest, range, value)

  -- Bonus: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bonus, range, value)

  -- Rights: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.rights, range, value)

  -- Dividend: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.dividend, range, value)
end

-- Dissect: Purpose
nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.size
  local range = buffer(offset, size)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.purpose, range, display)

  if show.structs then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Eligiblity Indicators: Order attributes a security allows, packed into 2 bytes

nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators = {}

-- Size: Eligiblity Indicators
nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.size = 2

-- Parse: Eligiblity Indicators
nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.parse = TvbRange.uint

-- Display: Eligiblity Indicators
nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Allow Repay flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Allow Repay"
  end
  -- Is Allow Recall flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Allow Recall"
  end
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

-- Dissect Bit Fields: Eligiblity Indicators
nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.bits = function(range, value, packet, parent)

  -- Indicators Reserved 18: 8 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.indicators_reserved_18, range, value)

  -- Allow Repay: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.allow_repay, range, value)

  -- Allow Recall: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.allow_recall, range, value)

  -- Indicators Reserved 1113: 3 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.indicators_reserved_1113, range, value)

  -- Minimum Fill: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.minimum_fill, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.aon, range, value)

  -- Participate In Market Index: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.participate_in_market_index, range, value)
end

-- Dissect: Eligiblity Indicators
nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.size
  local range = buffer(offset, size)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.eligiblity_indicators, range, display)

  if show.structs then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Security Eligibility Flags: Eligibility of a security in one market, packed into 1 byte

nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags = {}

-- Size: Security Eligibility Flags
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.size = 1

-- Parse: Security Eligibility Flags
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.parse = TvbRange.le_uint

-- Display: Security Eligibility Flags
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Eligibility flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Eligibility"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Eligibility Flags
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.bits = function(range, value, packet, parent)

  -- Reserved 17: 7 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_17, range, value)

  -- Eligibility: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.eligibility, range, value)
end

-- Dissect: Security Eligibility Flags
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.size
  local range = buffer(offset, size)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_eligibility_flags, range, display)

  if show.structs then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Security Eligibility Per Market

nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_per_market = {}

-- Size: Security Eligibility Per Market
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_per_market.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.size

-- Display: Security Eligibility Per Market
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_per_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Eligibility Per Market
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_per_market.fields = function(buffer, offset, packet, parent, security_eligibility_per_market_index)
  local index = offset

  -- Implicit Security Eligibility Per Market Index
  if security_eligibility_per_market_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_eligibility_per_market_index, security_eligibility_per_market_index)
    tree.set_generated(iteration)
  end

  -- Security Eligibility Flags: Struct of 2 fields
  index, security_eligibility_flags = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_flags.dissect(buffer, index, packet, parent)

  -- Status: SHORT
  index, status = nseindia_nseslbm_broadcast_nnfbcast_v2_7.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Eligibility Per Market
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_per_market.dissect = function(buffer, offset, packet, parent, security_eligibility_per_market_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_eligibility_per_market, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_per_market.fields(buffer, offset, packet, parent, security_eligibility_per_market_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_per_market.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_per_market.fields(buffer, offset, packet, parent, security_eligibility_per_market_index)
  end
end

-----------------------------------------------------------------------
-- Change In Security Master Message: Sent as BCAST_SECURITY_MSTR_CHG whenever a parameter of a
-- security changes

nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_security_master_message = {}

-- Size: Change In Security Master Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_security_master_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.issued_capital.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.freeze_percent.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.credit_rating.size + 
  4 * nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_per_market.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_rate.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_start_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.interest_payment_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_maturity_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.name.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.listing_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.expulsion_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.re_admission_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.record_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.expiry_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_start_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_end_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_start_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_end_date.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.local_update_date_time.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.remark.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.face_value.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.isin_number.size

-- Display: Change In Security Master Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_security_master_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Change In Security Master Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_security_master_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nseindia_nseslbm_broadcast_nnfbcast_v2_7.token.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseslbm_broadcast_nnfbcast_v2_7.sec_info.dissect(buffer, index, packet, parent)

  -- Instrument Type: SHORT
  index, instrument_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.instrument_type.dissect(buffer, index, packet, parent)

  -- Permitted To Trade: SHORT
  index, permitted_to_trade = nseindia_nseslbm_broadcast_nnfbcast_v2_7.permitted_to_trade.dissect(buffer, index, packet, parent)

  -- Issued Capital: DOUBLE
  index, issued_capital = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issued_capital.dissect(buffer, index, packet, parent)

  -- Warning Percent: SHORT
  index, warning_percent = nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.dissect(buffer, index, packet, parent)

  -- Freeze Percent: SHORT
  index, freeze_percent = nseindia_nseslbm_broadcast_nnfbcast_v2_7.freeze_percent.dissect(buffer, index, packet, parent)

  -- Credit Rating: CHAR
  index, credit_rating = nseindia_nseslbm_broadcast_nnfbcast_v2_7.credit_rating.dissect(buffer, index, packet, parent)

  -- Array Of: Security Eligibility Per Market
  for security_eligibility_per_market_index = 1, 4 do
    index, security_eligibility_per_market = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligibility_per_market.dissect(buffer, index, packet, parent, security_eligibility_per_market_index)
  end

  -- Issue Rate: SHORT
  index, issue_rate = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_rate.dissect(buffer, index, packet, parent)

  -- Issue Start Date: LONG
  index, issue_start_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_start_date.dissect(buffer, index, packet, parent)

  -- Interest Payment Date: LONG
  index, interest_payment_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.interest_payment_date.dissect(buffer, index, packet, parent)

  -- Issue Maturity Date: LONG
  index, issue_maturity_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.issue_maturity_date.dissect(buffer, index, packet, parent)

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.dissect(buffer, index, packet, parent)

  -- Name: CHAR
  index, name = nseindia_nseslbm_broadcast_nnfbcast_v2_7.name.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_1.size
  end

  -- Listing Date: LONG
  index, listing_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.listing_date.dissect(buffer, index, packet, parent)

  -- Expulsion Date: LONG
  index, expulsion_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.expulsion_date.dissect(buffer, index, packet, parent)

  -- Re Admission Date: LONG
  index, re_admission_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.re_admission_date.dissect(buffer, index, packet, parent)

  -- Record Date: LONG
  index, record_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.record_date.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.expiry_date.dissect(buffer, index, packet, parent)

  -- No Delivery Start Date: LONG
  index, no_delivery_start_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_start_date.dissect(buffer, index, packet, parent)

  -- No Delivery End Date: LONG
  index, no_delivery_end_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.no_delivery_end_date.dissect(buffer, index, packet, parent)

  -- Eligiblity Indicators: Struct of 7 fields
  index, eligiblity_indicators = nseindia_nseslbm_broadcast_nnfbcast_v2_7.eligiblity_indicators.dissect(buffer, index, packet, parent)

  -- Book Closure Start Date: LONG
  index, book_closure_start_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_start_date.dissect(buffer, index, packet, parent)

  -- Book Closure End Date: LONG
  index, book_closure_end_date = nseindia_nseslbm_broadcast_nnfbcast_v2_7.book_closure_end_date.dissect(buffer, index, packet, parent)

  -- Purpose: Struct of 7 fields
  index, purpose = nseindia_nseslbm_broadcast_nnfbcast_v2_7.purpose.dissect(buffer, index, packet, parent)

  -- Local Update Date Time: LONG
  index, local_update_date_time = nseindia_nseslbm_broadcast_nnfbcast_v2_7.local_update_date_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nseindia_nseslbm_broadcast_nnfbcast_v2_7.delete_flag.dissect(buffer, index, packet, parent)

  -- Remark: CHAR
  index, remark = nseindia_nseslbm_broadcast_nnfbcast_v2_7.remark.dissect(buffer, index, packet, parent)

  -- Face Value: LONG
  index, face_value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.face_value.dissect(buffer, index, packet, parent)

  -- Isin Number: CHAR
  index, isin_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.isin_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Change In Security Master Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_security_master_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_in_security_master_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_security_master_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_security_master_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_security_master_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Eligible Indicators: Order attributes the system allows, packed into 2 bytes

nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators = {}

-- Size: Security Eligible Indicators
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.size = 2

-- Parse: Security Eligible Indicators
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.parse = TvbRange.uint

-- Display: Security Eligible Indicators
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Books Merged flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Books Merged"
  end
  -- Is Minimum Fill flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Minimum Fill"
  end
  -- Is Aon flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Aon"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Eligible Indicators
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.bits = function(range, value, packet, parent)

  -- Reserved 113: 13 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.reserved_113, range, value)

  -- Books Merged: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.books_merged, range, value)

  -- Minimum Fill: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.minimum_fill, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.aon, range, value)
end

-- Dissect: Security Eligible Indicators
nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.size
  local range = buffer(offset, size)
  local value = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.parse(range)
  local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.security_eligible_indicators, range, display)

  if show.structs then
    nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Change In System Status Parameters Message: Sent as BCAST_SYSTEM_INFORMATION_OUT when global
-- operating parameters or market status change

nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_system_status_parameters_message = {}

-- Size: Change In System Status Parameters Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_system_status_parameters_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_normal.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_spot.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_auction.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.competitor_period.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.solicitor_period.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_freeze_percent.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.terminal_idle_time.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.maximum_gtc_days.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.disclosed_quantity_percent_allowed.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.size

-- Display: Change In System Status Parameters Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_system_status_parameters_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Change In System Status Parameters Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_system_status_parameters_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Normal: SHORT
  index, normal = nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal.dissect(buffer, index, packet, parent)

  -- Oddlot: SHORT
  index, oddlot = nseindia_nseslbm_broadcast_nnfbcast_v2_7.oddlot.dissect(buffer, index, packet, parent)

  -- Spot: SHORT
  index, spot = nseindia_nseslbm_broadcast_nnfbcast_v2_7.spot.dissect(buffer, index, packet, parent)

  -- Auction: SHORT
  index, auction = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction.dissect(buffer, index, packet, parent)

  -- Market Index: LONG
  index, market_index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_index.dissect(buffer, index, packet, parent)

  -- Default Settlement Period Normal: SHORT
  index, default_settlement_period_normal = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_normal.dissect(buffer, index, packet, parent)

  -- Default Settlement Period Spot: SHORT
  index, default_settlement_period_spot = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_spot.dissect(buffer, index, packet, parent)

  -- Default Settlement Period Auction: SHORT
  index, default_settlement_period_auction = nseindia_nseslbm_broadcast_nnfbcast_v2_7.default_settlement_period_auction.dissect(buffer, index, packet, parent)

  -- Competitor Period: SHORT
  index, competitor_period = nseindia_nseslbm_broadcast_nnfbcast_v2_7.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nseindia_nseslbm_broadcast_nnfbcast_v2_7.solicitor_period.dissect(buffer, index, packet, parent)

  -- Warning Percent: SHORT
  index, warning_percent = nseindia_nseslbm_broadcast_nnfbcast_v2_7.warning_percent.dissect(buffer, index, packet, parent)

  -- Volume Freeze Percent: SHORT
  index, volume_freeze_percent = nseindia_nseslbm_broadcast_nnfbcast_v2_7.volume_freeze_percent.dissect(buffer, index, packet, parent)

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.size
  end

  -- Terminal Idle Time: SHORT
  index, terminal_idle_time = nseindia_nseslbm_broadcast_nnfbcast_v2_7.terminal_idle_time.dissect(buffer, index, packet, parent)

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nseindia_nseslbm_broadcast_nnfbcast_v2_7.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nseindia_nseslbm_broadcast_nnfbcast_v2_7.tick_size.dissect(buffer, index, packet, parent)

  -- Maximum Gtc Days: SHORT
  index, maximum_gtc_days = nseindia_nseslbm_broadcast_nnfbcast_v2_7.maximum_gtc_days.dissect(buffer, index, packet, parent)

  -- Security Eligible Indicators: Struct of 4 fields
  index, security_eligible_indicators = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_eligible_indicators.dissect(buffer, index, packet, parent)

  -- Disclosed Quantity Percent Allowed: SHORT
  index, disclosed_quantity_percent_allowed = nseindia_nseslbm_broadcast_nnfbcast_v2_7.disclosed_quantity_percent_allowed.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.size
  end

  return index
end

-- Dissect: Change In System Status Parameters Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_system_status_parameters_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.change_in_system_status_parameters_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_system_status_parameters_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_system_status_parameters_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_system_status_parameters_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- General Message Broadcast Message: Sent as BCAST_JRNL_VCT_MSG for a general message to all
-- traders

nseindia_nseslbm_broadcast_nnfbcast_v2_7.general_message_broadcast_message = {}

-- Size: General Message Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.general_message_broadcast_message.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.branch_number.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_number.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.size

-- Display: General Message Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.general_message_broadcast_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: General Message Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.general_message_broadcast_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Branch Number: SHORT
  index, branch_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.branch_number.dissect(buffer, index, packet, parent)

  -- Broker Number: CHAR
  index, broker_number = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_number.dissect(buffer, index, packet, parent)

  -- Action Code: CHAR
  index, action_code = nseindia_nseslbm_broadcast_nnfbcast_v2_7.action_code.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_4.size
  end

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: General Message Broadcast Message
nseindia_nseslbm_broadcast_nnfbcast_v2_7.general_message_broadcast_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.general_message_broadcast_message, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.general_message_broadcast_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.general_message_broadcast_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.general_message_broadcast_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Payload: Branch

nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_payload = {}

-- Dispatch: Message Payload
nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_payload.dispatch = {
  [6501] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.general_message_broadcast_message.dissect,
  [7206] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_system_status_parameters_message.dissect,
  [7305] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_in_security_master_message.dissect,
  [7306] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_participant_status_message.dissect,
  [7320] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_message.dissect,
  [7210] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_security_status_preopen_message.dissect,
  [9010] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.turnover_limit_exceeded_message.dissect,
  [9011] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broker_reactivated_message.dissect,
  [6582] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.auction_activity_message.dissect,
  [6581] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.change_of_auction_status_message.dissect,
  [6511] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_open_message.dissect,
  [6521] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_close_message.dissect,
  [6531] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.preopen_shutdown_message.dissect,
  [6571] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.normal_market_preopen_ended_message.dissect,
  [7202] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.ticker_and_market_index_message.dissect,
  [7200] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_by_order_market_by_price_update_message.dissect,
  [7208] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.only_market_by_price_update_message.dissect,
  [7201] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_watch_update_message.dissect,
  [6013] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.security_open_message.dissect,
  [6541] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_circuit_check_message.dissect,
  [7207] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.multiple_index_broadcast_message.dissect,
  [7203] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_industry_index_message.dissect,
  [7211] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_buy_back_information_message.dissect,
  [1833] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.market_statistics_report_message.dissect,
  [5294] = nseindia_nseslbm_broadcast_nnfbcast_v2_7.contingency_broadcast_message.dissect,
}

-- Dissect: Message Payload
nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Bcast Header: BCAST_HEADER

nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_header = {}

-- Size: Bcast Header
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_header.size =
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.log_time.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.alpha_char.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.error_code.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.bc_seq_no.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.time_stamp_2.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2.size + 
  nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_length.size

-- Display: Bcast Header
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bcast Header
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 0: CHAR
  if show.padding then
    index, reserved_0 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_0.size
  end

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_2.size
  end

  -- Log Time: LONG
  index, log_time = nseindia_nseslbm_broadcast_nnfbcast_v2_7.log_time.dissect(buffer, index, packet, parent)

  -- Alpha Char: CHAR
  index, alpha_char = nseindia_nseslbm_broadcast_nnfbcast_v2_7.alpha_char.dissect(buffer, index, packet, parent)

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nseslbm_broadcast_nnfbcast_v2_7.transaction_code.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nseslbm_broadcast_nnfbcast_v2_7.error_code.dissect(buffer, index, packet, parent)

  -- Bc Seq No: LONG
  index, bc_seq_no = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bc_seq_no.dissect(buffer, index, packet, parent)

  -- Reserved 18: CHAR
  if show.padding then
    index, reserved_18 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_18.size
  end

  -- Reserved 19: CHAR
  if show.padding then
    index, reserved_19 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.reserved_19.size
  end

  -- Time Stamp 2: CHAR
  index, time_stamp_2 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.time_stamp_2.dissect(buffer, index, packet, parent)

  -- Filler 2: BYTE
  if show.padding then
    index, filler_2 = nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.filler_2.size
  end

  -- Message Length: SHORT
  index, message_length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bcast Header
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bcast_header, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broadcast Data: Broadcast data, inflated first when it arrives compressed

nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_data = {}

-- Calculate size of: Broadcast Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_data.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_market_type.size

  index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved.size

  index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_header.size

  -- Calculate runtime size of Message Payload field
  local message_payload_offset = offset + index
  local message_payload_type = buffer(message_payload_offset - 30, 2):int()
  index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_payload.size(buffer, message_payload_offset, message_payload_type)

  return index
end

-- Display: Broadcast Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broadcast Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bcast Market Type: CHAR
  index, bcast_market_type = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_market_type.dissect(buffer, index, packet, parent)

  -- Bcast Reserved: CHAR
  if show.padding then
    index, bcast_reserved = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_reserved.size
  end

  -- Bcast Header: Struct of 12 fields
  index, bcast_header = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 30, 2):int()

  -- Message Payload: Runtime Type with 25 branches
  index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Broadcast Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.broadcast_data, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packed Packet: One sequentially packed broadcast packet

nseindia_nseslbm_broadcast_nnfbcast_v2_7.packed_packet = {}

-- Calculate size of: Packed Packet
nseindia_nseslbm_broadcast_nnfbcast_v2_7.packed_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.compression_length.size

  index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_data.size(buffer, offset + index)

  return index
end

-- Display: Packed Packet
nseindia_nseslbm_broadcast_nnfbcast_v2_7.packed_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packed Packet
nseindia_nseslbm_broadcast_nnfbcast_v2_7.packed_packet.fields = function(buffer, offset, packet, parent, packed_packet_index)
  local index = offset

  -- Implicit Packed Packet Index
  if packed_packet_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.packed_packet_index, packed_packet_index)
    tree.set_generated(iteration)
  end

  -- Compression Length: SHORT
  index, compression_length = nseindia_nseslbm_broadcast_nnfbcast_v2_7.compression_length.dissect(buffer, index, packet, parent)

  local broadcast_data_conversion = compression_length > 0

  local broadcast_data_source_buffer = buffer
  local broadcast_data_source_index = index
  if broadcast_data_conversion then
    local compressed = buffer(index, buffer:len() - index):bytes()
    buffer = lzo1z_decompress(compressed, 16384):tvb("Decompressed")
    index = 0
  end

  -- Broadcast Data: Struct of 4 fields
  index, broadcast_data = nseindia_nseslbm_broadcast_nnfbcast_v2_7.broadcast_data.dissect(buffer, index, packet, parent)

  -- Resume the original buffer after the converted Broadcast Data
  if broadcast_data_conversion then
    buffer = broadcast_data_source_buffer
    index = broadcast_data_source_buffer:len()
  end

  return index
end

-- Dissect: Packed Packet
nseindia_nseslbm_broadcast_nnfbcast_v2_7.packed_packet.dissect = function(buffer, offset, packet, parent, packed_packet_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.packed_packet, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.packed_packet.fields(buffer, offset, packet, parent, packed_packet_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.packed_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.packed_packet.fields(buffer, offset, packet, parent, packed_packet_index)
  end
end

-----------------------------------------------------------------------
-- Bcast Pack Data: BcastPackData sequential packing envelope

nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_pack_data = {}

-- Calculate size of: Bcast Pack Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_pack_data.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_id.size

  index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets.size

  -- Calculate field size from count
  local packed_packet_count = buffer(offset + index - 2, 2):int()
  for i = 1, packed_packet_count do
    index = index + nseindia_nseslbm_broadcast_nnfbcast_v2_7.packed_packet.size(buffer, offset + index)
  end
  return index
end

-- Display: Bcast Pack Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_pack_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bcast Pack Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_pack_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Net Id: CHAR
  index, net_id = nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_id.dissect(buffer, index, packet, parent)

  -- Number Of Packets: SHORT
  index, number_of_packets = nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets.dissect(buffer, index, packet, parent)

  -- Repeating: Packed Packet
  for packed_packet_index = 1, number_of_packets do
    index, packed_packet = nseindia_nseslbm_broadcast_nnfbcast_v2_7.packed_packet.dissect(buffer, index, packet, parent, packed_packet_index)
  end

  return index
end

-- Dissect: Bcast Pack Data
nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_pack_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.fields.bcast_pack_data, buffer(offset, 0))
    local index = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_pack_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_pack_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_pack_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: NnfBcast Udp datagram

nseindia_nseslbm_broadcast_nnfbcast_v2_7.packet = {}

-- Verify required size of Udp packet
nseindia_nseslbm_broadcast_nnfbcast_v2_7.packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nseslbm_broadcast_nnfbcast_v2_7.net_id.size + nseindia_nseslbm_broadcast_nnfbcast_v2_7.number_of_packets.size
end

-- Dissect Packet
nseindia_nseslbm_broadcast_nnfbcast_v2_7.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Bcast Pack Data: Struct of 3 fields
  index, bcast_pack_data = nseindia_nseslbm_broadcast_nnfbcast_v2_7.bcast_pack_data.dissect(buffer, index, packet, parent)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.init()
end

-- Dissector for NseIndia NseSlbm Broadcast NnfBcast 2.7
function omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7, buffer(), omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.description, "("..buffer:len().." Bytes)")
  return nseindia_nseslbm_broadcast_nnfbcast_v2_7.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nseindia_nseslbm_broadcast_nnfbcast_v2_7.packet.fingerprint = function(buffer)
  if buffer:len() < 26 then
    return false
  end

  local transaction_code = buffer(24, 2):int()

  -- General Message Broadcast Message
  if transaction_code == 6501 then
    return true
  end

  -- Change In System Status Parameters Message
  if transaction_code == 7206 then
    return true
  end

  -- Change In Security Master Message
  if transaction_code == 7305 then
    return true
  end

  -- Change Participant Status Message
  if transaction_code == 7306 then
    return true
  end

  -- Change Of Security Status Message
  if transaction_code == 7320 then
    return true
  end

  -- Change Of Security Status Preopen Message
  if transaction_code == 7210 then
    return true
  end

  -- Turnover Limit Exceeded Message
  if transaction_code == 9010 then
    return true
  end

  -- Broker Reactivated Message
  if transaction_code == 9011 then
    return true
  end

  -- Auction Activity Message
  if transaction_code == 6582 then
    return true
  end

  -- Change Of Auction Status Message
  if transaction_code == 6581 then
    return true
  end

  -- Market Open Message
  if transaction_code == 6511 then
    return true
  end

  -- Market Close Message
  if transaction_code == 6521 then
    return true
  end

  -- Preopen Shutdown Message
  if transaction_code == 6531 then
    return true
  end

  -- Normal Market Preopen Ended Message
  if transaction_code == 6571 then
    return true
  end

  -- Ticker And Market Index Message
  if transaction_code == 7202 then
    return true
  end

  -- Market By Order Market By Price Update Message
  if transaction_code == 7200 then
    return true
  end

  -- Only Market By Price Update Message
  if transaction_code == 7208 then
    return true
  end

  -- Market Watch Update Message
  if transaction_code == 7201 then
    return true
  end

  -- Security Open Message
  if transaction_code == 6013 then
    return true
  end

  -- Broadcast Circuit Check Message
  if transaction_code == 6541 then
    return true
  end

  -- Multiple Index Broadcast Message
  if transaction_code == 7207 then
    return true
  end

  -- Broadcast Industry Index Message
  if transaction_code == 7203 then
    return true
  end

  -- Broadcast Buy Back Information Message
  if transaction_code == 7211 then
    return true
  end

  -- Market Statistics Report Message
  if transaction_code == 1833 then
    return true
  end

  -- Contingency Broadcast Message
  if transaction_code == 5294 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for NseIndia NseSlbm Broadcast NnfBcast 2.7 (Udp)
local function omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nseslbm_broadcast_nnfbcast_v2_7.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nseindia_nseslbm_broadcast_nnfbcast_v2_7.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7
  omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for NseIndia NseSlbm Broadcast NnfBcast 2.7
omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7:register_heuristic("udp", omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7_udp_heuristic)

-- Register NseIndia NseSlbm Broadcast NnfBcast 2.7 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nseindia_nseslbm_broadcast_nnfbcast_v2_7)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 2.7
--   Date: Sunday, November 10, 2024
--   Specification: Proto_SLBM_NNF_PROTOCOL_2.7.pdf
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
