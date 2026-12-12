-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- NseIndia NseEgr Broadcast NnfBcast 1.3 Protocol
local omi_nseindia_nseegr_broadcast_nnfbcast_v1_3 = Proto("Omi.NseIndia.NseEgr.Broadcast.NnfBcast.v1.3", "NseIndia NseEgr Broadcast NnfBcast 1.3")

-- Protocol table
local nseindia_nseegr_broadcast_nnfbcast_v1_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- NseIndia NseEgr Broadcast NnfBcast 1.3 Fields
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.action_code = ProtoField.new("Action Code", "nseindia.nseegr.broadcast.nnfbcast.v1.3.actioncode", ftypes.STRING, nil, nil, nil, "Contains the action code to indicate the action taken.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.action_code_short = ProtoField.new("Action Code Short", "nseindia.nseegr.broadcast.nnfbcast.v1.3.actioncodeshort", ftypes.INT16, nil, nil, nil, "Action code indicating the status the security moved to.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.agm = ProtoField.new("Agm", "nseindia.nseegr.broadcast.nnfbcast.v1.3.agm", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Annual General Meeting")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.alpha_char = ProtoField.new("Alpha Char", "nseindia.nseegr.broadcast.nnfbcast.v1.3.alphachar", ftypes.STRING, nil, nil, nil, "First two characters of Symbol when the message carries one")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.aon = ProtoField.new("Aon", "nseindia.nseegr.broadcast.nnfbcast.v1.3.aon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "All Or None order")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_number = ProtoField.new("Auction Number", "nseindia.nseegr.broadcast.nnfbcast.v1.3.auctionnumber", ftypes.INT16, nil, nil, nil, "Auction number.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_price = ProtoField.new("Auction Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.auctionprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the auction trade has taken place.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_qty = ProtoField.new("Auction Qty", "nseindia.nseegr.broadcast.nnfbcast.v1.3.auctionqty", ftypes.INT32, nil, nil, nil, "Quantity of securities that have been auctioned.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_quantity = ProtoField.new("Auction Quantity", "nseindia.nseegr.broadcast.nnfbcast.v1.3.auctionquantity", ftypes.INT32, nil, nil, nil, "Quantity at which the auction in the security takes place, otherwise zero.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_status = ProtoField.new("Auction Status", "nseindia.nseegr.broadcast.nnfbcast.v1.3.auctionstatus", ftypes.INT16, nil, nil, nil, "Status of the auction.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_status_char = ProtoField.new("Auction Status Char", "nseindia.nseegr.broadcast.nnfbcast.v1.3.auctionstatuschar", ftypes.STRING, nil, nil, nil, "Status of the auction.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.average_trade_price = ProtoField.new("Average Trade Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.averagetradeprice", ftypes.DOUBLE, nil, nil, nil, "Average price of all the trades in the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bb_buy_sell_flag = ProtoField.new("Bb Buy Sell Flag", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bbbuysellflag", ftypes.INT16, nil, nil, nil, "Buy sell flag of the price point. Tables 37.7 and 38.4 list it without a description or values.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bb_total_buy_flag = ProtoField.new("Bb Total Buy Flag", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bbtotalbuyflag", ftypes.INT16, nil, nil, nil, "Currently set to zero.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bb_total_sell_flag = ProtoField.new("Bb Total Sell Flag", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bbtotalsellflag", ftypes.INT16, nil, nil, nil, "Currently set to zero.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bc_seq_no = ProtoField.new("Bc Seq No", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bcseqno", ftypes.INT32, nil, nil, nil, "Broadcast sequence number, used to detect a gap in the stream")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bcast_header = ProtoField.new("Bcast Header", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bcastheader", ftypes.STRING, nil, nil, nil, "BCAST_HEADER")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bcast_market_type = ProtoField.new("Bcast Market Type", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bcastmarkettype", ftypes.STRING, nil, nil, nil, "Market the broadcast belongs to, 2 for Futures and Options")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bcast_pack_data = ProtoField.new("Bcast Pack Data", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bcastpackdata", ftypes.STRING, nil, nil, nil, "BcastPackData sequential packing envelope")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bcast_reserved = ProtoField.new("Bcast Reserved", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bcastreserved", ftypes.BYTES, nil, nil, nil, "Ignored, the header begins at the ninth byte")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.best_buy_price = ProtoField.new("Best Buy Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bestbuyprice", ftypes.DOUBLE, nil, nil, nil, "Best buy price, the highest price for a buy auction.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.best_sell_price = ProtoField.new("Best Sell Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bestsellprice", ftypes.DOUBLE, nil, nil, nil, "Best sell price, the lowest price for a sell auction.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.board_lot_quantity = ProtoField.new("Board Lot Quantity", "nseindia.nseegr.broadcast.nnfbcast.v1.3.boardlotquantity", ftypes.INT32, nil, nil, nil, "Regular lot size.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bonus = ProtoField.new("Bonus", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bonus", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.book_closure_end_date_utc = ProtoField.new("Book Closure End Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bookclosureenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date when the record books in the company for shareholder names ends.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.book_closure_end_date = ProtoField.new("Book Closure End Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bookclosureenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date when the record books in the company for shareholder names ends.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.book_closure_start_date_utc = ProtoField.new("Book Closure Start Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bookclosurestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date when the record books in the company for shareholder names starts.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.book_closure_start_date = ProtoField.new("Book Closure Start Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.bookclosurestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date when the record books in the company for shareholder names starts.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.book_type = ProtoField.new("Book Type", "nseindia.nseegr.broadcast.nnfbcast.v1.3.booktype", ftypes.INT16, nil, nil, nil, "Book type of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.branch_number = ProtoField.new("Branch Number", "nseindia.nseegr.broadcast.nnfbcast.v1.3.branchnumber", ftypes.INT16, nil, nil, nil, "Branch number of the trader or broker.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broadcast_data = ProtoField.new("Broadcast Data", "nseindia.nseegr.broadcast.nnfbcast.v1.3.broadcastdata", ftypes.STRING, nil, nil, nil, "Broadcast data, inflated first when it arrives compressed")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broadcast_destination = ProtoField.new("Broadcast Destination", "nseindia.nseegr.broadcast.nnfbcast.v1.3.broadcastdestination", ftypes.STRING, nil, nil, nil, "Destination the broadcast is intended for")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broadcast_message = ProtoField.new("Broadcast Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.broadcastmessage", ftypes.STRING, nil, nil, nil, "Contents of the broadcast message.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broadcast_message_length = ProtoField.new("Broadcast Message Length", "nseindia.nseegr.broadcast.nnfbcast.v1.3.broadcastmessagelength", ftypes.INT16, nil, nil, nil, "Length of the broadcast message.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broker_code = ProtoField.new("Broker Code", "nseindia.nseegr.broadcast.nnfbcast.v1.3.brokercode", ftypes.STRING, nil, nil, nil, "Broker code who is about to exceed or has already exceeded the turnover limit.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broker_number = ProtoField.new("Broker Number", "nseindia.nseegr.broadcast.nnfbcast.v1.3.brokernumber", ftypes.STRING, nil, nil, nil, "Trading Member Id of the broker.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.buy = ProtoField.new("Buy", "nseindia.nseegr.broadcast.nnfbcast.v1.3.buy", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Buy side")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.buy_price = ProtoField.new("Buy Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.buyprice", ftypes.DOUBLE, nil, nil, nil, "Price of the best buy order.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.buy_volume = ProtoField.new("Buy Volume", "nseindia.nseegr.broadcast.nnfbcast.v1.3.buyvolume", ftypes.INT64, nil, nil, nil, "Quantity of the best buy order.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.closing_price = ProtoField.new("Closing Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.closingprice", ftypes.DOUBLE, nil, nil, nil, "Closing price of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.compression_length = ProtoField.new("Compression Length", "nseindia.nseegr.broadcast.nnfbcast.v1.3.compressionlength", ftypes.INT16, nil, nil, nil, "Length after compression, zero when the data is uncompressed")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.counter_broker_code = ProtoField.new("Counter Broker Code", "nseindia.nseegr.broadcast.nnfbcast.v1.3.counterbrokercode", ftypes.STRING, nil, nil, nil, "Not in use.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.credit_rating = ProtoField.new("Credit Rating", "nseindia.nseegr.broadcast.nnfbcast.v1.3.creditrating", ftypes.STRING, nil, nil, nil, "Daily price range of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.delete_flag = ProtoField.new("Delete Flag", "nseindia.nseegr.broadcast.nnfbcast.v1.3.deleteflag", ftypes.STRING, nil, nil, nil, "Whether the security is deleted.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.dividend = ProtoField.new("Dividend", "nseindia.nseegr.broadcast.nnfbcast.v1.3.dividend", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.egm = ProtoField.new("Egm", "nseindia.nseegr.broadcast.nnfbcast.v1.3.egm", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Extraordinary General Meeting")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.eligibility = ProtoField.new("Eligibility", "nseindia.nseegr.broadcast.nnfbcast.v1.3.eligibility", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Security is allowed to trade in this market")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.eligiblity_indicators = ProtoField.new("Eligiblity Indicators", "nseindia.nseegr.broadcast.nnfbcast.v1.3.eligiblityindicators", ftypes.STRING, nil, nil, nil, "Order attributes allowed on this security")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.error_code = ProtoField.new("Error Code", "nseindia.nseegr.broadcast.nnfbcast.v1.3.errorcode", ftypes.INT16, nil, nil, nil, "Zero on broadcast messages")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.expiry_date_utc = ProtoField.new("Expiry Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.expirydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Last date of trading before any corporate action.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.expiry_date = ProtoField.new("Expiry Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.expirydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Last date of trading before any corporate action.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.expulsion_date_utc = ProtoField.new("Expulsion Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.expulsiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of expulsion.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.expulsion_date = ProtoField.new("Expulsion Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.expulsiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of expulsion.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.face_value = ProtoField.new("Face Value", "nseindia.nseegr.broadcast.nnfbcast.v1.3.facevalue", ftypes.INT32, nil, nil, nil, "Face value of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.filler = ProtoField.new("Filler", "nseindia.nseegr.broadcast.nnfbcast.v1.3.filler", ftypes.BYTES, nil, nil, nil, "Filler.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.filler_2 = ProtoField.new("Filler 2", "nseindia.nseegr.broadcast.nnfbcast.v1.3.filler2", ftypes.BYTES, nil, nil, nil, "Padding, documented as Byte but eight bytes wide")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.final = ProtoField.new("Final", "nseindia.nseegr.broadcast.nnfbcast.v1.3.final", ftypes.STRING, nil, nil, nil, "Whether it is the final auction trade.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.freeze_percent = ProtoField.new("Freeze Percent", "nseindia.nseegr.broadcast.nnfbcast.v1.3.freezepercent", ftypes.INT16, nil, nil, nil, "This field will no longer be used to calculate Freeze Percent instead it will have only the default value of 10000.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.high_price = ProtoField.new("High Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.highprice", ftypes.DOUBLE, nil, nil, nil, "Highest trade price.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.indicative_close_price = ProtoField.new("Indicative Close Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.indicativecloseprice", ftypes.DOUBLE, nil, nil, nil, "Indicative close price.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.initiator_price = ProtoField.new("Initiator Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.initiatorprice", ftypes.DOUBLE, nil, nil, nil, "Price of the security of the initiator auction order, otherwise zero.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.initiator_quantity = ProtoField.new("Initiator Quantity", "nseindia.nseegr.broadcast.nnfbcast.v1.3.initiatorquantity", ftypes.INT32, nil, nil, nil, "Quantity of the security of the initiator auction order, otherwise zero.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.initiator_type = ProtoField.new("Initiator Type", "nseindia.nseegr.broadcast.nnfbcast.v1.3.initiatortype", ftypes.INT16, nil, nil, nil, "Whether the auction is initiated by trader or control.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.instrument_type = ProtoField.new("Instrument Type", "nseindia.nseegr.broadcast.nnfbcast.v1.3.instrumenttype", ftypes.INT16, nil, nil, nil, "Instrument type of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interactive_mbo_data = ProtoField.new("Interactive Mbo Data", "nseindia.nseegr.broadcast.nnfbcast.v1.3.interactivembodata", ftypes.STRING)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interactive_only_mbp_data = ProtoField.new("Interactive Only Mbp Data", "nseindia.nseegr.broadcast.nnfbcast.v1.3.interactiveonlymbpdata", ftypes.STRING)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interest = ProtoField.new("Interest", "nseindia.nseegr.broadcast.nnfbcast.v1.3.interest", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interest_payment_date_utc = ProtoField.new("Interest Payment Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.interestpaymentdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Interest payment date of the issue.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interest_payment_date = ProtoField.new("Interest Payment Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.interestpaymentdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Interest payment date of the issue.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.isin_number = ProtoField.new("Isin Number", "nseindia.nseegr.broadcast.nnfbcast.v1.3.isinnumber", ftypes.STRING, nil, nil, nil, "ISIN number of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.issue_maturity_date_utc = ProtoField.new("Issue Maturity Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.issuematuritydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Maturity date.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.issue_maturity_date = ProtoField.new("Issue Maturity Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.issuematuritydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Maturity date.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.issue_start_date_utc = ProtoField.new("Issue Start Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.issuestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of issue of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.issue_start_date = ProtoField.new("Issue Start Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.issuestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of issue of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.issued_capital = ProtoField.new("Issued Capital", "nseindia.nseegr.broadcast.nnfbcast.v1.3.issuedcapital", ftypes.DOUBLE, nil, nil, nil, "This field will be no longer applicable and will contain a predefined default value as 999999999999.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_less = ProtoField.new("Last Trade Less", "nseindia.nseegr.broadcast.nnfbcast.v1.3.lasttradeless", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Latest trade is less than the immediately previous last traded price")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_more = ProtoField.new("Last Trade More", "nseindia.nseegr.broadcast.nnfbcast.v1.3.lasttrademore", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Latest trade is greater than the immediately previous last traded price")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_price = ProtoField.new("Last Trade Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.lasttradeprice", ftypes.DOUBLE, nil, nil, nil, "Latest trade price of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_quantity = ProtoField.new("Last Trade Quantity", "nseindia.nseegr.broadcast.nnfbcast.v1.3.lasttradequantity", ftypes.INT32, nil, nil, nil, "Quantity at which the last trade took place in the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_time_utc = ProtoField.new("Last Trade Time", "nseindia.nseegr.broadcast.nnfbcast.v1.3.lasttradetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time when the last trade took place in the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_time = ProtoField.new("Last Trade Time", "nseindia.nseegr.broadcast.nnfbcast.v1.3.lasttradetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time when the last trade took place in the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_traded_price = ProtoField.new("Last Traded Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.lasttradedprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the latest trade in the security has taken place.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.listing_date_utc = ProtoField.new("Listing Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.listingdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of listing.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.listing_date = ProtoField.new("Listing Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.listingdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of listing.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.local_update_date_time_utc = ProtoField.new("Local Update Date Time", "nseindia.nseegr.broadcast.nnfbcast.v1.3.localupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Local database update date and time.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.local_update_date_time = ProtoField.new("Local Update Date Time", "nseindia.nseegr.broadcast.nnfbcast.v1.3.localupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Local database update date and time.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.log_time_utc = ProtoField.new("Log Time", "nseindia.nseegr.broadcast.nnfbcast.v1.3.logtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated by the trading system")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.log_time = ProtoField.new("Log Time", "nseindia.nseegr.broadcast.nnfbcast.v1.3.logtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated by the trading system")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.low_price = ProtoField.new("Low Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.lowprice", ftypes.DOUBLE, nil, nil, nil, "Lowest trade price.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_type = ProtoField.new("Market Type", "nseindia.nseegr.broadcast.nnfbcast.v1.3.markettype", ftypes.INT16, nil, nil, nil, "Type of market.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_wise_information = ProtoField.new("Market Wise Information", "nseindia.nseegr.broadcast.nnfbcast.v1.3.marketwiseinformation", ftypes.STRING)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.marketwatchbroadcast = ProtoField.new("Marketwatchbroadcast", "nseindia.nseegr.broadcast.nnfbcast.v1.3.marketwatchbroadcast", ftypes.STRING)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbo_information = ProtoField.new("Mbo Information", "nseindia.nseegr.broadcast.nnfbcast.v1.3.mboinformation", ftypes.STRING)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbo_mbp_indicator = ProtoField.new("Mbo Mbp Indicator", "nseindia.nseegr.broadcast.nnfbcast.v1.3.mbombpindicator", ftypes.STRING, nil, nil, nil, "Flags indicating buy, sell and whether the latest trade is less or greater than the previous one")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbp_indicator = ProtoField.new("Mbp Indicator", "nseindia.nseegr.broadcast.nnfbcast.v1.3.mbpindicator", ftypes.STRING, nil, nil, nil, "Flags indicating buy, sell and whether the latest trade is less or greater than the previous one")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbp_information = ProtoField.new("Mbp Information", "nseindia.nseegr.broadcast.nnfbcast.v1.3.mbpinformation", ftypes.STRING)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.message_length = ProtoField.new("Message Length", "nseindia.nseegr.broadcast.nnfbcast.v1.3.messagelength", ftypes.INT16, nil, nil, nil, "Length of the entire message including the broadcast header")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mf = ProtoField.new("Mf", "nseindia.nseegr.broadcast.nnfbcast.v1.3.mf", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Minimum Fill order")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.min_fill_qty = ProtoField.new("Min Fill Qty", "nseindia.nseegr.broadcast.nnfbcast.v1.3.minfillqty", ftypes.INT32, nil, nil, nil, "Minimum fill quantity.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.name = ProtoField.new("Name", "nseindia.nseegr.broadcast.nnfbcast.v1.3.name", ftypes.STRING, nil, nil, nil, "Security name.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.net_change_indicator = ProtoField.new("Net Change Indicator", "nseindia.nseegr.broadcast.nnfbcast.v1.3.netchangeindicator", ftypes.STRING, nil, nil, nil, "Direction of the change of the order price from the last traded price.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.net_id = ProtoField.new("Net Id", "nseindia.nseegr.broadcast.nnfbcast.v1.3.netid", ftypes.STRING, nil, nil, nil, "Identifies the segment, 2 for Equity Derivative")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.net_price_change_from_closing_price = ProtoField.new("Net Price Change From Closing Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.netpricechangefromclosingprice", ftypes.DOUBLE, nil, nil, nil, "Net change between the order price and the last traded price.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.no_delivery_end_date_utc = ProtoField.new("No Delivery End Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.nodeliveryenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date from when physical delivery of share certificates starts after book closure.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.no_delivery_end_date = ProtoField.new("No Delivery End Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.nodeliveryenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date from when physical delivery of share certificates starts after book closure.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.no_delivery_start_date_utc = ProtoField.new("No Delivery Start Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.nodeliverystartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date from when physical delivery of share certificates is stopped for book closure.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.no_delivery_start_date = ProtoField.new("No Delivery Start Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.nodeliverystartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date from when physical delivery of share certificates is stopped for book closure.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.no_of_records = ProtoField.new("No Of Records", "nseindia.nseegr.broadcast.nnfbcast.v1.3.noofrecords", ftypes.INT16, nil, nil, nil, "Number of securities sent.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.number_of_orders = ProtoField.new("Number Of Orders", "nseindia.nseegr.broadcast.nnfbcast.v1.3.numberoforders", ftypes.INT16, nil, nil, nil, "Number of orders at the price point.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.number_of_packets = ProtoField.new("Number Of Packets", "nseindia.nseegr.broadcast.nnfbcast.v1.3.numberofpackets", ftypes.INT16, nil, nil, nil, "Number of packets sequentially packed in this datagram")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.number_of_records = ProtoField.new("Number Of Records", "nseindia.nseegr.broadcast.nnfbcast.v1.3.numberofrecords", ftypes.INT16, nil, nil, nil, "Number of records of the structure TOKEN AND ELIGIBILITY.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.open_price = ProtoField.new("Open Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.openprice", ftypes.DOUBLE, nil, nil, nil, "Open price of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.opening_price = ProtoField.new("Opening Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.openingprice", ftypes.DOUBLE, nil, nil, nil, "Open price of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_id = ProtoField.new("Participant Id", "nseindia.nseegr.broadcast.nnfbcast.v1.3.participantid", ftypes.STRING, nil, nil, nil, "Participant Id.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_name = ProtoField.new("Participant Name", "nseindia.nseegr.broadcast.nnfbcast.v1.3.participantname", ftypes.STRING, nil, nil, nil, "Name of the participant that is changed.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_status = ProtoField.new("Participant Status", "nseindia.nseegr.broadcast.nnfbcast.v1.3.participantstatus", ftypes.STRING, nil, nil, nil, "Status of the participant which is changed.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_update_date_time_utc = ProtoField.new("Participant Update Date Time", "nseindia.nseegr.broadcast.nnfbcast.v1.3.participantupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time when the participant information was changed.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_update_date_time = ProtoField.new("Participant Update Date Time", "nseindia.nseegr.broadcast.nnfbcast.v1.3.participantupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time when the participant information was changed.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participate_in_market_index = ProtoField.new("Participate In Market Index", "nseindia.nseegr.broadcast.nnfbcast.v1.3.participateinmarketindex", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Security participates in the market index")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.permitted_to_trade = ProtoField.new("Permitted To Trade", "nseindia.nseegr.broadcast.nnfbcast.v1.3.permittedtotrade", ftypes.INT16, nil, nil, nil, "Whether the security is permitted to trade.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.price = ProtoField.new("Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.price", ftypes.DOUBLE, nil, nil, nil, "Price of the order.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.purpose = ProtoField.new("Purpose", "nseindia.nseegr.broadcast.nnfbcast.v1.3.purpose", ftypes.STRING, nil, nil, nil, "Corporate action the security update carries")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.qty = ProtoField.new("Qty", "nseindia.nseegr.broadcast.nnfbcast.v1.3.qty", ftypes.INT32, nil, nil, nil, "Quantity at the order.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.quantity = ProtoField.new("Quantity", "nseindia.nseegr.broadcast.nnfbcast.v1.3.quantity", ftypes.INT64, nil, nil, nil, "Quantity at the price point.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.re_admission_date_utc = ProtoField.new("Re Admission Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.readmissiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of readmission.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.re_admission_date = ProtoField.new("Re Admission Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.readmissiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of readmission.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.record_date_utc = ProtoField.new("Record Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.recorddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of record changed.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.record_date = ProtoField.new("Record Date", "nseindia.nseegr.broadcast.nnfbcast.v1.3.recorddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of record changed.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.remark = ProtoField.new("Remark", "nseindia.nseegr.broadcast.nnfbcast.v1.3.remark", ftypes.STRING, nil, nil, nil, "Remarks.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_0 = ProtoField.new("Reserved 0", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved0", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_1 = ProtoField.new("Reserved 1", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_110 = ProtoField.new("Reserved 110", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved110", ftypes.UINT16, nil, base.DEC, 0x03FF, "Reserved")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_112 = ProtoField.new("Reserved 112", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved112", ftypes.UINT16, nil, base.DEC, 0x0FFF, "Reserved")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_114 = ProtoField.new("Reserved 114", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved114", ftypes.UINT16, nil, base.DEC, 0x3FFF, "Reserved")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_115 = ProtoField.new("Reserved 115", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved115", ftypes.UINT16, nil, base.DEC, 0x7FFF, "Reserved")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_17 = ProtoField.new("Reserved 17", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved17", ftypes.UINT8, nil, base.DEC, 0x7F, "Reserved")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_18 = ProtoField.new("Reserved 18", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved18", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_19 = ProtoField.new("Reserved 19", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved19", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_2 = ProtoField.new("Reserved 2", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_4 = ProtoField.new("Reserved 4", "nseindia.nseegr.broadcast.nnfbcast.v1.3.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.rights = ProtoField.new("Rights", "nseindia.nseegr.broadcast.nnfbcast.v1.3.rights", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.sec_info = ProtoField.new("Sec Info", "nseindia.nseegr.broadcast.nnfbcast.v1.3.secinfo", ftypes.STRING, nil, nil, nil, "SEC_INFO")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "nseindia.nseegr.broadcast.nnfbcast.v1.3.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.second_reserved_4 = ProtoField.new("Second Reserved 4", "nseindia.nseegr.broadcast.nnfbcast.v1.3.secondreserved4", ftypes.BYTES, nil, nil, nil, "Reserved.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_eligibility_flags = ProtoField.new("Security Eligibility Flags", "nseindia.nseegr.broadcast.nnfbcast.v1.3.securityeligibilityflags", ftypes.STRING, nil, nil, nil, "Whether the security is eligible in this market")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_eligibility_per_market = ProtoField.new("Security Eligibility Per Market", "nseindia.nseegr.broadcast.nnfbcast.v1.3.securityeligibilitypermarket", ftypes.STRING)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_status_per_market = ProtoField.new("Security Status Per Market", "nseindia.nseegr.broadcast.nnfbcast.v1.3.securitystatuspermarket", ftypes.STRING)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.sell = ProtoField.new("Sell", "nseindia.nseegr.broadcast.nnfbcast.v1.3.sell", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Sell side")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.sell_price = ProtoField.new("Sell Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.sellprice", ftypes.DOUBLE, nil, nil, nil, "Price of the best sell order.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.sell_volume = ProtoField.new("Sell Volume", "nseindia.nseegr.broadcast.nnfbcast.v1.3.sellvolume", ftypes.INT64, nil, nil, nil, "Quantity of the best sell order.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.series = ProtoField.new("Series", "nseindia.nseegr.broadcast.nnfbcast.v1.3.series", ftypes.STRING, nil, nil, nil, "Series of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.settlement_period = ProtoField.new("Settlement Period", "nseindia.nseegr.broadcast.nnfbcast.v1.3.settlementperiod", ftypes.INT16, nil, nil, nil, "Period by which settlement between the parties should take place.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.settlement_type = ProtoField.new("Settlement Type", "nseindia.nseegr.broadcast.nnfbcast.v1.3.settlementtype", ftypes.INT16, nil, nil, nil, "Settlement type.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.st_auction_inq_info = ProtoField.new("St Auction Inq Info", "nseindia.nseegr.broadcast.nnfbcast.v1.3.stauctioninqinfo", ftypes.STRING, nil, nil, nil, "ST_AUCTION_INQ_INFO")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.st_mbo_mbp_terms = ProtoField.new("St Mbo Mbp Terms", "nseindia.nseegr.broadcast.nnfbcast.v1.3.stmbombpterms", ftypes.STRING, nil, nil, nil, "Order terms carried with a market by order record")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.status = ProtoField.new("Status", "nseindia.nseegr.broadcast.nnfbcast.v1.3.status", ftypes.INT16, nil, nil, nil, "Status of the security in this market.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.surv_ind = ProtoField.new("Surv Ind", "nseindia.nseegr.broadcast.nnfbcast.v1.3.survind", ftypes.INT16, nil, nil, nil, "Indicator for a security in Surveillance Measure.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.symbol = ProtoField.new("Symbol", "nseindia.nseegr.broadcast.nnfbcast.v1.3.symbol", ftypes.STRING, nil, nil, nil, "Symbol of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.tick_size = ProtoField.new("Tick Size", "nseindia.nseegr.broadcast.nnfbcast.v1.3.ticksize", ftypes.DOUBLE, nil, nil, nil, "Tick size or minimum spread size.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.time_stamp_2 = ProtoField.new("Time Stamp 2", "nseindia.nseegr.broadcast.nnfbcast.v1.3.timestamp2", ftypes.STRING, nil, nil, nil, "Time the message reached the gateway")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.token = ProtoField.new("Token", "nseindia.nseegr.broadcast.nnfbcast.v1.3.token", ftypes.INT32, nil, nil, nil, "Token number of the security being updated.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.token_and_eligibility = ProtoField.new("Token And Eligibility", "nseindia.nseegr.broadcast.nnfbcast.v1.3.tokenandeligibility", ftypes.STRING)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.token_short = ProtoField.new("Token Short", "nseindia.nseegr.broadcast.nnfbcast.v1.3.tokenshort", ftypes.INT16, nil, nil, nil, "Unique number given to a particular symbol series combination.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.total_buy_qty = ProtoField.new("Total Buy Qty", "nseindia.nseegr.broadcast.nnfbcast.v1.3.totalbuyqty", ftypes.INT32, nil, nil, nil, "Total buy quantity for the auction.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.total_buy_quantity = ProtoField.new("Total Buy Quantity", "nseindia.nseegr.broadcast.nnfbcast.v1.3.totalbuyquantity", ftypes.INT64, nil, nil, nil, "Total quantity of buy orders in the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.total_sell_qty = ProtoField.new("Total Sell Qty", "nseindia.nseegr.broadcast.nnfbcast.v1.3.totalsellqty", ftypes.INT32, nil, nil, nil, "Total sell quantity for the auction.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.total_sell_quantity = ProtoField.new("Total Sell Quantity", "nseindia.nseegr.broadcast.nnfbcast.v1.3.totalsellquantity", ftypes.INT64, nil, nil, nil, "Total quantity of sell orders in the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trade_number = ProtoField.new("Trade Number", "nseindia.nseegr.broadcast.nnfbcast.v1.3.tradenumber", ftypes.INT32, nil, nil, nil, "Trade number in which the broker has last traded.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trade_price = ProtoField.new("Trade Price", "nseindia.nseegr.broadcast.nnfbcast.v1.3.tradeprice", ftypes.DOUBLE, nil, nil, nil, "Price of the trade.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trade_volume = ProtoField.new("Trade Volume", "nseindia.nseegr.broadcast.nnfbcast.v1.3.tradevolume", ftypes.INT32, nil, nil, nil, "Trade quantity of the trade.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trader_id = ProtoField.new("Trader Id", "nseindia.nseegr.broadcast.nnfbcast.v1.3.traderid", ftypes.INT32, nil, nil, nil, "Trader Id.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trader_ws = ProtoField.new("Trader Ws", "nseindia.nseegr.broadcast.nnfbcast.v1.3.traderws", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Destined for the trader workstation")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trading_status = ProtoField.new("Trading Status", "nseindia.nseegr.broadcast.nnfbcast.v1.3.tradingstatus", ftypes.INT16, nil, nil, nil, "Trading status of the security.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.transaction_code = ProtoField.new("Transaction Code", "nseindia.nseegr.broadcast.nnfbcast.v1.3.transactioncode", ftypes.INT16, nil, nil, nil, "Type of broadcast message")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.volume_traded_today = ProtoField.new("Volume Traded Today", "nseindia.nseegr.broadcast.nnfbcast.v1.3.volumetradedtoday", ftypes.INT64, nil, nil, nil, "Total quantity of the security traded on the current day.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.warning_type = ProtoField.new("Warning Type", "nseindia.nseegr.broadcast.nnfbcast.v1.3.warningtype", ftypes.INT16, nil, nil, nil, "One if the turnover limit is about to be exceeded, two if it is exceeded and the broker is deactivated.")

-- NseIndia NseEgr Broadcast NnfBcast 1.3 Framing
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.packed_packet = ProtoField.new("Packed Packet", "nseindia.nseegr.broadcast.nnfbcast.v1.3.packedpacket", ftypes.STRING, nil, nil, nil, "One sequentially packed broadcast packet")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.packet = ProtoField.new("Packet", "nseindia.nseegr.broadcast.nnfbcast.v1.3.packet", ftypes.STRING, nil, nil, nil, "NnfBcast Udp datagram")

-- NseIndia NseEgr Broadcast 1.3 Application Messages
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_inquiry_message = ProtoField.new("Auction Inquiry Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.auctioninquirymessage", ftypes.STRING, nil, nil, nil, "Sent whenever there is any auction related activity, including a change in the auction market by order")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_status_change_message = ProtoField.new("Auction Status Change Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.auctionstatuschangemessage", ftypes.STRING, nil, nil, nil, "Sent when the status of an auction changes")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broadcast_journal_vct_message = ProtoField.new("Broadcast Journal Vct Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.broadcastjournalvctmessage", ftypes.STRING, nil, nil, nil, "Carries a general message broadcast to the trading terminals")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broker_reactivated_message = ProtoField.new("Broker Reactivated Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.brokerreactivatedmessage", ftypes.STRING, nil, nil, nil, "Sent when a broker is reactivated after being deactivated")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.closing_end_message = ProtoField.new("Closing End Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.closingendmessage", ftypes.STRING, nil, nil, nil, "Sent when the closing session is closed.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.closing_start_message = ProtoField.new("Closing Start Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.closingstartmessage", ftypes.STRING, nil, nil, nil, "Sent when the closing session is opened.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_by_order_and_market_by_price_message = ProtoField.new("Market By Order And Market By Price Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.marketbyorderandmarketbypricemessage", ftypes.STRING, nil, nil, nil, "Carries the best buy orders and the best sell orders of a security")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_close_message = ProtoField.new("Market Close Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.marketclosemessage", ftypes.STRING, nil, nil, nil, "Sent when the market is closed.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_open_message = ProtoField.new("Market Open Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.marketopenmessage", ftypes.STRING, nil, nil, nil, "Sent when the market is opened.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_watch_round_robin_message = ProtoField.new("Market Watch Round Robin Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.marketwatchroundrobinmessage", ftypes.STRING, nil, nil, nil, "Carries the best buy and sell order, their quantities and the last trade price")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.normal_market_preopen_ended_message = ProtoField.new("Normal Market Preopen Ended Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.normalmarketpreopenendedmessage", ftypes.STRING, nil, nil, nil, "Sent when the preopen period ends.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.only_market_by_price_message = ProtoField.new("Only Market By Price Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.onlymarketbypricemessage", ftypes.STRING, nil, nil, nil, "Carries the best buy and sell prices of a security without the order level detail")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_master_change_message = ProtoField.new("Participant Master Change Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.participantmasterchangemessage", ftypes.STRING, nil, nil, nil, "Sent whenever there is any participant change")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.preopen_shutdown_message = ProtoField.new("Preopen Shutdown Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.preopenshutdownmessage", ftypes.STRING, nil, nil, nil, "Sent when the market is preopened.")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_master_change_message = ProtoField.new("Security Master Change Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.securitymasterchangemessage", ftypes.STRING, nil, nil, nil, "Sent whenever a parameter of any security is changed")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_open_price_message = ProtoField.new("Security Open Price Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.securityopenpricemessage", ftypes.STRING, nil, nil, nil, "Carries the open price of a security when the market opens. The document states this transaction code is not sent by the exchange")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_status_change_message = ProtoField.new("Security Status Change Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.securitystatuschangemessage", ftypes.STRING, nil, nil, nil, "Sent whenever the status of any security changes")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_status_change_preopen_message = ProtoField.new("Security Status Change Preopen Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.securitystatuschangepreopenmessage", ftypes.STRING, nil, nil, nil, "Sent whenever the status of any security changes during the preopen session")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.symbol_status_change_action_message = ProtoField.new("Symbol Status Change Action Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.symbolstatuschangeactionmessage", ftypes.STRING, nil, nil, nil, "Carries a security level trading or market status change")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.turnover_exceeded_message = ProtoField.new("Turnover Exceeded Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.turnoverexceededmessage", ftypes.STRING, nil, nil, nil, "Sent when a broker turnover is about to exceed or has already exceeded the limit, deactivating the broker")

-- NseIndia NseEgr Broadcast 1.3 Session Messages
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.circuit_check_message = ProtoField.new("Circuit Check Message", "nseindia.nseegr.broadcast.nnfbcast.v1.3.circuitcheckmessage", ftypes.BYTES, nil, nil, nil, "Pulse stating the broadcast circuit is alive when it has carried no data")

-- NseIndia NseEgr Broadcast NnfBcast 1.3 Generated Fields
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interactive_only_mbp_data_index = ProtoField.new("Interactive Only Mbp Data Index", "nseindia.nseegr.broadcast.nnfbcast.v1.3.interactiveonlymbpdataindex", ftypes.UINT16)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_wise_information_index = ProtoField.new("Market Wise Information Index", "nseindia.nseegr.broadcast.nnfbcast.v1.3.marketwiseinformationindex", ftypes.UINT16)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.marketwatchbroadcast_index = ProtoField.new("Marketwatchbroadcast Index", "nseindia.nseegr.broadcast.nnfbcast.v1.3.marketwatchbroadcastindex", ftypes.UINT16)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbo_information_index = ProtoField.new("Mbo Information Index", "nseindia.nseegr.broadcast.nnfbcast.v1.3.mboinformationindex", ftypes.UINT16)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbp_information_index = ProtoField.new("Mbp Information Index", "nseindia.nseegr.broadcast.nnfbcast.v1.3.mbpinformationindex", ftypes.UINT16)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.packed_packet_index = ProtoField.new("Packed Packet Index", "nseindia.nseegr.broadcast.nnfbcast.v1.3.packedpacketindex", ftypes.UINT16)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_eligibility_per_market_index = ProtoField.new("Security Eligibility Per Market Index", "nseindia.nseegr.broadcast.nnfbcast.v1.3.securityeligibilitypermarketindex", ftypes.UINT16)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_status_per_market_index = ProtoField.new("Security Status Per Market Index", "nseindia.nseegr.broadcast.nnfbcast.v1.3.securitystatuspermarketindex", ftypes.UINT16)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.token_and_eligibility_index = ProtoField.new("Token And Eligibility Index", "nseindia.nseegr.broadcast.nnfbcast.v1.3.tokenandeligibilityindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- NseIndia NseEgr Broadcast NnfBcast 1.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- NseIndia NseEgr Broadcast NnfBcast 1.3 Element Dissection Options
show.application_messages = true
show.structs = true
show.padding = false
show.indexes = true

-- Register NseIndia NseEgr Broadcast NnfBcast 1.3 Show Options
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_application_messages then
    show.application_messages = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_application_messages
  end
  if show.padding ~= omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_padding then
    show.padding = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_padding
  end
  if show.structs ~= omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_structs then
    show.structs = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_structs
  end
  if show.indexes ~= omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_indexes then
    show.indexes = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.show_indexes
  end
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format ~= omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.timestamp_format then
    nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset = 0

  if hours then
    nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset = -nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset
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
-- NseIndia NseEgr Broadcast NnfBcast 1.3 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Action Code: Contains the action code to indicate the action taken.

nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code = {}

-- Size: Action Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code.size = 3

-- Display: Action Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code.display = function(value)
  return "Action Code: "..value
end

-- Dissect: Action Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.action_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Action Code Short: Action code indicating the status the security moved to.

nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short = {}

-- Size: Action Code Short
nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.size = 2

-- Parse: Action Code Short
nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.parse = TvbRange.int

-- Display: Action Code Short
nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.labels = {
  [6531] = "Action Code Short: Security Preopened (6531)",
  [6571] = "Action Code Short: Security Preopen Period Ended (6571)",
  [6511] = "Action Code Short: Security Opened (6511)",
  [6521] = "Action Code Short: Security Closed (6521)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.labels[value] or "Action Code Short: Unknown("..value..")"
end

-- Dissect: Action Code Short
nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.action_code_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Alpha Char: First two characters of Symbol when the message carries one

nseindia_nseegr_broadcast_nnfbcast_v1_3.alpha_char = {}

-- Size: Alpha Char
nseindia_nseegr_broadcast_nnfbcast_v1_3.alpha_char.size = 2

-- Display: Alpha Char
nseindia_nseegr_broadcast_nnfbcast_v1_3.alpha_char.display = function(value)
  return "Alpha Char: "..value
end

-- Dissect: Alpha Char
nseindia_nseegr_broadcast_nnfbcast_v1_3.alpha_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.alpha_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.alpha_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.alpha_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Number: Auction number.

nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number = {}

-- Size: Auction Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.size = 2

-- Parse: Auction Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.parse = TvbRange.int

-- Display: Auction Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.display = function(value)
  return "Auction Number: "..value
end

-- Dissect: Auction Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Price: Price at which the auction trade has taken place.

nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price = {}

-- Size: Auction Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.size = 4

-- Parse: Auction Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.parse = TvbRange.int

-- Display: Auction Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.display = function(value)
  return "Auction Price: "..value
end

-- Translate: Auction Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.translate = function(raw)
  return raw/100
end

-- Dissect: Auction Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Qty: Quantity of securities that have been auctioned.

nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_qty = {}

-- Size: Auction Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_qty.size = 4

-- Parse: Auction Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_qty.parse = TvbRange.int

-- Display: Auction Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_qty.display = function(value)
  return "Auction Qty: "..value
end

-- Dissect: Auction Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_qty.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Quantity: Quantity at which the auction in the security takes place, otherwise zero.

nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity = {}

-- Size: Auction Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.size = 4

-- Parse: Auction Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.parse = TvbRange.int

-- Display: Auction Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.display = function(value)
  return "Auction Quantity: "..value
end

-- Dissect: Auction Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Status: Status of the auction.

nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status = {}

-- Size: Auction Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.size = 2

-- Parse: Auction Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.parse = TvbRange.int

-- Display: Auction Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.display = function(value)
  return "Auction Status: "..value
end

-- Dissect: Auction Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auction Status Char: Status of the auction.

nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_char = {}

-- Size: Auction Status Char
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_char.size = 1

-- Parse: Auction Status Char
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_char.parse = TvbRange.string

-- Display: Auction Status Char
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_char.display = function(value)
  return "Auction Status Char: "..value
end

-- Dissect: Auction Status Char
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_char.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_char.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_char.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_status_char, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Average Trade Price: Average price of all the trades in the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price = {}

-- Size: Average Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.size = 4

-- Parse: Average Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.parse = TvbRange.int

-- Display: Average Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.display = function(value)
  return "Average Trade Price: "..value
end

-- Translate: Average Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Average Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.average_trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bb Buy Sell Flag: Buy sell flag of the price point. Tables 37.7 and 38.4 list it without a
-- description or values.

nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_buy_sell_flag = {}

-- Size: Bb Buy Sell Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_buy_sell_flag.size = 2

-- Parse: Bb Buy Sell Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_buy_sell_flag.parse = TvbRange.int

-- Display: Bb Buy Sell Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_buy_sell_flag.display = function(value)
  return "Bb Buy Sell Flag: "..value
end

-- Dissect: Bb Buy Sell Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_buy_sell_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_buy_sell_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_buy_sell_flag.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_buy_sell_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bb_buy_sell_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bb Total Buy Flag: Currently set to zero.

nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag = {}

-- Size: Bb Total Buy Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.size = 2

-- Parse: Bb Total Buy Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.parse = TvbRange.int

-- Display: Bb Total Buy Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.display = function(value)
  return "Bb Total Buy Flag: "..value
end

-- Dissect: Bb Total Buy Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bb_total_buy_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bb Total Sell Flag: Currently set to zero.

nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag = {}

-- Size: Bb Total Sell Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.size = 2

-- Parse: Bb Total Sell Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.parse = TvbRange.int

-- Display: Bb Total Sell Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.display = function(value)
  return "Bb Total Sell Flag: "..value
end

-- Dissect: Bb Total Sell Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bb_total_sell_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bc Seq No: Broadcast sequence number, used to detect a gap in the stream

nseindia_nseegr_broadcast_nnfbcast_v1_3.bc_seq_no = {}

-- Size: Bc Seq No
nseindia_nseegr_broadcast_nnfbcast_v1_3.bc_seq_no.size = 4

-- Parse: Bc Seq No
nseindia_nseegr_broadcast_nnfbcast_v1_3.bc_seq_no.parse = TvbRange.int

-- Display: Bc Seq No
nseindia_nseegr_broadcast_nnfbcast_v1_3.bc_seq_no.display = function(value)
  return "Bc Seq No: "..value
end

-- Dissect: Bc Seq No
nseindia_nseegr_broadcast_nnfbcast_v1_3.bc_seq_no.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.bc_seq_no.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.bc_seq_no.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.bc_seq_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bc_seq_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bcast Market Type: Market the broadcast belongs to, 2 for Futures and Options

nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_market_type = {}

-- Size: Bcast Market Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_market_type.size = 1

-- Parse: Bcast Market Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_market_type.parse = TvbRange.string

-- Display: Bcast Market Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_market_type.display = function(value)
  return "Bcast Market Type: "..value
end

-- Dissect: Bcast Market Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_market_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_market_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_market_type.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_market_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bcast_market_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bcast Reserved: Ignored, the header begins at the ninth byte

nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved = {}

-- Size: Bcast Reserved
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved.size = 7

-- Parse: Bcast Reserved
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved.parse = TvbRange.bytes

-- Display: Bcast Reserved
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved.display = function(value)
  return "Bcast Reserved: "..value
end

-- Dissect: Bcast Reserved
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bcast_reserved, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Buy Price: Best buy price, the highest price for a buy auction.

nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price = {}

-- Size: Best Buy Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.size = 4

-- Parse: Best Buy Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.parse = TvbRange.int

-- Display: Best Buy Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.display = function(value)
  return "Best Buy Price: "..value
end

-- Translate: Best Buy Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.translate = function(raw)
  return raw/100
end

-- Dissect: Best Buy Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.best_buy_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Best Sell Price: Best sell price, the lowest price for a sell auction.

nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price = {}

-- Size: Best Sell Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.size = 4

-- Parse: Best Sell Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.parse = TvbRange.int

-- Display: Best Sell Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.display = function(value)
  return "Best Sell Price: "..value
end

-- Translate: Best Sell Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.translate = function(raw)
  return raw/100
end

-- Dissect: Best Sell Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.best_sell_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Board Lot Quantity: Regular lot size.

nseindia_nseegr_broadcast_nnfbcast_v1_3.board_lot_quantity = {}

-- Size: Board Lot Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.board_lot_quantity.size = 4

-- Parse: Board Lot Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.board_lot_quantity.parse = TvbRange.int

-- Display: Board Lot Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.board_lot_quantity.display = function(value)
  return "Board Lot Quantity: "..value
end

-- Dissect: Board Lot Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.board_lot_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.board_lot_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.board_lot_quantity.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.board_lot_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.board_lot_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Closure End Date: Date when the record books in the company for shareholder names ends.

nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_end_date = {}

-- Size: Book Closure End Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_end_date.size = 4

-- Parse: Book Closure End Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_end_date.parse = TvbRange.int

-- Dissect: Book Closure End Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_end_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.book_closure_end_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.book_closure_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Closure Start Date: Date when the record books in the company for shareholder names starts.

nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_start_date = {}

-- Size: Book Closure Start Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_start_date.size = 4

-- Parse: Book Closure Start Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_start_date.parse = TvbRange.int

-- Dissect: Book Closure Start Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.book_closure_start_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.book_closure_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Book Type: Book type of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type = {}

-- Size: Book Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.size = 2

-- Parse: Book Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.parse = TvbRange.int

-- Display: Book Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.display = function(value)
  return "Book Type: "..value
end

-- Dissect: Book Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.book_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Branch Number: Branch number of the trader or broker.

nseindia_nseegr_broadcast_nnfbcast_v1_3.branch_number = {}

-- Size: Branch Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.branch_number.size = 2

-- Parse: Branch Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.branch_number.parse = TvbRange.int

-- Display: Branch Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.branch_number.display = function(value)
  return "Branch Number: "..value
end

-- Dissect: Branch Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.branch_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.branch_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.branch_number.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.branch_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.branch_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broadcast Message: Contents of the broadcast message.

nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message = {}

-- Size: Broadcast Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.size = 240

-- Display: Broadcast Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.display = function(value)
  return "Broadcast Message: "..value
end

-- Dissect: Broadcast Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broadcast_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broadcast Message Length: Length of the broadcast message.

nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length = {}

-- Size: Broadcast Message Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.size = 2

-- Parse: Broadcast Message Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.parse = TvbRange.int

-- Display: Broadcast Message Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.display = function(value)
  return "Broadcast Message Length: "..value
end

-- Dissect: Broadcast Message Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broadcast_message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Code: Broker code who is about to exceed or has already exceeded the turnover limit.

nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_code = {}

-- Size: Broker Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_code.size = 5

-- Display: Broker Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_code.display = function(value)
  return "Broker Code: "..value
end

-- Dissect: Broker Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broker_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Broker Number: Trading Member Id of the broker.

nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_number = {}

-- Size: Broker Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_number.size = 5

-- Display: Broker Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_number.display = function(value)
  return "Broker Number: "..value
end

-- Dissect: Broker Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broker_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Price: Price of the best buy order.

nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price = {}

-- Size: Buy Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.size = 4

-- Parse: Buy Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.parse = TvbRange.int

-- Display: Buy Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.display = function(value)
  return "Buy Price: "..value
end

-- Translate: Buy Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.translate = function(raw)
  return raw/100
end

-- Dissect: Buy Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.buy_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Buy Volume: Quantity of the best buy order.

nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_volume = {}

-- Size: Buy Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_volume.size = 8

-- Parse: Buy Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_volume.parse = TvbRange.int64

-- Display: Buy Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_volume.display = function(value)
  return "Buy Volume: "..value
end

-- Dissect: Buy Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_volume.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.buy_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Closing Price: Closing price of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price = {}

-- Size: Closing Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.size = 4

-- Parse: Closing Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.parse = TvbRange.int

-- Display: Closing Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.display = function(value)
  return "Closing Price: "..value
end

-- Translate: Closing Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.translate = function(raw)
  return raw/100
end

-- Dissect: Closing Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Compression Length: Length after compression, zero when the data is uncompressed

nseindia_nseegr_broadcast_nnfbcast_v1_3.compression_length = {}

-- Size: Compression Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.compression_length.size = 2

-- Parse: Compression Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.compression_length.parse = TvbRange.int

-- Display: Compression Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.compression_length.display = function(value)
  return "Compression Length: "..value
end

-- Dissect: Compression Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.compression_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.compression_length.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.compression_length.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.compression_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.compression_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Counter Broker Code: Not in use.

nseindia_nseegr_broadcast_nnfbcast_v1_3.counter_broker_code = {}

-- Size: Counter Broker Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.counter_broker_code.size = 5

-- Display: Counter Broker Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.counter_broker_code.display = function(value)
  return "Counter Broker Code: "..value
end

-- Dissect: Counter Broker Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.counter_broker_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.counter_broker_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.counter_broker_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.counter_broker_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Credit Rating: Daily price range of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.credit_rating = {}

-- Size: Credit Rating
nseindia_nseegr_broadcast_nnfbcast_v1_3.credit_rating.size = 23

-- Display: Credit Rating
nseindia_nseegr_broadcast_nnfbcast_v1_3.credit_rating.display = function(value)
  return "Credit Rating: "..value
end

-- Dissect: Credit Rating
nseindia_nseegr_broadcast_nnfbcast_v1_3.credit_rating.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.credit_rating.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.credit_rating.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.credit_rating, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Delete Flag: Whether the security is deleted.

nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag = {}

-- Size: Delete Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.size = 1

-- Parse: Delete Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.parse = TvbRange.string

-- Display: Delete Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.display = function(value)
  return "Delete Flag: "..value
end

-- Dissect: Delete Flag
nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.delete_flag, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Error Code: Zero on broadcast messages

nseindia_nseegr_broadcast_nnfbcast_v1_3.error_code = {}

-- Size: Error Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.error_code.size = 2

-- Parse: Error Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.error_code.parse = TvbRange.int

-- Display: Error Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.error_code.display = function(value)
  return "Error Code: "..value
end

-- Dissect: Error Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.error_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.error_code.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.error_code.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.error_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expiry Date: Last date of trading before any corporate action.

nseindia_nseegr_broadcast_nnfbcast_v1_3.expiry_date = {}

-- Size: Expiry Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.expiry_date.size = 4

-- Parse: Expiry Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.expiry_date.parse = TvbRange.int

-- Dissect: Expiry Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.expiry_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.expiry_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.expiry_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.expiry_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expiry Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expulsion Date: Date of expulsion.

nseindia_nseegr_broadcast_nnfbcast_v1_3.expulsion_date = {}

-- Size: Expulsion Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.expulsion_date.size = 4

-- Parse: Expulsion Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.expulsion_date.parse = TvbRange.int

-- Dissect: Expulsion Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.expulsion_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.expulsion_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.expulsion_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.expulsion_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.expulsion_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expulsion Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Face Value: Face value of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.face_value = {}

-- Size: Face Value
nseindia_nseegr_broadcast_nnfbcast_v1_3.face_value.size = 4

-- Parse: Face Value
nseindia_nseegr_broadcast_nnfbcast_v1_3.face_value.parse = TvbRange.int

-- Display: Face Value
nseindia_nseegr_broadcast_nnfbcast_v1_3.face_value.display = function(value)
  return "Face Value: "..value
end

-- Dissect: Face Value
nseindia_nseegr_broadcast_nnfbcast_v1_3.face_value.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.face_value.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.face_value.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.face_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.face_value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler: Filler.

nseindia_nseegr_broadcast_nnfbcast_v1_3.filler = {}

-- Size: Filler
nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.size = 1

-- Parse: Filler
nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.parse = TvbRange.bytes

-- Display: Filler
nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Filler 2: Padding, documented as Byte but eight bytes wide

nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2 = {}

-- Size: Filler 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2.size = 8

-- Parse: Filler 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2.parse = TvbRange.bytes

-- Display: Filler 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2.display = function(value)
  return "Filler 2: "..value
end

-- Dissect: Filler 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.filler_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Final: Whether it is the final auction trade.

nseindia_nseegr_broadcast_nnfbcast_v1_3.final = {}

-- Size: Final
nseindia_nseegr_broadcast_nnfbcast_v1_3.final.size = 1

-- Parse: Final
nseindia_nseegr_broadcast_nnfbcast_v1_3.final.parse = TvbRange.string

-- Display: Final
nseindia_nseegr_broadcast_nnfbcast_v1_3.final.display = function(value)
  return "Final: "..value
end

-- Dissect: Final
nseindia_nseegr_broadcast_nnfbcast_v1_3.final.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.final.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.final.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.final.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.final, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Freeze Percent: This field will no longer be used to calculate Freeze Percent instead it will
-- have only the default value of 10000.

nseindia_nseegr_broadcast_nnfbcast_v1_3.freeze_percent = {}

-- Size: Freeze Percent
nseindia_nseegr_broadcast_nnfbcast_v1_3.freeze_percent.size = 2

-- Parse: Freeze Percent
nseindia_nseegr_broadcast_nnfbcast_v1_3.freeze_percent.parse = TvbRange.int

-- Display: Freeze Percent
nseindia_nseegr_broadcast_nnfbcast_v1_3.freeze_percent.display = function(value)
  return "Freeze Percent: "..value
end

-- Dissect: Freeze Percent
nseindia_nseegr_broadcast_nnfbcast_v1_3.freeze_percent.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.freeze_percent.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.freeze_percent.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.freeze_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.freeze_percent, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- High Price: Highest trade price.

nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price = {}

-- Size: High Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.size = 4

-- Parse: High Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.parse = TvbRange.int

-- Display: High Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.translate = function(raw)
  return raw/100
end

-- Dissect: High Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.high_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Indicative Close Price: Indicative close price.

nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price = {}

-- Size: Indicative Close Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.size = 4

-- Parse: Indicative Close Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.parse = TvbRange.int

-- Display: Indicative Close Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.display = function(value)
  return "Indicative Close Price: "..value
end

-- Translate: Indicative Close Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.translate = function(raw)
  return raw/100
end

-- Dissect: Indicative Close Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.indicative_close_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiator Price: Price of the security of the initiator auction order, otherwise zero.

nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price = {}

-- Size: Initiator Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.size = 4

-- Parse: Initiator Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.parse = TvbRange.int

-- Display: Initiator Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.display = function(value)
  return "Initiator Price: "..value
end

-- Translate: Initiator Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.translate = function(raw)
  return raw/100
end

-- Dissect: Initiator Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.initiator_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiator Quantity: Quantity of the security of the initiator auction order, otherwise zero.

nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity = {}

-- Size: Initiator Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.size = 4

-- Parse: Initiator Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.parse = TvbRange.int

-- Display: Initiator Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.display = function(value)
  return "Initiator Quantity: "..value
end

-- Dissect: Initiator Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.initiator_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Initiator Type: Whether the auction is initiated by trader or control.

nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type = {}

-- Size: Initiator Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.size = 2

-- Parse: Initiator Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.parse = TvbRange.int

-- Display: Initiator Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.display = function(value)
  return "Initiator Type: "..value
end

-- Dissect: Initiator Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.initiator_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Type: Instrument type of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type = {}

-- Size: Instrument Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.size = 2

-- Parse: Instrument Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.parse = TvbRange.int

-- Display: Instrument Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.labels = {
  [0] = "Instrument Type: Egr (0)",
  [1] = "Instrument Type: Preference Shares (1)",
  [2] = "Instrument Type: Debentures (2)",
  [3] = "Instrument Type: Warrants (3)",
  [4] = "Instrument Type: Miscellaneous (4)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.labels[value] or "Instrument Type: Unknown("..value..")"
end

-- Dissect: Instrument Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.instrument_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Interest Payment Date: Interest payment date of the issue.

nseindia_nseegr_broadcast_nnfbcast_v1_3.interest_payment_date = {}

-- Size: Interest Payment Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.interest_payment_date.size = 4

-- Parse: Interest Payment Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.interest_payment_date.parse = TvbRange.int

-- Dissect: Interest Payment Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.interest_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.interest_payment_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.interest_payment_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interest_payment_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interest_payment_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Interest Payment Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Isin Number: ISIN number of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.isin_number = {}

-- Size: Isin Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.isin_number.size = 12

-- Display: Isin Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.isin_number.display = function(value)
  return "Isin Number: "..value
end

-- Dissect: Isin Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.isin_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.isin_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.isin_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.isin_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Maturity Date: Maturity date.

nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_maturity_date = {}

-- Size: Issue Maturity Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_maturity_date.size = 4

-- Parse: Issue Maturity Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_maturity_date.parse = TvbRange.int

-- Dissect: Issue Maturity Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_maturity_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_maturity_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.issue_maturity_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.issue_maturity_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Maturity Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issue Start Date: Date of issue of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_start_date = {}

-- Size: Issue Start Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_start_date.size = 4

-- Parse: Issue Start Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_start_date.parse = TvbRange.int

-- Dissect: Issue Start Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.issue_start_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.issue_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Issued Capital: This field will be no longer applicable and will contain a predefined default
-- value as 999999999999.

nseindia_nseegr_broadcast_nnfbcast_v1_3.issued_capital = {}

-- Size: Issued Capital
nseindia_nseegr_broadcast_nnfbcast_v1_3.issued_capital.size = 8

-- Parse: Issued Capital
nseindia_nseegr_broadcast_nnfbcast_v1_3.issued_capital.parse = TvbRange.float

-- Display: Issued Capital
nseindia_nseegr_broadcast_nnfbcast_v1_3.issued_capital.display = function(value)
  return "Issued Capital: "..string.format("%.0f", value)
end

-- Dissect: Issued Capital
nseindia_nseegr_broadcast_nnfbcast_v1_3.issued_capital.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.issued_capital.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.issued_capital.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.issued_capital.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.issued_capital, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Price: Latest trade price of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price = {}

-- Size: Last Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.size = 4

-- Parse: Last Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.parse = TvbRange.int

-- Display: Last Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.display = function(value)
  return "Last Trade Price: "..value
end

-- Translate: Last Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Last Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Quantity: Quantity at which the last trade took place in the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity = {}

-- Size: Last Trade Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.size = 4

-- Parse: Last Trade Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.parse = TvbRange.int

-- Display: Last Trade Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.display = function(value)
  return "Last Trade Quantity: "..value
end

-- Dissect: Last Trade Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Trade Time: Time when the last trade took place in the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time = {}

-- Size: Last Trade Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.size = 4

-- Parse: Last Trade Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.parse = TvbRange.int

-- Dissect: Last Trade Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_time
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Trade Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Traded Price: Price at which the latest trade in the security has taken place.

nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price = {}

-- Size: Last Traded Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.size = 4

-- Parse: Last Traded Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.parse = TvbRange.int

-- Display: Last Traded Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.display = function(value)
  return "Last Traded Price: "..value
end

-- Translate: Last Traded Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.translate = function(raw)
  return raw/100
end

-- Dissect: Last Traded Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_traded_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Listing Date: Date of listing.

nseindia_nseegr_broadcast_nnfbcast_v1_3.listing_date = {}

-- Size: Listing Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.listing_date.size = 4

-- Parse: Listing Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.listing_date.parse = TvbRange.int

-- Dissect: Listing Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.listing_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.listing_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.listing_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.listing_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.listing_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Listing Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Local Update Date Time: Local database update date and time.

nseindia_nseegr_broadcast_nnfbcast_v1_3.local_update_date_time = {}

-- Size: Local Update Date Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.local_update_date_time.size = 4

-- Parse: Local Update Date Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.local_update_date_time.parse = TvbRange.int

-- Dissect: Local Update Date Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.local_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.local_update_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.local_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.local_update_date_time
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.local_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Local Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Log Time: Time the message was generated by the trading system

nseindia_nseegr_broadcast_nnfbcast_v1_3.log_time = {}

-- Size: Log Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.log_time.size = 4

-- Parse: Log Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.log_time.parse = TvbRange.int

-- Dissect: Log Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.log_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.log_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.log_time
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.log_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Low Price: Lowest trade price.

nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price = {}

-- Size: Low Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.size = 4

-- Parse: Low Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.parse = TvbRange.int

-- Display: Low Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.translate = function(raw)
  return raw/100
end

-- Dissect: Low Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.low_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Type: Type of market.

nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type = {}

-- Size: Market Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.size = 2

-- Parse: Market Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.parse = TvbRange.int

-- Display: Market Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.labels = {
  [1] = "Market Type: Normal (1)",
  [4] = "Market Type: Auction (4)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.labels[value] or "Market Type: Unknown("..value..")"
end

-- Dissect: Market Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of the entire message including the broadcast header

nseindia_nseegr_broadcast_nnfbcast_v1_3.message_length = {}

-- Size: Message Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.message_length.size = 2

-- Parse: Message Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.message_length.parse = TvbRange.int

-- Display: Message Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nseindia_nseegr_broadcast_nnfbcast_v1_3.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.message_length.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.message_length.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Min Fill Qty: Minimum fill quantity.

nseindia_nseegr_broadcast_nnfbcast_v1_3.min_fill_qty = {}

-- Size: Min Fill Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.min_fill_qty.size = 4

-- Parse: Min Fill Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.min_fill_qty.parse = TvbRange.int

-- Display: Min Fill Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.min_fill_qty.display = function(value)
  return "Min Fill Qty: "..value
end

-- Dissect: Min Fill Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.min_fill_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.min_fill_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.min_fill_qty.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.min_fill_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.min_fill_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Name: Security name.

nseindia_nseegr_broadcast_nnfbcast_v1_3.name = {}

-- Size: Name
nseindia_nseegr_broadcast_nnfbcast_v1_3.name.size = 25

-- Display: Name
nseindia_nseegr_broadcast_nnfbcast_v1_3.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
nseindia_nseegr_broadcast_nnfbcast_v1_3.name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Change Indicator: Direction of the change of the order price from the last traded price.

nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator = {}

-- Size: Net Change Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.size = 1

-- Parse: Net Change Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.parse = TvbRange.string

-- Display: Net Change Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.labels = {
  ["+"] = "Net Change Indicator: Increase (+)",
  ["-"] = "Net Change Indicator: Decrease (-)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.labels[value] or "Net Change Indicator: Unknown("..value..")"
end

-- Dissect: Net Change Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.net_change_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Id: Identifies the segment, 2 for Equity Derivative

nseindia_nseegr_broadcast_nnfbcast_v1_3.net_id = {}

-- Size: Net Id
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_id.size = 2

-- Display: Net Id
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_id.display = function(value)
  return "Net Id: "..value
end

-- Dissect: Net Id
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.net_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Net Price Change From Closing Price: Net change between the order price and the last traded
-- price.

nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price = {}

-- Size: Net Price Change From Closing Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.size = 4

-- Parse: Net Price Change From Closing Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.parse = TvbRange.int

-- Display: Net Price Change From Closing Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.display = function(value)
  return "Net Price Change From Closing Price: "..value
end

-- Translate: Net Price Change From Closing Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.translate = function(raw)
  return raw/100
end

-- Dissect: Net Price Change From Closing Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.net_price_change_from_closing_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Delivery End Date: Date from when physical delivery of share certificates starts after book
-- closure.

nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_end_date = {}

-- Size: No Delivery End Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_end_date.size = 4

-- Parse: No Delivery End Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_end_date.parse = TvbRange.int

-- Dissect: No Delivery End Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_end_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.no_delivery_end_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.no_delivery_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Delivery Start Date: Date from when physical delivery of share certificates is stopped for
-- book closure.

nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_start_date = {}

-- Size: No Delivery Start Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_start_date.size = 4

-- Parse: No Delivery Start Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_start_date.parse = TvbRange.int

-- Dissect: No Delivery Start Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_start_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.no_delivery_start_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.no_delivery_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- No Of Records: Number of securities sent.

nseindia_nseegr_broadcast_nnfbcast_v1_3.no_of_records = {}

-- Size: No Of Records
nseindia_nseegr_broadcast_nnfbcast_v1_3.no_of_records.size = 2

-- Parse: No Of Records
nseindia_nseegr_broadcast_nnfbcast_v1_3.no_of_records.parse = TvbRange.int

-- Display: No Of Records
nseindia_nseegr_broadcast_nnfbcast_v1_3.no_of_records.display = function(value)
  return "No Of Records: "..value
end

-- Dissect: No Of Records
nseindia_nseegr_broadcast_nnfbcast_v1_3.no_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.no_of_records.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.no_of_records.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.no_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.no_of_records, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Orders: Number of orders at the price point.

nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_orders = {}

-- Size: Number Of Orders
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_orders.size = 2

-- Parse: Number Of Orders
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_orders.parse = TvbRange.int

-- Display: Number Of Orders
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_orders.display = function(value)
  return "Number Of Orders: "..value
end

-- Dissect: Number Of Orders
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_orders.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_orders.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_orders.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.number_of_orders, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Packets: Number of packets sequentially packed in this datagram

nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets = {}

-- Size: Number Of Packets
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets.size = 2

-- Parse: Number Of Packets
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets.parse = TvbRange.int

-- Display: Number Of Packets
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets.display = function(value)
  return "Number Of Packets: "..value
end

-- Dissect: Number Of Packets
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.number_of_packets, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Number Of Records: Number of records of the structure TOKEN AND ELIGIBILITY.

nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records = {}

-- Size: Number Of Records
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.size = 2

-- Parse: Number Of Records
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.parse = TvbRange.int

-- Display: Number Of Records
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.display = function(value)
  return "Number Of Records: "..value
end

-- Dissect: Number Of Records
nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.number_of_records, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Open Price: Open price of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price = {}

-- Size: Open Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.size = 4

-- Parse: Open Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.parse = TvbRange.int

-- Display: Open Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.translate = function(raw)
  return raw/100
end

-- Dissect: Open Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.open_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Opening Price: Open price of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price = {}

-- Size: Opening Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.size = 4

-- Parse: Opening Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.parse = TvbRange.int

-- Display: Opening Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.display = function(value)
  return "Opening Price: "..value
end

-- Translate: Opening Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.translate = function(raw)
  return raw/100
end

-- Dissect: Opening Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.opening_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Id: Participant Id.

nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_id = {}

-- Size: Participant Id
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_id.size = 12

-- Display: Participant Id
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Name: Name of the participant that is changed.

nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_name = {}

-- Size: Participant Name
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_name.size = 25

-- Display: Participant Name
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_name.display = function(value)
  return "Participant Name: "..value
end

-- Dissect: Participant Name
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_name.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_name, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Status: Status of the participant which is changed.

nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status = {}

-- Size: Participant Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.size = 1

-- Parse: Participant Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.parse = TvbRange.string

-- Display: Participant Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.labels = {
  ["S"] = "Participant Status: Suspended (S)",
  ["A"] = "Participant Status: Active (A)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.labels[value] or "Participant Status: Unknown("..value..")"
end

-- Dissect: Participant Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Participant Update Date Time: Time when the participant information was changed.

nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_update_date_time = {}

-- Size: Participant Update Date Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_update_date_time.size = 4

-- Parse: Participant Update Date Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_update_date_time.parse = TvbRange.int

-- Dissect: Participant Update Date Time
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_update_date_time.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_update_date_time
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Participant Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Permitted To Trade: Whether the security is permitted to trade.

nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade = {}

-- Size: Permitted To Trade
nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.size = 2

-- Parse: Permitted To Trade
nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.parse = TvbRange.int

-- Display: Permitted To Trade
nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.labels = {
  [0] = "Permitted To Trade: Listed But Not Permitted To Trade (0)",
  [1] = "Permitted To Trade: Permitted To Trade (1)",
  [2] = "Permitted To Trade: Bse Listed (2)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.labels[value] or "Permitted To Trade: Unknown("..value..")"
end

-- Dissect: Permitted To Trade
nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.permitted_to_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Price of the order.

nseindia_nseegr_broadcast_nnfbcast_v1_3.price = {}

-- Size: Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.price.size = 4

-- Parse: Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.price.parse = TvbRange.int

-- Display: Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Qty: Quantity at the order.

nseindia_nseegr_broadcast_nnfbcast_v1_3.qty = {}

-- Size: Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.qty.size = 4

-- Parse: Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.qty.parse = TvbRange.int

-- Display: Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.qty.display = function(value)
  return "Qty: "..value
end

-- Dissect: Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.qty.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quantity: Quantity at the price point.

nseindia_nseegr_broadcast_nnfbcast_v1_3.quantity = {}

-- Size: Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.quantity.size = 8

-- Parse: Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.quantity.parse = TvbRange.int64

-- Display: Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.quantity.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Re Admission Date: Date of readmission.

nseindia_nseegr_broadcast_nnfbcast_v1_3.re_admission_date = {}

-- Size: Re Admission Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.re_admission_date.size = 4

-- Parse: Re Admission Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.re_admission_date.parse = TvbRange.int

-- Dissect: Re Admission Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.re_admission_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.re_admission_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.re_admission_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.re_admission_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.re_admission_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Re Admission Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Record Date: Date of record changed.

nseindia_nseegr_broadcast_nnfbcast_v1_3.record_date = {}

-- Size: Record Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.record_date.size = 4

-- Parse: Record Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.record_date.parse = TvbRange.int

-- Dissect: Record Date
nseindia_nseegr_broadcast_nnfbcast_v1_3.record_date.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.record_date.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.record_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.record_date
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 3 then field = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.record_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nseindia_nseegr_broadcast_nnfbcast_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Record Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nseindia_nseegr_broadcast_nnfbcast_v1_3.zone_offset, 0))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Remark: Remarks.

nseindia_nseegr_broadcast_nnfbcast_v1_3.remark = {}

-- Size: Remark
nseindia_nseegr_broadcast_nnfbcast_v1_3.remark.size = 25

-- Display: Remark
nseindia_nseegr_broadcast_nnfbcast_v1_3.remark.display = function(value)
  return "Remark: "..value
end

-- Dissect: Remark
nseindia_nseegr_broadcast_nnfbcast_v1_3.remark.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.remark.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.remark.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.remark, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 0: Reserved

nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0 = {}

-- Size: Reserved 0
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0.size = 2

-- Parse: Reserved 0
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0.parse = TvbRange.bytes

-- Display: Reserved 0
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0.display = function(value)
  return "Reserved 0: "..value
end

-- Dissect: Reserved 0
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_0, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: Reserved.

nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1 = {}

-- Size: Reserved 1
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.size = 1

-- Parse: Reserved 1
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 18: Reserved

nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18 = {}

-- Size: Reserved 18
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18.size = 1

-- Parse: Reserved 18
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18.parse = TvbRange.bytes

-- Display: Reserved 18
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18.display = function(value)
  return "Reserved 18: "..value
end

-- Dissect: Reserved 18
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_18, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 19: Reserved

nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19 = {}

-- Size: Reserved 19
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19.size = 3

-- Parse: Reserved 19
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19.parse = TvbRange.bytes

-- Display: Reserved 19
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19.display = function(value)
  return "Reserved 19: "..value
end

-- Dissect: Reserved 19
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_19, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 2: Reserved.

nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2 = {}

-- Size: Reserved 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.size = 2

-- Parse: Reserved 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Reserved.

nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4 = {}

-- Size: Reserved 4
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.size = 4

-- Parse: Reserved 4
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 1: Reserved.

nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1 = {}

-- Size: Second Reserved 1
nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1.size = 1

-- Parse: Second Reserved 1
nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 4: Reserved.

nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4 = {}

-- Size: Second Reserved 4
nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4.size = 4

-- Parse: Second Reserved 4
nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4.parse = TvbRange.bytes

-- Display: Second Reserved 4
nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4.display = function(value)
  return "Second Reserved 4: "..value
end

-- Dissect: Second Reserved 4
nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4.parse(range):tohex(false, " ")
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.second_reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Price: Price of the best sell order.

nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price = {}

-- Size: Sell Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.size = 4

-- Parse: Sell Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.parse = TvbRange.int

-- Display: Sell Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.display = function(value)
  return "Sell Price: "..value
end

-- Translate: Sell Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.translate = function(raw)
  return raw/100
end

-- Dissect: Sell Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.sell_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sell Volume: Quantity of the best sell order.

nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_volume = {}

-- Size: Sell Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_volume.size = 8

-- Parse: Sell Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_volume.parse = TvbRange.int64

-- Display: Sell Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_volume.display = function(value)
  return "Sell Volume: "..value
end

-- Dissect: Sell Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_volume.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.sell_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Series: Series of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.series = {}

-- Size: Series
nseindia_nseegr_broadcast_nnfbcast_v1_3.series.size = 2

-- Display: Series
nseindia_nseegr_broadcast_nnfbcast_v1_3.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
nseindia_nseegr_broadcast_nnfbcast_v1_3.series.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.series.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.series.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.series, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Period: Period by which settlement between the parties should take place.

nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_period = {}

-- Size: Settlement Period
nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_period.size = 2

-- Parse: Settlement Period
nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_period.parse = TvbRange.int

-- Display: Settlement Period
nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_period.display = function(value)
  return "Settlement Period: "..value
end

-- Dissect: Settlement Period
nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_period.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_period.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.settlement_period, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Type: Settlement type.

nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type = {}

-- Size: Settlement Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.size = 2

-- Parse: Settlement Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.parse = TvbRange.int

-- Display: Settlement Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.labels = {
  [0] = "Settlement Type: T Plus Zero Settlement (0)",
  [1] = "Settlement Type: T Plus One Settlement (1)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.labels[value] or "Settlement Type: Unknown("..value..")"
end

-- Dissect: Settlement Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.settlement_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Status: Status of the security in this market.

nseindia_nseegr_broadcast_nnfbcast_v1_3.status = {}

-- Size: Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.status.size = 2

-- Parse: Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.status.parse = TvbRange.int

-- Display: Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.status.labels = {
  [1] = "Status: Preopen (1)",
  [2] = "Status: Open (2)",
  [3] = "Status: Suspended (3)",
  [4] = "Status: Preopen Extended (4)",
  [6] = "Status: Price Discovery (6)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.status.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.status.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.status.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Surv Ind: Indicator for a security in Surveillance Measure.

nseindia_nseegr_broadcast_nnfbcast_v1_3.surv_ind = {}

-- Size: Surv Ind
nseindia_nseegr_broadcast_nnfbcast_v1_3.surv_ind.size = 2

-- Parse: Surv Ind
nseindia_nseegr_broadcast_nnfbcast_v1_3.surv_ind.parse = TvbRange.int

-- Display: Surv Ind
nseindia_nseegr_broadcast_nnfbcast_v1_3.surv_ind.display = function(value)
  return "Surv Ind: "..value
end

-- Dissect: Surv Ind
nseindia_nseegr_broadcast_nnfbcast_v1_3.surv_ind.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.surv_ind.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.surv_ind.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.surv_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.surv_ind, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Symbol of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol = {}

-- Size: Symbol
nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol.size = 10

-- Display: Symbol
nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tick Size: Tick size or minimum spread size.

nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size = {}

-- Size: Tick Size
nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.size = 4

-- Parse: Tick Size
nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.parse = TvbRange.int

-- Display: Tick Size
nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Translate: Tick Size
nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.translate = function(raw)
  return raw/100
end

-- Dissect: Tick Size
nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.tick_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Time Stamp 2: Time the message reached the gateway

nseindia_nseegr_broadcast_nnfbcast_v1_3.time_stamp_2 = {}

-- Size: Time Stamp 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.time_stamp_2.size = 8

-- Display: Time Stamp 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.time_stamp_2.display = function(value)
  return "Time Stamp 2: "..value
end

-- Dissect: Time Stamp 2
nseindia_nseegr_broadcast_nnfbcast_v1_3.time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.time_stamp_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.time_stamp_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.time_stamp_2, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token: Token number of the security being updated.

nseindia_nseegr_broadcast_nnfbcast_v1_3.token = {}

-- Size: Token
nseindia_nseegr_broadcast_nnfbcast_v1_3.token.size = 4

-- Parse: Token
nseindia_nseegr_broadcast_nnfbcast_v1_3.token.parse = TvbRange.int

-- Display: Token
nseindia_nseegr_broadcast_nnfbcast_v1_3.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nseindia_nseegr_broadcast_nnfbcast_v1_3.token.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.token.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.token.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.token, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Token Short: Unique number given to a particular symbol series combination.

nseindia_nseegr_broadcast_nnfbcast_v1_3.token_short = {}

-- Size: Token Short
nseindia_nseegr_broadcast_nnfbcast_v1_3.token_short.size = 2

-- Parse: Token Short
nseindia_nseegr_broadcast_nnfbcast_v1_3.token_short.parse = TvbRange.int

-- Display: Token Short
nseindia_nseegr_broadcast_nnfbcast_v1_3.token_short.display = function(value)
  return "Token Short: "..value
end

-- Dissect: Token Short
nseindia_nseegr_broadcast_nnfbcast_v1_3.token_short.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.token_short.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.token_short.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.token_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.token_short, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Buy Qty: Total buy quantity for the auction.

nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_qty = {}

-- Size: Total Buy Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_qty.size = 4

-- Parse: Total Buy Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_qty.parse = TvbRange.int

-- Display: Total Buy Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_qty.display = function(value)
  return "Total Buy Qty: "..value
end

-- Dissect: Total Buy Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_qty.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.total_buy_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Buy Quantity: Total quantity of buy orders in the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity = {}

-- Size: Total Buy Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.size = 8

-- Parse: Total Buy Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.parse = TvbRange.int64

-- Display: Total Buy Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.display = function(value)
  return "Total Buy Quantity: "..value
end

-- Dissect: Total Buy Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.total_buy_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sell Qty: Total sell quantity for the auction.

nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_qty = {}

-- Size: Total Sell Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_qty.size = 4

-- Parse: Total Sell Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_qty.parse = TvbRange.int

-- Display: Total Sell Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_qty.display = function(value)
  return "Total Sell Qty: "..value
end

-- Dissect: Total Sell Qty
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_qty.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_qty.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_qty.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.total_sell_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Total Sell Quantity: Total quantity of sell orders in the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity = {}

-- Size: Total Sell Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.size = 8

-- Parse: Total Sell Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.parse = TvbRange.int64

-- Display: Total Sell Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.display = function(value)
  return "Total Sell Quantity: "..value
end

-- Dissect: Total Sell Quantity
nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.total_sell_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Number: Trade number in which the broker has last traded.

nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number = {}

-- Size: Trade Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.size = 4

-- Parse: Trade Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.parse = TvbRange.int

-- Display: Trade Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.display = function(value)
  return "Trade Number: "..value
end

-- Dissect: Trade Number
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trade_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Price: Price of the trade.

nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price = {}

-- Size: Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.size = 4

-- Parse: Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.parse = TvbRange.int

-- Display: Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.display = function(value)
  return "Trade Price: "..value
end

-- Translate: Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.translate = function(raw)
  return raw/100
end

-- Dissect: Trade Price
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.size
  local range = buffer(offset, length)
  local raw = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.parse(range)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.translate(raw)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trade_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Volume: Trade quantity of the trade.

nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume = {}

-- Size: Trade Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.size = 4

-- Parse: Trade Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.parse = TvbRange.int

-- Display: Trade Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.display = function(value)
  return "Trade Volume: "..value
end

-- Dissect: Trade Volume
nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trade_volume, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Id: Trader Id.

nseindia_nseegr_broadcast_nnfbcast_v1_3.trader_id = {}

-- Size: Trader Id
nseindia_nseegr_broadcast_nnfbcast_v1_3.trader_id.size = 4

-- Parse: Trader Id
nseindia_nseegr_broadcast_nnfbcast_v1_3.trader_id.parse = TvbRange.int

-- Display: Trader Id
nseindia_nseegr_broadcast_nnfbcast_v1_3.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
nseindia_nseegr_broadcast_nnfbcast_v1_3.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.trader_id.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.trader_id.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trading Status: Trading status of the security.

nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status = {}

-- Size: Trading Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.size = 2

-- Parse: Trading Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.parse = TvbRange.int

-- Display: Trading Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.labels = {
  [1] = "Trading Status: Preopen (1)",
  [2] = "Trading Status: Open (2)",
  [3] = "Trading Status: Suspended (3)",
  [4] = "Trading Status: Preopen Extended (4)",
  [6] = "Trading Status: Price Discovery (6)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trading_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Transaction Code: Type of broadcast message

nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code = {}

-- Size: Transaction Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.size = 2

-- Parse: Transaction Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.parse = TvbRange.int

-- Display: Transaction Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.labels = {
  [6501] = "Transaction Code: Broadcast Journal Vct Message (6501)",
  [18720] = "Transaction Code: Security Master Change Message (18720)",
  [7306] = "Transaction Code: Participant Master Change Message (7306)",
  [18130] = "Transaction Code: Security Status Change Message (18130)",
  [18707] = "Transaction Code: Security Status Change Preopen Message (18707)",
  [9010] = "Transaction Code: Turnover Exceeded Message (9010)",
  [9011] = "Transaction Code: Broker Reactivated Message (9011)",
  [18700] = "Transaction Code: Auction Inquiry Message (18700)",
  [6581] = "Transaction Code: Auction Status Change Message (6581)",
  [6531] = "Transaction Code: Preopen Shutdown Message (6531)",
  [6571] = "Transaction Code: Normal Market Preopen Ended Message (6571)",
  [6511] = "Transaction Code: Market Open Message (6511)",
  [6521] = "Transaction Code: Market Close Message (6521)",
  [6583] = "Transaction Code: Closing Start Message (6583)",
  [6584] = "Transaction Code: Closing End Message (6584)",
  [7764] = "Transaction Code: Symbol Status Change Action Message (7764)",
  [7200] = "Transaction Code: Market By Order And Market By Price Message (7200)",
  [7208] = "Transaction Code: Only Market By Price Message (7208)",
  [7201] = "Transaction Code: Market Watch Round Robin Message (7201)",
  [6013] = "Transaction Code: Security Open Price Message (6013)",
  [6541] = "Transaction Code: Circuit Check Message (6541)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.labels[value] or "Transaction Code: Unknown("..value..")"
end

-- Dissect: Transaction Code
nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.transaction_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Volume Traded Today: Total quantity of the security traded on the current day.

nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today = {}

-- Size: Volume Traded Today
nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.size = 8

-- Parse: Volume Traded Today
nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.parse = TvbRange.int64

-- Display: Volume Traded Today
nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.display = function(value)
  return "Volume Traded Today: "..value
end

-- Dissect: Volume Traded Today
nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.volume_traded_today, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Warning Type: One if the turnover limit is about to be exceeded, two if it is exceeded and the
-- broker is deactivated.

nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type = {}

-- Size: Warning Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.size = 2

-- Parse: Warning Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.parse = TvbRange.int

-- Display: Warning Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.labels = {
  [1] = "Warning Type: Turnover Limit About To Be Exceeded (1)",
  [2] = "Warning Type: Turnover Limit Exceeded And The Broker Deactivated (2)",
}

nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.display = function(value)
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.labels[value] or "Warning Type: Unknown("..value..")"
end

-- Dissect: Warning Type
nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.dissect = function(buffer, offset, packet, parent)
  local length = nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.size
  local range = buffer(offset, length)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.warning_type, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect NseIndia NseEgr Broadcast NnfBcast 1.3
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Circuit Check Message: Pulse stating the broadcast circuit is alive when it has carried no data

nseindia_nseegr_broadcast_nnfbcast_v1_3.circuit_check_message = {}

-- Display: Circuit Check Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.circuit_check_message.display = function(packet, parent, length)
  return "Circuit Check Message"
end


-- Dissect: Circuit Check Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.circuit_check_message.dissect = function(buffer, offset, packet, parent)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.circuit_check_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Sec Info: SEC_INFO

nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info = {}

-- Size: Sec Info
nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.series.size

-- Display: Sec Info
nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sec Info
nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: CHAR
  index, symbol = nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nseindia_nseegr_broadcast_nnfbcast_v1_3.series.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sec Info
nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.sec_info, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Open Price Message: Carries the open price of a security when the market opens. The
-- document states this transaction code is not sent by the exchange

nseindia_nseegr_broadcast_nnfbcast_v1_3.security_open_price_message = {}

-- Size: Security Open Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_open_price_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.token_short.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.size

-- Display: Security Open Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_open_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Open Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_open_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Token Short: SHORT
  index, token_short = nseindia_nseegr_broadcast_nnfbcast_v1_3.token_short.dissect(buffer, index, packet, parent)

  -- Opening Price: LONG
  index, opening_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.opening_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Open Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_open_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_open_price_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_open_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_open_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.security_open_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mbo Mbp Indicator: Flags indicating buy, sell and whether the latest trade is less or greater
-- than the previous one

nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator = {}

-- Size: Mbo Mbp Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.size = 2

-- Parse: Mbo Mbp Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.parse = TvbRange.uint

-- Display: Mbo Mbp Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.display = function(range, value, packet, parent)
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
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.bits = function(range, value, packet, parent)

  -- Reserved 112: 12 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_112, range, value)

  -- Sell: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.sell, range, value)

  -- Buy: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.buy, range, value)

  -- Last Trade Less: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_less, range, value)

  -- Last Trade More: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_more, range, value)
end

-- Dissect: Mbo Mbp Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.size
  local range = buffer(offset, size)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbo_mbp_indicator, range, display)

  if show.structs then
    nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Market Wise Information

nseindia_nseegr_broadcast_nnfbcast_v1_3.market_wise_information = {}

-- Size: Market Wise Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_wise_information.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_volume.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_volume.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.size

-- Display: Market Wise Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_wise_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Wise Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_wise_information.fields = function(buffer, offset, packet, parent, market_wise_information_index)
  local index = offset

  -- Implicit Market Wise Information Index
  if market_wise_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_wise_information_index, market_wise_information_index)
    tree.set_generated(iteration)
  end

  -- Mbo Mbp Indicator: Struct of 5 fields
  index, mbo_mbp_indicator = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.dissect(buffer, index, packet, parent)

  -- Buy Volume: LONG LONG
  index, buy_volume = nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_volume.dissect(buffer, index, packet, parent)

  -- Buy Price: LONG
  index, buy_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.buy_price.dissect(buffer, index, packet, parent)

  -- Sell Volume: LONG LONG
  index, sell_volume = nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_volume.dissect(buffer, index, packet, parent)

  -- Sell Price: LONG
  index, sell_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.sell_price.dissect(buffer, index, packet, parent)

  -- Last Trade Price: LONG
  index, last_trade_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_price.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Wise Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_wise_information.dissect = function(buffer, offset, packet, parent, market_wise_information_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_wise_information, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_wise_information.fields(buffer, offset, packet, parent, market_wise_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_wise_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.market_wise_information.fields(buffer, offset, packet, parent, market_wise_information_index)
  end
end

-----------------------------------------------------------------------
-- Marketwatchbroadcast

nseindia_nseegr_broadcast_nnfbcast_v1_3.marketwatchbroadcast = {}

-- Size: Marketwatchbroadcast
nseindia_nseegr_broadcast_nnfbcast_v1_3.marketwatchbroadcast.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.token.size + 
  3 * nseindia_nseegr_broadcast_nnfbcast_v1_3.market_wise_information.size

-- Display: Marketwatchbroadcast
nseindia_nseegr_broadcast_nnfbcast_v1_3.marketwatchbroadcast.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Marketwatchbroadcast
nseindia_nseegr_broadcast_nnfbcast_v1_3.marketwatchbroadcast.fields = function(buffer, offset, packet, parent, marketwatchbroadcast_index)
  local index = offset

  -- Implicit Marketwatchbroadcast Index
  if marketwatchbroadcast_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.marketwatchbroadcast_index, marketwatchbroadcast_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nseegr_broadcast_nnfbcast_v1_3.token.dissect(buffer, index, packet, parent)

  -- Array Of: Market Wise Information
  for market_wise_information_index = 1, 3 do
    index, market_wise_information = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_wise_information.dissect(buffer, index, packet, parent, market_wise_information_index)
  end

  return index
end

-- Dissect: Marketwatchbroadcast
nseindia_nseegr_broadcast_nnfbcast_v1_3.marketwatchbroadcast.dissect = function(buffer, offset, packet, parent, marketwatchbroadcast_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.marketwatchbroadcast, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.marketwatchbroadcast.fields(buffer, offset, packet, parent, marketwatchbroadcast_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.marketwatchbroadcast.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.marketwatchbroadcast.fields(buffer, offset, packet, parent, marketwatchbroadcast_index)
  end
end

-----------------------------------------------------------------------
-- Market Watch Round Robin Message: Carries the best buy and sell order, their quantities and the
-- last trade price

nseindia_nseegr_broadcast_nnfbcast_v1_3.market_watch_round_robin_message = {}

-- Size: Market Watch Round Robin Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_watch_round_robin_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.size + 
  4 * nseindia_nseegr_broadcast_nnfbcast_v1_3.marketwatchbroadcast.size

-- Display: Market Watch Round Robin Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_watch_round_robin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Watch Round Robin Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_watch_round_robin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Marketwatchbroadcast
  for marketwatchbroadcast_index = 1, 4 do
    index, marketwatchbroadcast = nseindia_nseegr_broadcast_nnfbcast_v1_3.marketwatchbroadcast.dissect(buffer, index, packet, parent, marketwatchbroadcast_index)
  end

  return index
end

-- Dissect: Market Watch Round Robin Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_watch_round_robin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_watch_round_robin_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_watch_round_robin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_watch_round_robin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.market_watch_round_robin_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mbp Indicator: Flags indicating buy, sell and whether the latest trade is less or greater than
-- the previous one

nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator = {}

-- Size: Mbp Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.size = 2

-- Parse: Mbp Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.parse = TvbRange.uint

-- Display: Mbp Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.display = function(range, value, packet, parent)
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
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.bits = function(range, value, packet, parent)

  -- Reserved 112: 12 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_112, range, value)

  -- Sell: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.sell, range, value)

  -- Buy: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.buy, range, value)

  -- Last Trade Less: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_less, range, value)

  -- Last Trade More: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.last_trade_more, range, value)
end

-- Dissect: Mbp Indicator
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.size
  local range = buffer(offset, size)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbp_indicator, range, display)

  if show.structs then
    nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mbp Information

nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information = {}

-- Size: Mbp Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.quantity.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_orders.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_buy_sell_flag.size

-- Display: Mbp Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mbp Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.fields = function(buffer, offset, packet, parent, mbp_information_index)
  local index = offset

  -- Implicit Mbp Information Index
  if mbp_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbp_information_index, mbp_information_index)
    tree.set_generated(iteration)
  end

  -- Quantity: LONG LONG
  index, quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.quantity.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nseegr_broadcast_nnfbcast_v1_3.price.dissect(buffer, index, packet, parent)

  -- Number Of Orders: SHORT
  index, number_of_orders = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_orders.dissect(buffer, index, packet, parent)

  -- Bb Buy Sell Flag: SHORT
  index, bb_buy_sell_flag = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_buy_sell_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mbp Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.dissect = function(buffer, offset, packet, parent, mbp_information_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbp_information, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.fields(buffer, offset, packet, parent, mbp_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.fields(buffer, offset, packet, parent, mbp_information_index)
  end
end

-----------------------------------------------------------------------
-- Interactive Only Mbp Data

nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_only_mbp_data = {}

-- Size: Interactive Only Mbp Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_only_mbp_data.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.token.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.size + 
  10 * nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.size

-- Display: Interactive Only Mbp Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_only_mbp_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Interactive Only Mbp Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_only_mbp_data.fields = function(buffer, offset, packet, parent, interactive_only_mbp_data_index)
  local index = offset

  -- Implicit Interactive Only Mbp Data Index
  if interactive_only_mbp_data_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interactive_only_mbp_data_index, interactive_only_mbp_data_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nseegr_broadcast_nnfbcast_v1_3.token.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.dissect(buffer, index, packet, parent)

  -- Trading Status: SHORT
  index, trading_status = nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.dissect(buffer, index, packet, parent)

  -- Volume Traded Today: LONG LONG
  index, volume_traded_today = nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.dissect(buffer, index, packet, parent)

  -- Last Traded Price: LONG
  index, last_traded_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.dissect(buffer, index, packet, parent)

  -- Net Change Indicator: CHAR
  index, net_change_indicator = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.size
  end

  -- Net Price Change From Closing Price: LONG
  index, net_price_change_from_closing_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.dissect(buffer, index, packet, parent)

  -- Last Trade Quantity: LONG
  index, last_trade_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.dissect(buffer, index, packet, parent)

  -- Average Trade Price: LONG
  index, average_trade_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status: SHORT
  index, auction_status = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.dissect(buffer, index, packet, parent)

  -- Initiator Type: SHORT
  index, initiator_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.dissect(buffer, index, packet, parent)

  -- Initiator Price: LONG
  index, initiator_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.dissect(buffer, index, packet, parent)

  -- Initiator Quantity: LONG
  index, initiator_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.dissect(buffer, index, packet, parent)

  -- Auction Price: LONG
  index, auction_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.dissect(buffer, index, packet, parent)

  -- Auction Quantity: LONG
  index, auction_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.dissect(buffer, index, packet, parent)

  -- Array Of: Mbp Information
  for mbp_information_index = 1, 10 do
    index, mbp_information = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.dissect(buffer, index, packet, parent, mbp_information_index)
  end

  -- Bb Total Buy Flag: SHORT
  index, bb_total_buy_flag = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.dissect(buffer, index, packet, parent)

  -- Bb Total Sell Flag: SHORT
  index, bb_total_sell_flag = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.dissect(buffer, index, packet, parent)

  -- Total Buy Quantity: LONG LONG
  index, total_buy_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.dissect(buffer, index, packet, parent)

  -- Total Sell Quantity: LONG LONG
  index, total_sell_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.dissect(buffer, index, packet, parent)

  -- Mbp Indicator: Struct of 5 fields
  index, mbp_indicator = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_indicator.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.dissect(buffer, index, packet, parent)

  -- Indicative Close Price: LONG
  index, indicative_close_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.indicative_close_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Interactive Only Mbp Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_only_mbp_data.dissect = function(buffer, offset, packet, parent, interactive_only_mbp_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interactive_only_mbp_data, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_only_mbp_data.fields(buffer, offset, packet, parent, interactive_only_mbp_data_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_only_mbp_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_only_mbp_data.fields(buffer, offset, packet, parent, interactive_only_mbp_data_index)
  end
end

-----------------------------------------------------------------------
-- Only Market By Price Message: Carries the best buy and sell prices of a security without the
-- order level detail

nseindia_nseegr_broadcast_nnfbcast_v1_3.only_market_by_price_message = {}

-- Size: Only Market By Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.only_market_by_price_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.no_of_records.size + 
  2 * nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_only_mbp_data.size

-- Display: Only Market By Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.only_market_by_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Only Market By Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.only_market_by_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Records: SHORT
  index, no_of_records = nseindia_nseegr_broadcast_nnfbcast_v1_3.no_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Interactive Only Mbp Data
  for interactive_only_mbp_data_index = 1, 2 do
    index, interactive_only_mbp_data = nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_only_mbp_data.dissect(buffer, index, packet, parent, interactive_only_mbp_data_index)
  end

  return index
end

-- Dissect: Only Market By Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.only_market_by_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.only_market_by_price_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.only_market_by_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.only_market_by_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.only_market_by_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Mbo Mbp Terms: Order terms carried with a market by order record

nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms = {}

-- Size: St Mbo Mbp Terms
nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.size = 2

-- Parse: St Mbo Mbp Terms
nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.parse = TvbRange.uint

-- Display: St Mbo Mbp Terms
nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.display = function(range, value, packet, parent)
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
nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.bits = function(range, value, packet, parent)

  -- Reserved 114: 14 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_114, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.aon, range, value)

  -- Mf: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mf, range, value)
end

-- Dissect: St Mbo Mbp Terms
nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.size
  local range = buffer(offset, size)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.st_mbo_mbp_terms, range, display)

  if show.structs then
    nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mbo Information

nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_information = {}

-- Size: Mbo Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_information.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.trader_id.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.qty.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.min_fill_qty.size

-- Display: Mbo Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_information.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mbo Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_information.fields = function(buffer, offset, packet, parent, mbo_information_index)
  local index = offset

  -- Implicit Mbo Information Index
  if mbo_information_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbo_information_index, mbo_information_index)
    tree.set_generated(iteration)
  end

  -- Trader Id: LONG
  index, trader_id = nseindia_nseegr_broadcast_nnfbcast_v1_3.trader_id.dissect(buffer, index, packet, parent)

  -- Qty: LONG
  index, qty = nseindia_nseegr_broadcast_nnfbcast_v1_3.qty.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nseindia_nseegr_broadcast_nnfbcast_v1_3.price.dissect(buffer, index, packet, parent)

  -- St Mbo Mbp Terms: Struct of 3 fields
  index, st_mbo_mbp_terms = nseindia_nseegr_broadcast_nnfbcast_v1_3.st_mbo_mbp_terms.dissect(buffer, index, packet, parent)

  -- Min Fill Qty: LONG
  index, min_fill_qty = nseindia_nseegr_broadcast_nnfbcast_v1_3.min_fill_qty.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mbo Information
nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_information.dissect = function(buffer, offset, packet, parent, mbo_information_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.mbo_information, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_information.fields(buffer, offset, packet, parent, mbo_information_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_information.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_information.fields(buffer, offset, packet, parent, mbo_information_index)
  end
end

-----------------------------------------------------------------------
-- Interactive Mbo Data

nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_mbo_data = {}

-- Size: Interactive Mbo Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_mbo_data.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.token.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.size + 
  10 * nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_information.size

-- Display: Interactive Mbo Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_mbo_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Interactive Mbo Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_mbo_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nseindia_nseegr_broadcast_nnfbcast_v1_3.token.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_type.dissect(buffer, index, packet, parent)

  -- Trading Status: SHORT
  index, trading_status = nseindia_nseegr_broadcast_nnfbcast_v1_3.trading_status.dissect(buffer, index, packet, parent)

  -- Volume Traded Today: LONG LONG
  index, volume_traded_today = nseindia_nseegr_broadcast_nnfbcast_v1_3.volume_traded_today.dissect(buffer, index, packet, parent)

  -- Last Traded Price: LONG
  index, last_traded_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_traded_price.dissect(buffer, index, packet, parent)

  -- Net Change Indicator: CHAR
  index, net_change_indicator = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_change_indicator.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.filler.size
  end

  -- Net Price Change From Closing Price: LONG
  index, net_price_change_from_closing_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_price_change_from_closing_price.dissect(buffer, index, packet, parent)

  -- Last Trade Quantity: LONG
  index, last_trade_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_quantity.dissect(buffer, index, packet, parent)

  -- Last Trade Time: LONG
  index, last_trade_time = nseindia_nseegr_broadcast_nnfbcast_v1_3.last_trade_time.dissect(buffer, index, packet, parent)

  -- Average Trade Price: LONG
  index, average_trade_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.average_trade_price.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status: SHORT
  index, auction_status = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.dissect(buffer, index, packet, parent)

  -- Initiator Type: SHORT
  index, initiator_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.dissect(buffer, index, packet, parent)

  -- Initiator Price: LONG
  index, initiator_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_price.dissect(buffer, index, packet, parent)

  -- Initiator Quantity: LONG
  index, initiator_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_quantity.dissect(buffer, index, packet, parent)

  -- Auction Price: LONG
  index, auction_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.dissect(buffer, index, packet, parent)

  -- Auction Quantity: LONG
  index, auction_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_quantity.dissect(buffer, index, packet, parent)

  -- Array Of: Mbo Information
  for mbo_information_index = 1, 10 do
    index, mbo_information = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_information.dissect(buffer, index, packet, parent, mbo_information_index)
  end

  return index
end

-- Dissect: Interactive Mbo Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_mbo_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interactive_mbo_data, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_mbo_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_mbo_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_mbo_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market By Order And Market By Price Message: Carries the best buy orders and the best sell orders
-- of a security

nseindia_nseegr_broadcast_nnfbcast_v1_3.market_by_order_and_market_by_price_message = {}

-- Size: Market By Order And Market By Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_by_order_and_market_by_price_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_mbo_data.size + 
  10 * nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.size

-- Display: Market By Order And Market By Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_by_order_and_market_by_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market By Order And Market By Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_by_order_and_market_by_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Interactive Mbo Data: Struct of 19 fields
  index, interactive_mbo_data = nseindia_nseegr_broadcast_nnfbcast_v1_3.interactive_mbo_data.dissect(buffer, index, packet, parent)

  -- Array Of: Mbp Information
  for mbp_information_index = 1, 10 do
    index, mbp_information = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbp_information.dissect(buffer, index, packet, parent, mbp_information_index)
  end

  -- Bb Total Buy Flag: SHORT
  index, bb_total_buy_flag = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_buy_flag.dissect(buffer, index, packet, parent)

  -- Bb Total Sell Flag: SHORT
  index, bb_total_sell_flag = nseindia_nseegr_broadcast_nnfbcast_v1_3.bb_total_sell_flag.dissect(buffer, index, packet, parent)

  -- Total Buy Quantity: LONG LONG
  index, total_buy_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_quantity.dissect(buffer, index, packet, parent)

  -- Total Sell Quantity: LONG LONG
  index, total_sell_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_quantity.dissect(buffer, index, packet, parent)

  -- Mbo Mbp Indicator: Struct of 5 fields
  index, mbo_mbp_indicator = nseindia_nseegr_broadcast_nnfbcast_v1_3.mbo_mbp_indicator.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_price.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.low_price.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.size
  end

  return index
end

-- Dissect: Market By Order And Market By Price Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_by_order_and_market_by_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_by_order_and_market_by_price_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_by_order_and_market_by_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_by_order_and_market_by_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.market_by_order_and_market_by_price_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Status Change Action Message: Carries a security level trading or market status change

nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol_status_change_action_message = {}

-- Size: Symbol Status Change Action Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol_status_change_action_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.size

-- Display: Symbol Status Change Action Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol_status_change_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Status Change Action Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol_status_change_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.size
  end

  -- Action Code Short: SHORT
  index, action_code_short = nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Symbol Status Change Action Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol_status_change_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.symbol_status_change_action_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol_status_change_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol_status_change_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol_status_change_action_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broadcast Destination: Destination the broadcast is intended for

nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination = {}

-- Size: Broadcast Destination
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.size = 2

-- Parse: Broadcast Destination
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.parse = TvbRange.uint

-- Display: Broadcast Destination
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Trader Ws flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Trader Ws"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Broadcast Destination
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.bits = function(range, value, packet, parent)

  -- Reserved 115: 15 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_115, range, value)

  -- Trader Ws: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.trader_ws, range, value)
end

-- Dissect: Broadcast Destination
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.size
  local range = buffer(offset, size)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broadcast_destination, range, display)

  if show.structs then
    nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Closing End Message: Sent when the closing session is closed.

nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_end_message = {}

-- Size: Closing End Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_end_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.size

-- Display: Closing End Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_end_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Closing End Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_end_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Closing End Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_end_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.closing_end_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_end_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_end_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_end_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Closing Start Message: Sent when the closing session is opened.

nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_start_message = {}

-- Size: Closing Start Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_start_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.size

-- Display: Closing Start Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_start_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Closing Start Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_start_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Closing Start Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_start_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.closing_start_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_start_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_start_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_start_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Close Message: Sent when the market is closed.

nseindia_nseegr_broadcast_nnfbcast_v1_3.market_close_message = {}

-- Size: Market Close Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_close_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.size

-- Display: Market Close Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_close_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Close Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_close_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Close Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_close_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_close_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_close_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_close_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.market_close_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Market Open Message: Sent when the market is opened.

nseindia_nseegr_broadcast_nnfbcast_v1_3.market_open_message = {}

-- Size: Market Open Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_open_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.size

-- Display: Market Open Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Open Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Open Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.market_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.market_open_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.market_open_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Normal Market Preopen Ended Message: Sent when the preopen period ends.

nseindia_nseegr_broadcast_nnfbcast_v1_3.normal_market_preopen_ended_message = {}

-- Size: Normal Market Preopen Ended Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.normal_market_preopen_ended_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.size

-- Display: Normal Market Preopen Ended Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.normal_market_preopen_ended_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Normal Market Preopen Ended Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.normal_market_preopen_ended_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Normal Market Preopen Ended Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.normal_market_preopen_ended_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.normal_market_preopen_ended_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.normal_market_preopen_ended_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.normal_market_preopen_ended_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.normal_market_preopen_ended_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Preopen Shutdown Message: Sent when the market is preopened.

nseindia_nseegr_broadcast_nnfbcast_v1_3.preopen_shutdown_message = {}

-- Size: Preopen Shutdown Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.preopen_shutdown_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.size

-- Display: Preopen Shutdown Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.preopen_shutdown_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Preopen Shutdown Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.preopen_shutdown_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_type.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Preopen Shutdown Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.preopen_shutdown_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.preopen_shutdown_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.preopen_shutdown_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.preopen_shutdown_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.preopen_shutdown_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Auction Status Change Message: Sent when the status of an auction changes

nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_change_message = {}

-- Size: Auction Status Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_change_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_char.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.size

-- Display: Auction Status Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Status Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status Char: CHAR
  index, auction_status_char = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_char.dissect(buffer, index, packet, parent)

  -- Action Code: CHAR
  index, action_code = nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code.dissect(buffer, index, packet, parent)

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Status Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_status_change_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- St Auction Inq Info: ST_AUCTION_INQ_INFO

nseindia_nseegr_broadcast_nnfbcast_v1_3.st_auction_inq_info = {}

-- Size: St Auction Inq Info
nseindia_nseegr_broadcast_nnfbcast_v1_3.st_auction_inq_info.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.token.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_qty.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_qty.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_qty.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_period.size

-- Display: St Auction Inq Info
nseindia_nseegr_broadcast_nnfbcast_v1_3.st_auction_inq_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Auction Inq Info
nseindia_nseegr_broadcast_nnfbcast_v1_3.st_auction_inq_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nseindia_nseegr_broadcast_nnfbcast_v1_3.token.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status: SHORT
  index, auction_status = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status.dissect(buffer, index, packet, parent)

  -- Initiator Type: SHORT
  index, initiator_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.initiator_type.dissect(buffer, index, packet, parent)

  -- Total Buy Qty: LONG
  index, total_buy_qty = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_buy_qty.dissect(buffer, index, packet, parent)

  -- Best Buy Price: LONG
  index, best_buy_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.best_buy_price.dissect(buffer, index, packet, parent)

  -- Total Sell Qty: LONG
  index, total_sell_qty = nseindia_nseegr_broadcast_nnfbcast_v1_3.total_sell_qty.dissect(buffer, index, packet, parent)

  -- Best Sell Price: LONG
  index, best_sell_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.best_sell_price.dissect(buffer, index, packet, parent)

  -- Auction Price: LONG
  index, auction_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_price.dissect(buffer, index, packet, parent)

  -- Auction Qty: LONG
  index, auction_qty = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_qty.dissect(buffer, index, packet, parent)

  -- Settlement Period: SHORT
  index, settlement_period = nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_period.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Auction Inq Info
nseindia_nseegr_broadcast_nnfbcast_v1_3.st_auction_inq_info.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.st_auction_inq_info, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.st_auction_inq_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.st_auction_inq_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.st_auction_inq_info.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Auction Inquiry Message: Sent whenever there is any auction related activity, including a change
-- in the auction market by order

nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_inquiry_message = {}

-- Size: Auction Inquiry Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_inquiry_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.st_auction_inq_info.size

-- Display: Auction Inquiry Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_inquiry_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Inquiry Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_inquiry_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- St Auction Inq Info: Struct of 11 fields
  index, st_auction_inq_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.st_auction_inq_info.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Inquiry Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_inquiry_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.auction_inquiry_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_inquiry_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_inquiry_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_inquiry_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broker Reactivated Message: Sent when a broker is reactivated after being deactivated

nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_reactivated_message = {}

-- Size: Broker Reactivated Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_reactivated_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_code.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.counter_broker_code.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.final.size

-- Display: Broker Reactivated Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_reactivated_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broker Reactivated Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_reactivated_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Code: CHAR
  index, broker_code = nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_code.dissect(buffer, index, packet, parent)

  -- Counter Broker Code: CHAR
  index, counter_broker_code = nseindia_nseegr_broadcast_nnfbcast_v1_3.counter_broker_code.dissect(buffer, index, packet, parent)

  -- Warning Type: SHORT
  index, warning_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Trade Number: LONG
  index, trade_number = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Price: LONG
  index, trade_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: LONG
  index, trade_volume = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.dissect(buffer, index, packet, parent)

  -- Final: CHAR
  index, final = nseindia_nseegr_broadcast_nnfbcast_v1_3.final.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broker Reactivated Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_reactivated_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broker_reactivated_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_reactivated_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_reactivated_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_reactivated_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Turnover Exceeded Message: Sent when a broker turnover is about to exceed or has already exceeded
-- the limit, deactivating the broker

nseindia_nseegr_broadcast_nnfbcast_v1_3.turnover_exceeded_message = {}

-- Size: Turnover Exceeded Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.turnover_exceeded_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_code.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.counter_broker_code.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.final.size

-- Display: Turnover Exceeded Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.turnover_exceeded_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Turnover Exceeded Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.turnover_exceeded_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Code: CHAR
  index, broker_code = nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_code.dissect(buffer, index, packet, parent)

  -- Counter Broker Code: CHAR
  index, counter_broker_code = nseindia_nseegr_broadcast_nnfbcast_v1_3.counter_broker_code.dissect(buffer, index, packet, parent)

  -- Warning Type: SHORT
  index, warning_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.warning_type.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Trade Number: LONG
  index, trade_number = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_number.dissect(buffer, index, packet, parent)

  -- Trade Price: LONG
  index, trade_price = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_price.dissect(buffer, index, packet, parent)

  -- Trade Volume: LONG
  index, trade_volume = nseindia_nseegr_broadcast_nnfbcast_v1_3.trade_volume.dissect(buffer, index, packet, parent)

  -- Final: CHAR
  index, final = nseindia_nseegr_broadcast_nnfbcast_v1_3.final.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Turnover Exceeded Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.turnover_exceeded_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.turnover_exceeded_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.turnover_exceeded_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.turnover_exceeded_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.turnover_exceeded_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Status Per Market

nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_per_market = {}

-- Size: Security Status Per Market
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_per_market.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.status.size

-- Display: Security Status Per Market
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_per_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Per Market
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_per_market.fields = function(buffer, offset, packet, parent, security_status_per_market_index)
  local index = offset

  -- Implicit Security Status Per Market Index
  if security_status_per_market_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_status_per_market_index, security_status_per_market_index)
    tree.set_generated(iteration)
  end

  -- Status: SHORT
  index, status = nseindia_nseegr_broadcast_nnfbcast_v1_3.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Per Market
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_per_market.dissect = function(buffer, offset, packet, parent, security_status_per_market_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_status_per_market, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_per_market.fields(buffer, offset, packet, parent, security_status_per_market_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_per_market.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_per_market.fields(buffer, offset, packet, parent, security_status_per_market_index)
  end
end

-----------------------------------------------------------------------
-- Token And Eligibility

nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility = {}

-- Size: Token And Eligibility
nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.token.size + 
  6 * nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_per_market.size

-- Display: Token And Eligibility
nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Token And Eligibility
nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.fields = function(buffer, offset, packet, parent, token_and_eligibility_index)
  local index = offset

  -- Implicit Token And Eligibility Index
  if token_and_eligibility_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.token_and_eligibility_index, token_and_eligibility_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nseindia_nseegr_broadcast_nnfbcast_v1_3.token.dissect(buffer, index, packet, parent)

  -- Array Of: Security Status Per Market
  for security_status_per_market_index = 1, 6 do
    index, security_status_per_market = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_per_market.dissect(buffer, index, packet, parent, security_status_per_market_index)
  end

  return index
end

-- Dissect: Token And Eligibility
nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.dissect = function(buffer, offset, packet, parent, token_and_eligibility_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.token_and_eligibility, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
  end
end

-----------------------------------------------------------------------
-- Security Status Change Preopen Message: Sent whenever the status of any security changes during
-- the preopen session

nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_preopen_message = {}

-- Size: Security Status Change Preopen Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_preopen_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.size + 
  25 * nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.size

-- Display: Security Status Change Preopen Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_preopen_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Change Preopen Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_preopen_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Token And Eligibility
  for token_and_eligibility_index = 1, 25 do
    index, token_and_eligibility = nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.dissect(buffer, index, packet, parent, token_and_eligibility_index)
  end

  return index
end

-- Dissect: Security Status Change Preopen Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_preopen_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_status_change_preopen_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_preopen_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_preopen_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_preopen_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Security Status Change Message: Sent whenever the status of any security changes

nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_message = {}

-- Size: Security Status Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.size + 
  25 * nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.size

-- Display: Security Status Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Token And Eligibility
  for token_and_eligibility_index = 1, 25 do
    index, token_and_eligibility = nseindia_nseegr_broadcast_nnfbcast_v1_3.token_and_eligibility.dissect(buffer, index, packet, parent, token_and_eligibility_index)
  end

  return index
end

-- Dissect: Security Status Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_status_change_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Participant Master Change Message: Sent whenever there is any participant change

nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_master_change_message = {}

-- Size: Participant Master Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_master_change_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_id.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_name.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_update_date_time.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.size

-- Display: Participant Master Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant Master Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: CHAR
  index, participant_id = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Name: CHAR
  index, participant_name = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_name.dissect(buffer, index, packet, parent)

  -- Participant Status: CHAR
  index, participant_status = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_status.dissect(buffer, index, packet, parent)

  -- Participant Update Date Time: LONG
  index, participant_update_date_time = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_update_date_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.size
  end

  return index
end

-- Dissect: Participant Master Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participant_master_change_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_master_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Purpose: Corporate action the security update carries

nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose = {}

-- Size: Purpose
nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.size = 2

-- Parse: Purpose
nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.parse = TvbRange.uint

-- Display: Purpose
nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.display = function(range, value, packet, parent)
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
nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.bits = function(range, value, packet, parent)

  -- Reserved 110: 10 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_110, range, value)

  -- Egm: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.egm, range, value)

  -- Agm: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.agm, range, value)

  -- Interest: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.interest, range, value)

  -- Bonus: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bonus, range, value)

  -- Rights: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.rights, range, value)

  -- Dividend: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.dividend, range, value)
end

-- Dissect: Purpose
nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.size
  local range = buffer(offset, size)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.purpose, range, display)

  if show.structs then
    nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Eligiblity Indicators: Order attributes allowed on this security

nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators = {}

-- Size: Eligiblity Indicators
nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.size = 2

-- Parse: Eligiblity Indicators
nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.parse = TvbRange.uint

-- Display: Eligiblity Indicators
nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Participate In Market Index flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Participate In Market Index"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Eligiblity Indicators
nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.bits = function(range, value, packet, parent)

  -- Reserved 115: 15 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_115, range, value)

  -- Participate In Market Index: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.participate_in_market_index, range, value)
end

-- Dissect: Eligiblity Indicators
nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.size
  local range = buffer(offset, size)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.eligiblity_indicators, range, display)

  if show.structs then
    nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Security Eligibility Flags: Whether the security is eligible in this market

nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags = {}

-- Size: Security Eligibility Flags
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.size = 1

-- Parse: Security Eligibility Flags
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.parse = TvbRange.le_uint

-- Display: Security Eligibility Flags
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Eligibility flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Eligibility"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Eligibility Flags
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.bits = function(range, value, packet, parent)

  -- Reserved 17: 7 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.reserved_17, range, value)

  -- Eligibility: 1 Bit
  tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.eligibility, range, value)
end

-- Dissect: Security Eligibility Flags
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.dissect = function(buffer, offset, packet, parent)
  local size = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.size
  local range = buffer(offset, size)
  local value = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.parse(range)
  local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_eligibility_flags, range, display)

  if show.structs then
    nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Security Eligibility Per Market

nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_per_market = {}

-- Size: Security Eligibility Per Market
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_per_market.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.status.size

-- Display: Security Eligibility Per Market
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_per_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Eligibility Per Market
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_per_market.fields = function(buffer, offset, packet, parent, security_eligibility_per_market_index)
  local index = offset

  -- Implicit Security Eligibility Per Market Index
  if security_eligibility_per_market_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_eligibility_per_market_index, security_eligibility_per_market_index)
    tree.set_generated(iteration)
  end

  -- Security Eligibility Flags: Struct of 2 fields
  index, security_eligibility_flags = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_flags.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.size
  end

  -- Status: SHORT
  index, status = nseindia_nseegr_broadcast_nnfbcast_v1_3.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Eligibility Per Market
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_per_market.dissect = function(buffer, offset, packet, parent, security_eligibility_per_market_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_eligibility_per_market, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_per_market.fields(buffer, offset, packet, parent, security_eligibility_per_market_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_per_market.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_per_market.fields(buffer, offset, packet, parent, security_eligibility_per_market_index)
  end
end

-----------------------------------------------------------------------
-- Security Master Change Message: Sent whenever a parameter of any security is changed

nseindia_nseegr_broadcast_nnfbcast_v1_3.security_master_change_message = {}

-- Size: Security Master Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_master_change_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.token.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.issued_capital.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.freeze_percent.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.credit_rating.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.size + 
  6 * nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_per_market.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.surv_ind.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_start_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.interest_payment_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_maturity_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.board_lot_quantity.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.name.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.listing_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.expulsion_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.re_admission_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.record_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.expiry_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_start_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_end_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_start_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_end_date.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.local_update_date_time.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.remark.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.face_value.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.isin_number.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.size

-- Display: Security Master Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Master Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nseindia_nseegr_broadcast_nnfbcast_v1_3.token.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nseindia_nseegr_broadcast_nnfbcast_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Instrument Type: SHORT
  index, instrument_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.instrument_type.dissect(buffer, index, packet, parent)

  -- Permitted To Trade: SHORT
  index, permitted_to_trade = nseindia_nseegr_broadcast_nnfbcast_v1_3.permitted_to_trade.dissect(buffer, index, packet, parent)

  -- Issued Capital: DOUBLE
  index, issued_capital = nseindia_nseegr_broadcast_nnfbcast_v1_3.issued_capital.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.settlement_type.dissect(buffer, index, packet, parent)

  -- Freeze Percent: SHORT
  index, freeze_percent = nseindia_nseegr_broadcast_nnfbcast_v1_3.freeze_percent.dissect(buffer, index, packet, parent)

  -- Credit Rating: CHAR
  index, credit_rating = nseindia_nseegr_broadcast_nnfbcast_v1_3.credit_rating.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_1.size
  end

  -- Array Of: Security Eligibility Per Market
  for security_eligibility_per_market_index = 1, 6 do
    index, security_eligibility_per_market = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_eligibility_per_market.dissect(buffer, index, packet, parent, security_eligibility_per_market_index)
  end

  -- Surv Ind: SHORT
  index, surv_ind = nseindia_nseegr_broadcast_nnfbcast_v1_3.surv_ind.dissect(buffer, index, packet, parent)

  -- Issue Start Date: LONG
  index, issue_start_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_start_date.dissect(buffer, index, packet, parent)

  -- Interest Payment Date: LONG
  index, interest_payment_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.interest_payment_date.dissect(buffer, index, packet, parent)

  -- Issue Maturity Date: LONG
  index, issue_maturity_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.issue_maturity_date.dissect(buffer, index, packet, parent)

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nseindia_nseegr_broadcast_nnfbcast_v1_3.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nseindia_nseegr_broadcast_nnfbcast_v1_3.tick_size.dissect(buffer, index, packet, parent)

  -- Name: CHAR
  index, name = nseindia_nseegr_broadcast_nnfbcast_v1_3.name.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_1.size
  end

  -- Listing Date: LONG
  index, listing_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.listing_date.dissect(buffer, index, packet, parent)

  -- Expulsion Date: LONG
  index, expulsion_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.expulsion_date.dissect(buffer, index, packet, parent)

  -- Re Admission Date: LONG
  index, re_admission_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.re_admission_date.dissect(buffer, index, packet, parent)

  -- Record Date: LONG
  index, record_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.record_date.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.expiry_date.dissect(buffer, index, packet, parent)

  -- No Delivery Start Date: LONG
  index, no_delivery_start_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_start_date.dissect(buffer, index, packet, parent)

  -- No Delivery End Date: LONG
  index, no_delivery_end_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.no_delivery_end_date.dissect(buffer, index, packet, parent)

  -- Eligiblity Indicators: Struct of 2 fields
  index, eligiblity_indicators = nseindia_nseegr_broadcast_nnfbcast_v1_3.eligiblity_indicators.dissect(buffer, index, packet, parent)

  -- Book Closure Start Date: LONG
  index, book_closure_start_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_start_date.dissect(buffer, index, packet, parent)

  -- Book Closure End Date: LONG
  index, book_closure_end_date = nseindia_nseegr_broadcast_nnfbcast_v1_3.book_closure_end_date.dissect(buffer, index, packet, parent)

  -- Purpose: Struct of 7 fields
  index, purpose = nseindia_nseegr_broadcast_nnfbcast_v1_3.purpose.dissect(buffer, index, packet, parent)

  -- Local Update Date Time: LONG
  index, local_update_date_time = nseindia_nseegr_broadcast_nnfbcast_v1_3.local_update_date_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nseindia_nseegr_broadcast_nnfbcast_v1_3.delete_flag.dissect(buffer, index, packet, parent)

  -- Remark: CHAR
  index, remark = nseindia_nseegr_broadcast_nnfbcast_v1_3.remark.dissect(buffer, index, packet, parent)

  -- Face Value: LONG
  index, face_value = nseindia_nseegr_broadcast_nnfbcast_v1_3.face_value.dissect(buffer, index, packet, parent)

  -- Isin Number: CHAR
  index, isin_number = nseindia_nseegr_broadcast_nnfbcast_v1_3.isin_number.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.size
  end

  -- Second Reserved 4: CHAR
  if show.padding then
    index, second_reserved_4 = nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.second_reserved_4.size
  end

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.size
  end

  return index
end

-- Dissect: Security Master Change Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.security_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.security_master_change_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_master_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.security_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broadcast Journal Vct Message: Carries a general message broadcast to the trading terminals

nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_journal_vct_message = {}

-- Size: Broadcast Journal Vct Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_journal_vct_message.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.branch_number.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_number.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.size

-- Display: Broadcast Journal Vct Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_journal_vct_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broadcast Journal Vct Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_journal_vct_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Branch Number: SHORT
  index, branch_number = nseindia_nseegr_broadcast_nnfbcast_v1_3.branch_number.dissect(buffer, index, packet, parent)

  -- Broker Number: CHAR
  index, broker_number = nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_number.dissect(buffer, index, packet, parent)

  -- Action Code: CHAR
  index, action_code = nseindia_nseegr_broadcast_nnfbcast_v1_3.action_code.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_4.size
  end

  -- Broadcast Destination: Struct of 2 fields
  index, broadcast_destination = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_destination.dissect(buffer, index, packet, parent)

  -- Broadcast Message Length: SHORT
  index, broadcast_message_length = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message_length.dissect(buffer, index, packet, parent)

  -- Broadcast Message: CHAR
  index, broadcast_message = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broadcast Journal Vct Message
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_journal_vct_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broadcast_journal_vct_message, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_journal_vct_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_journal_vct_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_journal_vct_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message Payload: Branch

nseindia_nseegr_broadcast_nnfbcast_v1_3.message_payload = {}

-- Dispatch: Message Payload
nseindia_nseegr_broadcast_nnfbcast_v1_3.message_payload.dispatch = {
  [6501] = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_journal_vct_message.dissect,
  [18720] = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_master_change_message.dissect,
  [7306] = nseindia_nseegr_broadcast_nnfbcast_v1_3.participant_master_change_message.dissect,
  [18130] = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_message.dissect,
  [18707] = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_status_change_preopen_message.dissect,
  [9010] = nseindia_nseegr_broadcast_nnfbcast_v1_3.turnover_exceeded_message.dissect,
  [9011] = nseindia_nseegr_broadcast_nnfbcast_v1_3.broker_reactivated_message.dissect,
  [18700] = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_inquiry_message.dissect,
  [6581] = nseindia_nseegr_broadcast_nnfbcast_v1_3.auction_status_change_message.dissect,
  [6531] = nseindia_nseegr_broadcast_nnfbcast_v1_3.preopen_shutdown_message.dissect,
  [6571] = nseindia_nseegr_broadcast_nnfbcast_v1_3.normal_market_preopen_ended_message.dissect,
  [6511] = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_open_message.dissect,
  [6521] = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_close_message.dissect,
  [6583] = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_start_message.dissect,
  [6584] = nseindia_nseegr_broadcast_nnfbcast_v1_3.closing_end_message.dissect,
  [7764] = nseindia_nseegr_broadcast_nnfbcast_v1_3.symbol_status_change_action_message.dissect,
  [7200] = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_by_order_and_market_by_price_message.dissect,
  [7208] = nseindia_nseegr_broadcast_nnfbcast_v1_3.only_market_by_price_message.dissect,
  [7201] = nseindia_nseegr_broadcast_nnfbcast_v1_3.market_watch_round_robin_message.dissect,
  [6013] = nseindia_nseegr_broadcast_nnfbcast_v1_3.security_open_price_message.dissect,
  [6541] = nseindia_nseegr_broadcast_nnfbcast_v1_3.circuit_check_message.dissect,
}

-- Dissect: Message Payload
nseindia_nseegr_broadcast_nnfbcast_v1_3.message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nseindia_nseegr_broadcast_nnfbcast_v1_3.message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Bcast Header: BCAST_HEADER

nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_header = {}

-- Size: Bcast Header
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_header.size =
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.log_time.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.alpha_char.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.error_code.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.bc_seq_no.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.time_stamp_2.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2.size + 
  nseindia_nseegr_broadcast_nnfbcast_v1_3.message_length.size

-- Display: Bcast Header
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bcast Header
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 0: CHAR
  if show.padding then
    index, reserved_0 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_0.size
  end

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_2.size
  end

  -- Log Time: LONG
  index, log_time = nseindia_nseegr_broadcast_nnfbcast_v1_3.log_time.dissect(buffer, index, packet, parent)

  -- Alpha Char: CHAR
  index, alpha_char = nseindia_nseegr_broadcast_nnfbcast_v1_3.alpha_char.dissect(buffer, index, packet, parent)

  -- Transaction Code: SHORT
  index, transaction_code = nseindia_nseegr_broadcast_nnfbcast_v1_3.transaction_code.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nseindia_nseegr_broadcast_nnfbcast_v1_3.error_code.dissect(buffer, index, packet, parent)

  -- Bc Seq No: LONG
  index, bc_seq_no = nseindia_nseegr_broadcast_nnfbcast_v1_3.bc_seq_no.dissect(buffer, index, packet, parent)

  -- Reserved 18: CHAR
  if show.padding then
    index, reserved_18 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_18.size
  end

  -- Reserved 19: CHAR
  if show.padding then
    index, reserved_19 = nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.reserved_19.size
  end

  -- Time Stamp 2: CHAR
  index, time_stamp_2 = nseindia_nseegr_broadcast_nnfbcast_v1_3.time_stamp_2.dissect(buffer, index, packet, parent)

  -- Filler 2: BYTE
  if show.padding then
    index, filler_2 = nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.filler_2.size
  end

  -- Message Length: SHORT
  index, message_length = nseindia_nseegr_broadcast_nnfbcast_v1_3.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bcast Header
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bcast_header, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Broadcast Data: Broadcast data, inflated first when it arrives compressed

nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_data = {}

-- Calculate size of: Broadcast Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_data.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_market_type.size

  index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved.size

  index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_header.size

  -- Calculate runtime size of Message Payload field
  local message_payload_offset = offset + index
  local message_payload_type = buffer(message_payload_offset - 30, 2):int()
  index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.message_payload.size(buffer, message_payload_offset, message_payload_type)

  return index
end

-- Display: Broadcast Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broadcast Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Bcast Market Type: CHAR
  index, bcast_market_type = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_market_type.dissect(buffer, index, packet, parent)

  -- Bcast Reserved: CHAR
  if show.padding then
    index, bcast_reserved = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved.dissect(buffer, index, packet, parent)
  else
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_reserved.size
  end

  -- Bcast Header: Struct of 12 fields
  index, bcast_header = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 30, 2):int()

  -- Message Payload: Runtime Type with 21 branches
  index = nseindia_nseegr_broadcast_nnfbcast_v1_3.message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Broadcast Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.broadcast_data, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packed Packet: One sequentially packed broadcast packet

nseindia_nseegr_broadcast_nnfbcast_v1_3.packed_packet = {}

-- Calculate size of: Packed Packet
nseindia_nseegr_broadcast_nnfbcast_v1_3.packed_packet.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.compression_length.size

  index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_data.size(buffer, offset + index)

  return index
end

-- Display: Packed Packet
nseindia_nseegr_broadcast_nnfbcast_v1_3.packed_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packed Packet
nseindia_nseegr_broadcast_nnfbcast_v1_3.packed_packet.fields = function(buffer, offset, packet, parent, packed_packet_index)
  local index = offset

  -- Implicit Packed Packet Index
  if packed_packet_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.packed_packet_index, packed_packet_index)
    tree.set_generated(iteration)
  end

  -- Compression Length: SHORT
  index, compression_length = nseindia_nseegr_broadcast_nnfbcast_v1_3.compression_length.dissect(buffer, index, packet, parent)

  local broadcast_data_conversion = compression_length > 0

  local broadcast_data_source_buffer = buffer
  local broadcast_data_source_index = index
  if broadcast_data_conversion then
    local compressed = buffer(index, buffer:len() - index):bytes()
    buffer = lzo1z_decompress(compressed, 16384):tvb("Decompressed")
    index = 0
  end

  -- Broadcast Data: Struct of 4 fields
  index, broadcast_data = nseindia_nseegr_broadcast_nnfbcast_v1_3.broadcast_data.dissect(buffer, index, packet, parent)

  -- Resume the original buffer after the converted Broadcast Data
  if broadcast_data_conversion then
    buffer = broadcast_data_source_buffer
    index = broadcast_data_source_buffer:len()
  end

  return index
end

-- Dissect: Packed Packet
nseindia_nseegr_broadcast_nnfbcast_v1_3.packed_packet.dissect = function(buffer, offset, packet, parent, packed_packet_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.packed_packet, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.packed_packet.fields(buffer, offset, packet, parent, packed_packet_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.packed_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.packed_packet.fields(buffer, offset, packet, parent, packed_packet_index)
  end
end

-----------------------------------------------------------------------
-- Bcast Pack Data: BcastPackData sequential packing envelope

nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_pack_data = {}

-- Calculate size of: Bcast Pack Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_pack_data.size = function(buffer, offset)
  local index = 0

  index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.net_id.size

  index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets.size

  -- Calculate field size from count
  local packed_packet_count = buffer(offset + index - 2, 2):int()
  for i = 1, packed_packet_count do
    index = index + nseindia_nseegr_broadcast_nnfbcast_v1_3.packed_packet.size(buffer, offset + index)
  end
  return index
end

-- Display: Bcast Pack Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_pack_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bcast Pack Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_pack_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Net Id: CHAR
  index, net_id = nseindia_nseegr_broadcast_nnfbcast_v1_3.net_id.dissect(buffer, index, packet, parent)

  -- Number Of Packets: SHORT
  index, number_of_packets = nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets.dissect(buffer, index, packet, parent)

  -- Repeating: Packed Packet
  for packed_packet_index = 1, number_of_packets do
    index, packed_packet = nseindia_nseegr_broadcast_nnfbcast_v1_3.packed_packet.dissect(buffer, index, packet, parent, packed_packet_index)
  end

  return index
end

-- Dissect: Bcast Pack Data
nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_pack_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.fields.bcast_pack_data, buffer(offset, 0))
    local index = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_pack_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_pack_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_pack_data.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Packet: NnfBcast Udp datagram

nseindia_nseegr_broadcast_nnfbcast_v1_3.packet = {}

-- Verify required size of Udp packet
nseindia_nseegr_broadcast_nnfbcast_v1_3.packet.requiredsize = function(buffer)
  return buffer:len() >= nseindia_nseegr_broadcast_nnfbcast_v1_3.net_id.size + nseindia_nseegr_broadcast_nnfbcast_v1_3.number_of_packets.size
end

-- Dissect Packet
nseindia_nseegr_broadcast_nnfbcast_v1_3.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Bcast Pack Data: Struct of 3 fields
  index, bcast_pack_data = nseindia_nseegr_broadcast_nnfbcast_v1_3.bcast_pack_data.dissect(buffer, index, packet, parent)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.init()
end

-- Dissector for NseIndia NseEgr Broadcast NnfBcast 1.3
function omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nseindia_nseegr_broadcast_nnfbcast_v1_3, buffer(), omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.description, "("..buffer:len().." Bytes)")
  return nseindia_nseegr_broadcast_nnfbcast_v1_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Packet: would its message dispatch accept this frame?
nseindia_nseegr_broadcast_nnfbcast_v1_3.packet.fingerprint = function(buffer)
  if buffer:len() < 26 then
    return false
  end

  local transaction_code = buffer(24, 2):int()

  -- Broadcast Journal Vct Message
  if transaction_code == 6501 then
    return true
  end

  -- Security Master Change Message
  if transaction_code == 18720 then
    return true
  end

  -- Participant Master Change Message
  if transaction_code == 7306 then
    return true
  end

  -- Security Status Change Message
  if transaction_code == 18130 then
    return true
  end

  -- Security Status Change Preopen Message
  if transaction_code == 18707 then
    return true
  end

  -- Turnover Exceeded Message
  if transaction_code == 9010 then
    return true
  end

  -- Broker Reactivated Message
  if transaction_code == 9011 then
    return true
  end

  -- Auction Inquiry Message
  if transaction_code == 18700 then
    return true
  end

  -- Auction Status Change Message
  if transaction_code == 6581 then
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

  -- Market Open Message
  if transaction_code == 6511 then
    return true
  end

  -- Market Close Message
  if transaction_code == 6521 then
    return true
  end

  -- Closing Start Message
  if transaction_code == 6583 then
    return true
  end

  -- Closing End Message
  if transaction_code == 6584 then
    return true
  end

  -- Symbol Status Change Action Message
  if transaction_code == 7764 then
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

  -- Market Watch Round Robin Message
  if transaction_code == 7201 then
    return true
  end

  -- Security Open Price Message
  if transaction_code == 6013 then
    return true
  end

  -- Circuit Check Message
  if transaction_code == 6541 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for NseIndia NseEgr Broadcast NnfBcast 1.3 (Udp)
local function omi_nseindia_nseegr_broadcast_nnfbcast_v1_3_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nseindia_nseegr_broadcast_nnfbcast_v1_3.packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp packet message dispatch
  if not nseindia_nseegr_broadcast_nnfbcast_v1_3.packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nseindia_nseegr_broadcast_nnfbcast_v1_3
  omi_nseindia_nseegr_broadcast_nnfbcast_v1_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for NseIndia NseEgr Broadcast NnfBcast 1.3
omi_nseindia_nseegr_broadcast_nnfbcast_v1_3:register_heuristic("udp", omi_nseindia_nseegr_broadcast_nnfbcast_v1_3_udp_heuristic)

-- Register NseIndia NseEgr Broadcast NnfBcast 1.3 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nseindia_nseegr_broadcast_nnfbcast_v1_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Stock Exchange of India Ltd
--   Version: 1.3
--   Date: Saturday, August 1, 2026
--   Specification: TP_EGR_Trimmed_NNF_PROTOCOL_1.3_20260918174550.pdf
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
