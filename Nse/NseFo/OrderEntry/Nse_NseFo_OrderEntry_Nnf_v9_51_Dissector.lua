-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nse NseFo OrderEntry Nnf 9.51 Protocol
local omi_nse_nsefo_orderentry_nnf_v9_51 = Proto("Omi.Nse.NseFo.OrderEntry.Nnf.v9.51", "Nse NseFo OrderEntry Nnf 9.51")

-- Protocol table
local nse_nsefo_orderentry_nnf_v9_51 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nse NseFo OrderEntry Nnf 9.51 Fields
omi_nse_nsefo_orderentry_nnf_v9_51.fields.account_number = ProtoField.new("Account Number", "nse.nsefo.orderentry.nnf.v9.51.accountnumber", ftypes.STRING, nil, nil, nil, "Account number the order is for")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.account_number_1 = ProtoField.new("Account Number 1", "nse.nsefo.orderentry.nnf.v9.51.accountnumber1", ftypes.STRING, nil, nil, nil, "Account number the order is for")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.action_code = ProtoField.new("Action Code", "nse.nsefo.orderentry.nnf.v9.51.actioncode", ftypes.STRING, nil, nil, nil, "Action code indicating the action taken")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.activity_time_utc = ProtoField.new("Activity Time", "nse.nsefo.orderentry.nnf.v9.51.activitytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the activity occurred")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.activity_time = ProtoField.new("Activity Time", "nse.nsefo.orderentry.nnf.v9.51.activitytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the activity occurred")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.activity_type = ProtoField.new("Activity Type", "nse.nsefo.orderentry.nnf.v9.51.activitytype", ftypes.STRING, nil, nil, nil, "Type of activity being confirmed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.additional_order_flags = ProtoField.new("Additional Order Flags", "nse.nsefo.orderentry.nnf.v9.51.additionalorderflags", ftypes.STRING, nil, nil, nil, "Further terms attached to the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.agm = ProtoField.new("Agm", "nse.nsefo.orderentry.nnf.v9.51.agm", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Annual general meeting")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.algo_id = ProtoField.new("Algo Id", "nse.nsefo.orderentry.nnf.v9.51.algoid", ftypes.INT32, nil, nil, nil, "Identifier of the algorithm that generated the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.alpha_char = ProtoField.new("Alpha Char", "nse.nsefo.orderentry.nnf.v9.51.alphachar", ftypes.STRING, nil, nil, nil, "Alpha characters of the record")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.aon = ProtoField.new("Aon", "nse.nsefo.orderentry.nnf.v9.51.aon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "All or none order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ask_price = ProtoField.new("Ask Price", "nse.nsefo.orderentry.nnf.v9.51.askprice", ftypes.DOUBLE, nil, nil, nil, "Best ask price")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ask_size = ProtoField.new("Ask Size", "nse.nsefo.orderentry.nnf.v9.51.asksize", ftypes.DOUBLE, nil, nil, nil, "Quantity at the best ask")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.asset_instrument = ProtoField.new("Asset Instrument", "nse.nsefo.orderentry.nnf.v9.51.assetinstrument", ftypes.STRING, nil, nil, nil, "Instrument of the underlying asset")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.asset_name = ProtoField.new("Asset Name", "nse.nsefo.orderentry.nnf.v9.51.assetname", ftypes.STRING, nil, nil, nil, "Name of the underlying asset")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.asset_token = ProtoField.new("Asset Token", "nse.nsefo.orderentry.nnf.v9.51.assettoken", ftypes.INT32, nil, nil, nil, "Token of the underlying asset")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ato = ProtoField.new("Ato", "nse.nsefo.orderentry.nnf.v9.51.ato", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "At the open order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.auction_market = ProtoField.new("Auction Market", "nse.nsefo.orderentry.nnf.v9.51.auctionmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Eligible for the auction market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.base_price = ProtoField.new("Base Price", "nse.nsefo.orderentry.nnf.v9.51.baseprice", ftypes.DOUBLE, nil, nil, nil, "Base price of the security")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.batch_2_start_time_utc = ProtoField.new("Batch 2 Start Time", "nse.nsefo.orderentry.nnf.v9.51.batch2starttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start time of the second batch")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.batch_2_start_time = ProtoField.new("Batch 2 Start Time", "nse.nsefo.orderentry.nnf.v9.51.batch2starttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start time of the second batch")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.bcast_index_map_details = ProtoField.new("Bcast Index Map Details", "nse.nsefo.orderentry.nnf.v9.51.bcastindexmapdetails", ftypes.STRING, nil, nil, nil, "BCAST_INDEX_MAP_DETAILS")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.bcast_name = ProtoField.new("Bcast Name", "nse.nsefo.orderentry.nnf.v9.51.bcastname", ftypes.STRING, nil, nil, nil, "Name of the index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.bid_price = ProtoField.new("Bid Price", "nse.nsefo.orderentry.nnf.v9.51.bidprice", ftypes.DOUBLE, nil, nil, nil, "Best bid price")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.bid_size = ProtoField.new("Bid Size", "nse.nsefo.orderentry.nnf.v9.51.bidsize", ftypes.DOUBLE, nil, nil, nil, "Quantity at the best bid")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.board_lot_quantity = ProtoField.new("Board Lot Quantity", "nse.nsefo.orderentry.nnf.v9.51.boardlotquantity", ftypes.INT32, nil, nil, nil, "Regular lot quantity")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.boc = ProtoField.new("Boc", "nse.nsefo.orderentry.nnf.v9.51.boc", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Book or cancel order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.bonus = ProtoField.new("Bonus", "nse.nsefo.orderentry.nnf.v9.51.bonus", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_closure_end_date_utc = ProtoField.new("Book Closure End Date", "nse.nsefo.orderentry.nnf.v9.51.bookclosureenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "End of book closure")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_closure_end_date = ProtoField.new("Book Closure End Date", "nse.nsefo.orderentry.nnf.v9.51.bookclosureenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "End of book closure")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_closure_start_date_utc = ProtoField.new("Book Closure Start Date", "nse.nsefo.orderentry.nnf.v9.51.bookclosurestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start of book closure")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_closure_start_date = ProtoField.new("Book Closure Start Date", "nse.nsefo.orderentry.nnf.v9.51.bookclosurestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start of book closure")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_type = ProtoField.new("Book Type", "nse.nsefo.orderentry.nnf.v9.51.booktype", ftypes.INT16, nil, nil, nil, "Book the order belonged to")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_type_1 = ProtoField.new("Book Type 1", "nse.nsefo.orderentry.nnf.v9.51.booktype1", ftypes.INT16, nil, nil, nil, "Book the first leg belongs to")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.books_merged = ProtoField.new("Books Merged", "nse.nsefo.orderentry.nnf.v9.51.booksmerged", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Whether the books are merged")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.box_id = ProtoField.new("Box Id", "nse.nsefo.orderentry.nnf.v9.51.boxid", ftypes.INT16, nil, nil, nil, "Exchange provided box Id used for this connection")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_buy_value_limit = ProtoField.new("Branch Buy Value Limit", "nse.nsefo.orderentry.nnf.v9.51.branchbuyvaluelimit", ftypes.DOUBLE)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_id = ProtoField.new("Branch Id", "nse.nsefo.orderentry.nnf.v9.51.branchid", ftypes.INT16, nil, nil, nil, "Branch Id of the trading member")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_id_1 = ProtoField.new("Branch Id 1", "nse.nsefo.orderentry.nnf.v9.51.branchid1", ftypes.INT16, nil, nil, nil, "Branch Id of the trading member")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_limits = ProtoField.new("Branch Limits", "nse.nsefo.orderentry.nnf.v9.51.branchlimits", ftypes.STRING, nil, nil, nil, "BRANCH_LIMITS")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_number = ProtoField.new("Branch Number", "nse.nsefo.orderentry.nnf.v9.51.branchnumber", ftypes.INT16, nil, nil, nil, "Branch number of the trader's branch")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_sell_value_limit = ProtoField.new("Branch Sell Value Limit", "nse.nsefo.orderentry.nnf.v9.51.branchsellvaluelimit", ftypes.DOUBLE)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_used_buy_value_limit = ProtoField.new("Branch Used Buy Value Limit", "nse.nsefo.orderentry.nnf.v9.51.branchusedbuyvaluelimit", ftypes.DOUBLE, nil, nil, nil, "Branch buy value limit used")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_used_sell_value_limit = ProtoField.new("Branch Used Sell Value Limit", "nse.nsefo.orderentry.nnf.v9.51.branchusedsellvaluelimit", ftypes.DOUBLE, nil, nil, nil, "Branch sell value limit used")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.broad_cast_message = ProtoField.new("Broad Cast Message", "nse.nsefo.orderentry.nnf.v9.51.broadcastmessage", ftypes.STRING, nil, nil, nil, "Text of the message")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.broad_cast_message_length = ProtoField.new("Broad Cast Message Length", "nse.nsefo.orderentry.nnf.v9.51.broadcastmessagelength", ftypes.INT16, nil, nil, nil, "Length of the message text")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.broker_id = ProtoField.new("Broker Id", "nse.nsefo.orderentry.nnf.v9.51.brokerid", ftypes.STRING, nil, nil, nil, "Trading member Id")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.broker_id_1 = ProtoField.new("Broker Id 1", "nse.nsefo.orderentry.nnf.v9.51.brokerid1", ftypes.STRING, nil, nil, nil, "Trading member Id")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.broker_name = ProtoField.new("Broker Name", "nse.nsefo.orderentry.nnf.v9.51.brokername", ftypes.STRING, nil, nil, nil, "Name of the trading member")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.broker_number = ProtoField.new("Broker Number", "nse.nsefo.orderentry.nnf.v9.51.brokernumber", ftypes.STRING, nil, nil, nil, "Trading member Id")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.broker_status = ProtoField.new("Broker Status", "nse.nsefo.orderentry.nnf.v9.51.brokerstatus", ftypes.STRING, nil, nil, nil, "Status of the trading member")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_account_number = ProtoField.new("Buy Account Number", "nse.nsefo.orderentry.nnf.v9.51.buyaccountnumber", ftypes.STRING, nil, nil, nil, "Account number on the buy side")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_broker_id = ProtoField.new("Buy Broker Id", "nse.nsefo.orderentry.nnf.v9.51.buybrokerid", ftypes.STRING, nil, nil, nil, "Trading member Id on the buy side")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_open_close = ProtoField.new("Buy Open Close", "nse.nsefo.orderentry.nnf.v9.51.buyopenclose", ftypes.STRING, nil, nil, nil, "Whether the buy opens or closes a position")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_pan = ProtoField.new("Buy Pan", "nse.nsefo.orderentry.nnf.v9.51.buypan", ftypes.STRING, nil, nil, nil, "Permanent account number on the buy side")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_sell = ProtoField.new("Buy Sell", "nse.nsefo.orderentry.nnf.v9.51.buysell", ftypes.INT16, nil, nil, nil, "Whether the order is a buy or a sell")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_sell_1 = ProtoField.new("Buy Sell 1", "nse.nsefo.orderentry.nnf.v9.51.buysell1", ftypes.INT16, nil, nil, nil, "Whether the first leg is a buy or a sell")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_sell_2 = ProtoField.new("Buy Sell 2", "nse.nsefo.orderentry.nnf.v9.51.buysell2", ftypes.INT16, nil, nil, nil, "Whether the leg is a buy or a sell")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "nse.nsefo.orderentry.nnf.v9.51.buysellindicator", ftypes.INT16, nil, nil, nil, "Whether the order is a buy or a sell")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.c_ord_filler = ProtoField.new("C Ord Filler", "nse.nsefo.orderentry.nnf.v9.51.cordfiller", ftypes.STRING, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ca_level = ProtoField.new("Ca Level", "nse.nsefo.orderentry.nnf.v9.51.calevel", ftypes.INT16, nil, nil, nil, "Corporate action level")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.calevel_1 = ProtoField.new("Calevel 1", "nse.nsefo.orderentry.nnf.v9.51.calevel1", ftypes.INT16, nil, nil, nil, "Corporate action level of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.calevel_2 = ProtoField.new("Calevel 2", "nse.nsefo.orderentry.nnf.v9.51.calevel2", ftypes.INT16, nil, nil, nil, "Corporate action level of the second leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.changed_name = ProtoField.new("Changed Name", "nse.nsefo.orderentry.nnf.v9.51.changedname", ftypes.STRING, nil, nil, nil, "Actual name of the index broadcast during market hours")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.chg_open_interest = ProtoField.new("Chg Open Interest", "nse.nsefo.orderentry.nnf.v9.51.chgopeninterest", ftypes.INT64, nil, nil, nil, "Change in open interest")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.clearing_status = ProtoField.new("Clearing Status", "nse.nsefo.orderentry.nnf.v9.51.clearingstatus", ftypes.STRING, nil, nil, nil, "Clearing status of the trading member")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.close = ProtoField.new("Close", "nse.nsefo.orderentry.nnf.v9.51.close", ftypes.INT32, nil, nil, nil, "Closing value")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.closeout_flag = ProtoField.new("Closeout Flag", "nse.nsefo.orderentry.nnf.v9.51.closeoutflag", ftypes.STRING, nil, nil, nil, "Whether the broker is in closeout status")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.closing = ProtoField.new("Closing", "nse.nsefo.orderentry.nnf.v9.51.closing", ftypes.INT32, nil, nil, nil, "Closing index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.closing_price = ProtoField.new("Closing Price", "nse.nsefo.orderentry.nnf.v9.51.closingprice", ftypes.DOUBLE)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.col = ProtoField.new("Col", "nse.nsefo.orderentry.nnf.v9.51.col", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Collateral order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.col_user_bit = ProtoField.new("Col User Bit", "nse.nsefo.orderentry.nnf.v9.51.coluserbit", ftypes.STRING, nil, nil, nil, "Collateral status of the user")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.colour = ProtoField.new("Colour", "nse.nsefo.orderentry.nnf.v9.51.colour", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.competitor_period = ProtoField.new("Competitor Period", "nse.nsefo.orderentry.nnf.v9.51.competitorperiod", ftypes.INT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.competitor_period_1 = ProtoField.new("Competitor Period 1", "nse.nsefo.orderentry.nnf.v9.51.competitorperiod1", ftypes.INT16, nil, nil, nil, "Competitor period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.contract_desc = ProtoField.new("Contract Desc", "nse.nsefo.orderentry.nnf.v9.51.contractdesc", ftypes.STRING, nil, nil, nil, "CONTRACT_DESC")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.contracts_details = ProtoField.new("Contracts Details", "nse.nsefo.orderentry.nnf.v9.51.contractsdetails", ftypes.STRING, nil, nil, nil, "CONTRACTS_DETAILS")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.control_work_station = ProtoField.new("Control Work Station", "nse.nsefo.orderentry.nnf.v9.51.controlworkstation", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Destined for the control workstation")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.counter_broker_id = ProtoField.new("Counter Broker Id", "nse.nsefo.orderentry.nnf.v9.51.counterbrokerid", ftypes.STRING, nil, nil, nil, "Trading member Id of the counter party")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.counter_party_broker_id = ProtoField.new("Counter Party Broker Id", "nse.nsefo.orderentry.nnf.v9.51.counterpartybrokerid", ftypes.STRING, nil, nil, nil, "Trading member Id of the counter party")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.counter_trader_order_number = ProtoField.new("Counter Trader Order Number", "nse.nsefo.orderentry.nnf.v9.51.countertraderordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number on the counter party side")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.credit_rating = ProtoField.new("Credit Rating", "nse.nsefo.orderentry.nnf.v9.51.creditrating", ftypes.STRING, nil, nil, nil, "Credit rating of the security")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.cryptographic_additional_key = ProtoField.new("Cryptographic Additional Key", "nse.nsefo.orderentry.nnf.v9.51.cryptographicadditionalkey", ftypes.STRING, nil, nil, nil, "Additional authenticated data key")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.cryptographic_iv = ProtoField.new("Cryptographic Iv", "nse.nsefo.orderentry.nnf.v9.51.cryptographiciv", ftypes.STRING, nil, nil, nil, "Initialisation vector for encryption and decryption with the gateway")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.cryptographic_key = ProtoField.new("Cryptographic Key", "nse.nsefo.orderentry.nnf.v9.51.cryptographickey", ftypes.STRING, nil, nil, nil, "Key encrypting every message to the allocated gateway")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.cryptographic_tail = ProtoField.new("Cryptographic Tail", "nse.nsefo.orderentry.nnf.v9.51.cryptographictail", ftypes.STRING, nil, nil, nil, "Initialisation vectors, layout selected by Message Length")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.data_payload = ProtoField.new("Data Payload", "nse.nsefo.orderentry.nnf.v9.51.datapayload", ftypes.BYTES, nil, nil, nil, "Local database record body no structure reads, opaque")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.day = ProtoField.new("Day", "nse.nsefo.orderentry.nnf.v9.51.day", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Day order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.default_settlement_period_auction = ProtoField.new("Default Settlement Period Auction", "nse.nsefo.orderentry.nnf.v9.51.defaultsettlementperiodauction", ftypes.INT16, nil, nil, nil, "Default settlement period for the auction market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.default_settlement_period_normal = ProtoField.new("Default Settlement Period Normal", "nse.nsefo.orderentry.nnf.v9.51.defaultsettlementperiodnormal", ftypes.INT16, nil, nil, nil, "Default settlement period for the normal market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.default_settlement_period_spot = ProtoField.new("Default Settlement Period Spot", "nse.nsefo.orderentry.nnf.v9.51.defaultsettlementperiodspot", ftypes.INT16, nil, nil, nil, "Default settlement period for the spot market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.delete_flag = ProtoField.new("Delete Flag", "nse.nsefo.orderentry.nnf.v9.51.deleteflag", ftypes.STRING, nil, nil, nil, "Y if the portfolio is deleted, N if not")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.deleted = ProtoField.new("Deleted", "nse.nsefo.orderentry.nnf.v9.51.deleted", ftypes.STRING, nil, nil, nil, "Whether the give up record is deleted")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_quantity_percent_allowed = ProtoField.new("Disclosed Quantity Percent Allowed", "nse.nsefo.orderentry.nnf.v9.51.disclosedquantitypercentallowed", ftypes.INT16, nil, nil, nil, "Minimum disclosed quantity percentage allowed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_vol_1 = ProtoField.new("Disclosed Vol 1", "nse.nsefo.orderentry.nnf.v9.51.disclosedvol1", ftypes.INT32, nil, nil, nil, "Quantity disclosed to the market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_vol_2 = ProtoField.new("Disclosed Vol 2", "nse.nsefo.orderentry.nnf.v9.51.disclosedvol2", ftypes.INT32, nil, nil, nil, "Quantity disclosed to the market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_vol_remaining_1 = ProtoField.new("Disclosed Vol Remaining 1", "nse.nsefo.orderentry.nnf.v9.51.disclosedvolremaining1", ftypes.INT32, nil, nil, nil, "Disclosed quantity still outstanding")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_vol_remaining_2 = ProtoField.new("Disclosed Vol Remaining 2", "nse.nsefo.orderentry.nnf.v9.51.disclosedvolremaining2", ftypes.INT32, nil, nil, nil, "Disclosed quantity still outstanding")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_volume = ProtoField.new("Disclosed Volume", "nse.nsefo.orderentry.nnf.v9.51.disclosedvolume", ftypes.INT32, nil, nil, nil, "Quantity disclosed to the market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_volume_remaining = ProtoField.new("Disclosed Volume Remaining", "nse.nsefo.orderentry.nnf.v9.51.disclosedvolumeremaining", ftypes.INT32, nil, nil, nil, "Disclosed quantity still outstanding")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.dividend = ProtoField.new("Dividend", "nse.nsefo.orderentry.nnf.v9.51.dividend", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_filler = ProtoField.new("Download Filler", "nse.nsefo.orderentry.nnf.v9.51.downloadfiller", ftypes.BYTES, nil, nil, nil, "Padding past the downloaded record to the end of the fixed size message record")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_header = ProtoField.new("Download Header", "nse.nsefo.orderentry.nnf.v9.51.downloadheader", ftypes.STRING, nil, nil, nil, "MESSAGE_HEADER of the downloaded message")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_index = ProtoField.new("Download Index", "nse.nsefo.orderentry.nnf.v9.51.downloadindex", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_index_details = ProtoField.new("Download Index Details", "nse.nsefo.orderentry.nnf.v9.51.downloadindexdetails", ftypes.STRING, nil, nil, nil, "DOWNLOAD_INDEX_DETAILS")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_index_map = ProtoField.new("Download Index Map", "nse.nsefo.orderentry.nnf.v9.51.downloadindexmap", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_logon_payload = ProtoField.new("Download Logon Payload", "nse.nsefo.orderentry.nnf.v9.51.downloadlogonpayload", ftypes.BYTES, nil, nil, nil, "The rest of the host's sign on or sign off record, in a layout no structure states")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_logon_record = ProtoField.new("Download Logon Record", "nse.nsefo.orderentry.nnf.v9.51.downloadlogonrecord", ftypes.STRING, nil, nil, nil, "Downloaded sign on or sign off response: the trader's User Id, then the host's record as it stands")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_payload = ProtoField.new("Download Payload", "nse.nsefo.orderentry.nnf.v9.51.downloadpayload", ftypes.BYTES, nil, nil, nil, "Downloaded record body, any transaction code, opaque")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_record_bytes = ProtoField.new("Download Record Bytes", "nse.nsefo.orderentry.nnf.v9.51.downloadrecordbytes", ftypes.STRING, nil, nil, nil, "Downloaded record body no structure reads, as it stands")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_reference_price = ProtoField.new("Download Reference Price", "nse.nsefo.orderentry.nnf.v9.51.downloadreferenceprice", ftypes.STRING, nil, nil, nil, "BCAST_CAS_REF_PRICE as a downloaded record keeps it, little endian")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_user_id = ProtoField.new("Download User Id", "nse.nsefo.orderentry.nnf.v9.51.downloaduserid", ftypes.INT32, nil, nil, nil, "Id of the user signed on or off, little endian as the host keeps it")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.dynamic_cryptographic_iv = ProtoField.new("Dynamic Cryptographic Iv", "nse.nsefo.orderentry.nnf.v9.51.dynamiccryptographiciv", ftypes.INT64, nil, nil, nil, "Varying half of the initialisation vector")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.egm = ProtoField.new("Egm", "nse.nsefo.orderentry.nnf.v9.51.egm", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Extraordinary general meeting")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.eligibility = ProtoField.new("Eligibility", "nse.nsefo.orderentry.nnf.v9.51.eligibility", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Security is eligible in this market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.eligible_aon = ProtoField.new("Eligible Aon", "nse.nsefo.orderentry.nnf.v9.51.eligibleaon", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Eligible for all or none orders")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.end_alpha_1 = ProtoField.new("End Alpha 1", "nse.nsefo.orderentry.nnf.v9.51.endalpha1", ftypes.STRING, nil, nil, nil, "End of the alpha range")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.end_time_utc = ProtoField.new("End Time", "nse.nsefo.orderentry.nnf.v9.51.endtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.end_time = ProtoField.new("End Time", "nse.nsefo.orderentry.nnf.v9.51.endtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.enhncd_mkt_stats_data = ProtoField.new("Enhncd Mkt Stats Data", "nse.nsefo.orderentry.nnf.v9.51.enhncdmktstatsdata", ftypes.STRING, nil, nil, nil, "ENHNCD_MKT_STATS_DATA")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.entry_date_time_utc = ProtoField.new("Entry Date Time", "nse.nsefo.orderentry.nnf.v9.51.entrydatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order entered the system")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.entry_date_time = ProtoField.new("Entry Date Time", "nse.nsefo.orderentry.nnf.v9.51.entrydatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order entered the system")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.entry_date_time_1_utc = ProtoField.new("Entry Date Time 1", "nse.nsefo.orderentry.nnf.v9.51.entrydatetime1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order entered the system")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.entry_date_time_1 = ProtoField.new("Entry Date Time 1", "nse.nsefo.orderentry.nnf.v9.51.entrydatetime1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order entered the system")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.error_code = ProtoField.new("Error Code", "nse.nsefo.orderentry.nnf.v9.51.errorcode", ftypes.INT16, nil, nil, nil, "Error code of the record")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.error_message = ProtoField.new("Error Message", "nse.nsefo.orderentry.nnf.v9.51.errormessage", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_allowed = ProtoField.new("Ex Allowed", "nse.nsefo.orderentry.nnf.v9.51.exallowed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Exercise allowed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_market_status_auction = ProtoField.new("Ex Market Status Auction", "nse.nsefo.orderentry.nnf.v9.51.exmarketstatusauction", ftypes.INT16, nil, nil, nil, "Status of the auction market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_market_status_normal = ProtoField.new("Ex Market Status Normal", "nse.nsefo.orderentry.nnf.v9.51.exmarketstatusnormal", ftypes.INT16, nil, nil, nil, "Status of the normal market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_market_status_oddlot = ProtoField.new("Ex Market Status Oddlot", "nse.nsefo.orderentry.nnf.v9.51.exmarketstatusoddlot", ftypes.INT16, nil, nil, nil, "Status of the odd lot market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_market_status_spot = ProtoField.new("Ex Market Status Spot", "nse.nsefo.orderentry.nnf.v9.51.exmarketstatusspot", ftypes.INT16, nil, nil, nil, "Status of the spot market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_rejection_allowed = ProtoField.new("Ex Rejection Allowed", "nse.nsefo.orderentry.nnf.v9.51.exrejectionallowed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Exercise rejection allowed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.exercise_end_date_utc = ProtoField.new("Exercise End Date", "nse.nsefo.orderentry.nnf.v9.51.exerciseenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "End of the exercise period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.exercise_end_date = ProtoField.new("Exercise End Date", "nse.nsefo.orderentry.nnf.v9.51.exerciseenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "End of the exercise period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.exercise_start_date_utc = ProtoField.new("Exercise Start Date", "nse.nsefo.orderentry.nnf.v9.51.exercisestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start of the exercise period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.exercise_start_date = ProtoField.new("Exercise Start Date", "nse.nsefo.orderentry.nnf.v9.51.exercisestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start of the exercise period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.exercise_style = ProtoField.new("Exercise Style", "nse.nsefo.orderentry.nnf.v9.51.exercisestyle", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Exercise style of the option")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.existing_encryption_tail = ProtoField.new("Existing Encryption Tail", "nse.nsefo.orderentry.nnf.v9.51.existingencryptiontail", ftypes.STRING, nil, nil, nil, "Initialisation vector used by the existing encryption")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.exp_day = ProtoField.new("Exp Day", "nse.nsefo.orderentry.nnf.v9.51.expday", ftypes.INT16, nil, nil, nil, "Day the contract expires")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.exp_month = ProtoField.new("Exp Month", "nse.nsefo.orderentry.nnf.v9.51.expmonth", ftypes.INT16, nil, nil, nil, "Month the contract expires")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.exp_year = ProtoField.new("Exp Year", "nse.nsefo.orderentry.nnf.v9.51.expyear", ftypes.INT16, nil, nil, nil, "Year the contract expires")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.expiry_date_utc = ProtoField.new("Expiry Date", "nse.nsefo.orderentry.nnf.v9.51.expirydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the contract expires")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.expiry_date = ProtoField.new("Expiry Date", "nse.nsefo.orderentry.nnf.v9.51.expirydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the contract expires")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.expirydate_1_utc = ProtoField.new("Expirydate 1", "nse.nsefo.orderentry.nnf.v9.51.expirydate1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Expiry of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.expirydate_1 = ProtoField.new("Expirydate 1", "nse.nsefo.orderentry.nnf.v9.51.expirydate1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Expiry of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.expirydate_2_utc = ProtoField.new("Expirydate 2", "nse.nsefo.orderentry.nnf.v9.51.expirydate2.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Expiry of the second leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.expirydate_2 = ProtoField.new("Expirydate 2", "nse.nsefo.orderentry.nnf.v9.51.expirydate2", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Expiry of the second leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.expulsion_date_utc = ProtoField.new("Expulsion Date", "nse.nsefo.orderentry.nnf.v9.51.expulsiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the security was expelled")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.expulsion_date = ProtoField.new("Expulsion Date", "nse.nsefo.orderentry.nnf.v9.51.expulsiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the security was expelled")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.extrinsic_value = ProtoField.new("Extrinsic Value", "nse.nsefo.orderentry.nnf.v9.51.extrinsicvalue", ftypes.INT32)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.fifth_reserved_1 = ProtoField.new("Fifth Reserved 1", "nse.nsefo.orderentry.nnf.v9.51.fifthreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.fill_number = ProtoField.new("Fill Number", "nse.nsefo.orderentry.nnf.v9.51.fillnumber", ftypes.INT32, nil, nil, nil, "Number of the trade")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.fill_price = ProtoField.new("Fill Price", "nse.nsefo.orderentry.nnf.v9.51.fillprice", ftypes.DOUBLE, nil, nil, nil, "Price the trade occurred at")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.fill_quantity = ProtoField.new("Fill Quantity", "nse.nsefo.orderentry.nnf.v9.51.fillquantity", ftypes.INT32, nil, nil, nil, "Quantity traded")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.fill_volume = ProtoField.new("Fill Volume", "nse.nsefo.orderentry.nnf.v9.51.fillvolume", ftypes.INT32, nil, nil, nil, "Quantity traded")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler = ProtoField.new("Filler", "nse.nsefo.orderentry.nnf.v9.51.filler", ftypes.BYTES)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_1 = ProtoField.new("Filler 1", "nse.nsefo.orderentry.nnf.v9.51.filler1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_116 = ProtoField.new("Filler 116", "nse.nsefo.orderentry.nnf.v9.51.filler116", ftypes.BYTES, nil, nil, nil, "Sixteen filler bits carrying no meaning")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_17 = ProtoField.new("Filler 17", "nse.nsefo.orderentry.nnf.v9.51.filler17", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_18 = ProtoField.new("Filler 18", "nse.nsefo.orderentry.nnf.v9.51.filler18", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_2 = ProtoField.new("Filler 2", "nse.nsefo.orderentry.nnf.v9.51.filler2", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_3 = ProtoField.new("Filler 3", "nse.nsefo.orderentry.nnf.v9.51.filler3", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_4 = ProtoField.new("Filler 4", "nse.nsefo.orderentry.nnf.v9.51.filler4", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_9 = ProtoField.new("Filler 9", "nse.nsefo.orderentry.nnf.v9.51.filler9", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_options_1 = ProtoField.new("Filler Options 1", "nse.nsefo.orderentry.nnf.v9.51.filleroptions1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_y = ProtoField.new("Filler Y", "nse.nsefo.orderentry.nnf.v9.51.fillery", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.fillerx_1 = ProtoField.new("Fillerx 1", "nse.nsefo.orderentry.nnf.v9.51.fillerx1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.fillerx_2 = ProtoField.new("Fillerx 2", "nse.nsefo.orderentry.nnf.v9.51.fillerx2", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.fillery_1 = ProtoField.new("Fillery 1", "nse.nsefo.orderentry.nnf.v9.51.fillery1", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.firm_name = ProtoField.new("Firm Name", "nse.nsefo.orderentry.nnf.v9.51.firmname", ftypes.STRING, nil, nil, nil, "Name of the firm")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.fourth_reserved_1 = ProtoField.new("Fourth Reserved 1", "nse.nsefo.orderentry.nnf.v9.51.fourthreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.freeze_quantity = ProtoField.new("Freeze Quantity", "nse.nsefo.orderentry.nnf.v9.51.freezequantity", ftypes.INT32, nil, nil, nil, "Quantity above which an order freezes")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.frozen = ProtoField.new("Frozen", "nse.nsefo.orderentry.nnf.v9.51.frozen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Order has resulted in a freeze awaiting approval")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.giveup = ProtoField.new("Giveup", "nse.nsefo.orderentry.nnf.v9.51.giveup", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.giveup_flag = ProtoField.new("Giveup Flag", "nse.nsefo.orderentry.nnf.v9.51.giveupflag", ftypes.STRING, nil, nil, nil, "State of the give up")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.good_till_date = ProtoField.new("Good Till Date", "nse.nsefo.orderentry.nnf.v9.51.goodtilldate", ftypes.INT32, nil, nil, nil, "Number of days a good till date order remains, from two to the maximum the market allows")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.good_till_date_1 = ProtoField.new("Good Till Date 1", "nse.nsefo.orderentry.nnf.v9.51.goodtilldate1", ftypes.INT32, nil, nil, nil, "Number of days a good till date order remains, from two to the maximum the market allows")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.gtc = ProtoField.new("Gtc", "nse.nsefo.orderentry.nnf.v9.51.gtc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Good till cancelled order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.header_timestamp = ProtoField.new("Header Timestamp", "nse.nsefo.orderentry.nnf.v9.51.headertimestamp", ftypes.INT64, nil, nil, nil, "Host end field, carrying nanoseconds since midnight 01-Jan-1980 on the transaction codes listed in the appendix")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.high = ProtoField.new("High", "nse.nsefo.orderentry.nnf.v9.51.high", ftypes.INT32, nil, nil, nil, "Highest index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.high_price = ProtoField.new("High Price", "nse.nsefo.orderentry.nnf.v9.51.highprice", ftypes.DOUBLE, nil, nil, nil, "Highest price")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.high_price_range = ProtoField.new("High Price Range", "nse.nsefo.orderentry.nnf.v9.51.highpricerange", ftypes.DOUBLE, nil, nil, nil, "Highest price allowed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.hipd = ProtoField.new("Hipd", "nse.nsefo.orderentry.nnf.v9.51.hipd", ftypes.DOUBLE, nil, nil, nil, "Highest price difference")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.host_switch_context = ProtoField.new("Host Switch Context", "nse.nsefo.orderentry.nnf.v9.51.hostswitchcontext", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.index_data = ProtoField.new("Index Data", "nse.nsefo.orderentry.nnf.v9.51.indexdata", ftypes.STRING, nil, nil, nil, "INDEX_DATA")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.index_details = ProtoField.new("Index Details", "nse.nsefo.orderentry.nnf.v9.51.indexdetails", ftypes.STRING, nil, nil, nil, "INDEX_DETAILS")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.index_name = ProtoField.new("Index Name", "nse.nsefo.orderentry.nnf.v9.51.indexname", ftypes.STRING, nil, nil, nil, "Name of the index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.index_value = ProtoField.new("Index Value", "nse.nsefo.orderentry.nnf.v9.51.indexvalue", ftypes.INT32, nil, nil, nil, "Value of the index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.indicator = ProtoField.new("Indicator", "nse.nsefo.orderentry.nnf.v9.51.indicator", ftypes.STRING, nil, nil, nil, "Statistics indicator")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.industry_index = ProtoField.new("Industry Index", "nse.nsefo.orderentry.nnf.v9.51.industryindex", ftypes.STRING, nil, nil, nil, "INDUSTRY_INDEX")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.industry_name = ProtoField.new("Industry Name", "nse.nsefo.orderentry.nnf.v9.51.industryname", ftypes.STRING, nil, nil, nil, "Name of the industry")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.initiated_by_control = ProtoField.new("Initiated By Control", "nse.nsefo.orderentry.nnf.v9.51.initiatedbycontrol", ftypes.STRING, nil, nil, nil, "Whether Nse Control initiated the give up")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_alpha_char = ProtoField.new("Inner Alpha Char", "nse.nsefo.orderentry.nnf.v9.51.inneralphachar", ftypes.STRING, nil, nil, nil, "First two characters of Symbol when the record carries one")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_error_code = ProtoField.new("Inner Error Code", "nse.nsefo.orderentry.nnf.v9.51.innererrorcode", ftypes.INT16, nil, nil, nil, "Zero when the record is valid")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_header = ProtoField.new("Inner Header", "nse.nsefo.orderentry.nnf.v9.51.innerheader", ftypes.STRING, nil, nil, nil, "INNER_MESSAGE_HEADER")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_log_time_utc = ProtoField.new("Inner Log Time", "nse.nsefo.orderentry.nnf.v9.51.innerlogtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated by the trading system")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_log_time = ProtoField.new("Inner Log Time", "nse.nsefo.orderentry.nnf.v9.51.innerlogtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated by the trading system")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_message_length = ProtoField.new("Inner Message Length", "nse.nsefo.orderentry.nnf.v9.51.innermessagelength", ftypes.INT16, nil, nil, nil, "Length of the record including the inner header")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_time_stamp_1_utc = ProtoField.new("Inner Time Stamp 1", "nse.nsefo.orderentry.nnf.v9.51.innertimestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Reserved for the host")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_time_stamp_1 = ProtoField.new("Inner Time Stamp 1", "nse.nsefo.orderentry.nnf.v9.51.innertimestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Reserved for the host")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_time_stamp_2 = ProtoField.new("Inner Time Stamp 2", "nse.nsefo.orderentry.nnf.v9.51.innertimestamp2", ftypes.UINT64, nil, nil, nil, "Time the record reached the gateway")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_timestamp = ProtoField.new("Inner Timestamp", "nse.nsefo.orderentry.nnf.v9.51.innertimestamp", ftypes.INT64, nil, nil, nil, "Time the record was generated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_trader_id = ProtoField.new("Inner Trader Id", "nse.nsefo.orderentry.nnf.v9.51.innertraderid", ftypes.INT32, nil, nil, nil, "User Id of the trader, little endian as the host keeps it")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_transaction_code = ProtoField.new("Inner Transaction Code", "nse.nsefo.orderentry.nnf.v9.51.innertransactioncode", ftypes.INT16, nil, nil, nil, "Type of record carried in the data region")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_description = ProtoField.new("Instrument Description", "nse.nsefo.orderentry.nnf.v9.51.instrumentdescription", ftypes.STRING, nil, nil, nil, "Description of the instrument")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_id = ProtoField.new("Instrument Id", "nse.nsefo.orderentry.nnf.v9.51.instrumentid", ftypes.INT16, nil, nil, nil, "Identifier of the instrument")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_name = ProtoField.new("Instrument Name", "nse.nsefo.orderentry.nnf.v9.51.instrumentname", ftypes.STRING, nil, nil, nil, "Instrument the contract belongs to")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_update_time_utc = ProtoField.new("Instrument Update Time", "nse.nsefo.orderentry.nnf.v9.51.instrumentupdatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the record was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_update_time = ProtoField.new("Instrument Update Time", "nse.nsefo.orderentry.nnf.v9.51.instrumentupdatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the record was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_user = ProtoField.new("Instrument User", "nse.nsefo.orderentry.nnf.v9.51.instrumentuser", ftypes.STRING, nil, nil, nil, "INSTRUMENT_USER")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrumentname_1 = ProtoField.new("Instrumentname 1", "nse.nsefo.orderentry.nnf.v9.51.instrumentname1", ftypes.STRING, nil, nil, nil, "Instrument of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrumentname_2 = ProtoField.new("Instrumentname 2", "nse.nsefo.orderentry.nnf.v9.51.instrumentname2", ftypes.STRING, nil, nil, nil, "Instrument of the second leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.interest = ProtoField.new("Interest", "nse.nsefo.orderentry.nnf.v9.51.interest", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.interest_payment_date_utc = ProtoField.new("Interest Payment Date", "nse.nsefo.orderentry.nnf.v9.51.interestpaymentdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date interest is paid")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.interest_payment_date = ProtoField.new("Interest Payment Date", "nse.nsefo.orderentry.nnf.v9.51.interestpaymentdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date interest is paid")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.intrinsic_value = ProtoField.new("Intrinsic Value", "nse.nsefo.orderentry.nnf.v9.51.intrinsicvalue", ftypes.INT32)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ioc = ProtoField.new("Ioc", "nse.nsefo.orderentry.nnf.v9.51.ioc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Immediate or cancel order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ip_address = ProtoField.new("Ip Address", "nse.nsefo.orderentry.nnf.v9.51.ipaddress", ftypes.STRING, nil, nil, nil, "Ip address assigned by the exchange")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.is_corporate_adjusted = ProtoField.new("Is Corporate Adjusted", "nse.nsefo.orderentry.nnf.v9.51.iscorporateadjusted", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Record has been adjusted for a corporate action")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.is_this_asset = ProtoField.new("Is This Asset", "nse.nsefo.orderentry.nnf.v9.51.isthisasset", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Record describes the asset itself")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.issue_maturity_date_utc = ProtoField.new("Issue Maturity Date", "nse.nsefo.orderentry.nnf.v9.51.issuematuritydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the issue matures")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.issue_maturity_date = ProtoField.new("Issue Maturity Date", "nse.nsefo.orderentry.nnf.v9.51.issuematuritydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the issue matures")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.issue_rate = ProtoField.new("Issue Rate", "nse.nsefo.orderentry.nnf.v9.51.issuerate", ftypes.INT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.issue_start_date_utc = ProtoField.new("Issue Start Date", "nse.nsefo.orderentry.nnf.v9.51.issuestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the issue starts")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.issue_start_date = ProtoField.new("Issue Start Date", "nse.nsefo.orderentry.nnf.v9.51.issuestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the issue starts")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.issued_capital = ProtoField.new("Issued Capital", "nse.nsefo.orderentry.nnf.v9.51.issuedcapital", ftypes.DOUBLE, nil, nil, nil, "Issued capital of the security")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.journalling_required = ProtoField.new("Journalling Required", "nse.nsefo.orderentry.nnf.v9.51.journallingrequired", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Whether the message is to be journalled")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.key = ProtoField.new("Key", "nse.nsefo.orderentry.nnf.v9.51.key", ftypes.STRING, nil, nil, nil, "Token number of the contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last = ProtoField.new("Last", "nse.nsefo.orderentry.nnf.v9.51.last", ftypes.INT32, nil, nil, nil, "Last value")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_activity_reference = ProtoField.new("Last Activity Reference", "nse.nsefo.orderentry.nnf.v9.51.lastactivityreference", ftypes.INT64, nil, nil, nil, "Reference of the last activity on the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified_utc = ProtoField.new("Last Modified", "nse.nsefo.orderentry.nnf.v9.51.lastmodified.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order was last modified")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified = ProtoField.new("Last Modified", "nse.nsefo.orderentry.nnf.v9.51.lastmodified", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order was last modified")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified_1_utc = ProtoField.new("Last Modified 1", "nse.nsefo.orderentry.nnf.v9.51.lastmodified1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the order was last modified")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified_1 = ProtoField.new("Last Modified 1", "nse.nsefo.orderentry.nnf.v9.51.lastmodified1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the order was last modified")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified_date_time_utc = ProtoField.new("Last Modified Date Time", "nse.nsefo.orderentry.nnf.v9.51.lastmodifieddatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the give up was last modified")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified_date_time = ProtoField.new("Last Modified Date Time", "nse.nsefo.orderentry.nnf.v9.51.lastmodifieddatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the give up was last modified")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_password_change_date_utc = ProtoField.new("Last Password Change Date", "nse.nsefo.orderentry.nnf.v9.51.lastpasswordchangedate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the password was last changed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_password_change_date = ProtoField.new("Last Password Change Date", "nse.nsefo.orderentry.nnf.v9.51.lastpasswordchangedate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the password was last changed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_date_time_utc = ProtoField.new("Last Update Date Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the data was modified")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_date_time = ProtoField.new("Last Update Date Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the data was modified")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_dt_time_utc = ProtoField.new("Last Update Dt Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdatedttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the portfolio information was last updated; zero downloads it all")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_dt_time = ProtoField.new("Last Update Dt Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdatedttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the portfolio information was last updated; zero downloads it all")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_index_time_utc = ProtoField.new("Last Update Index Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdateindextime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the index master was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_index_time = ProtoField.new("Last Update Index Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdateindextime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the index master was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_instrument_time_utc = ProtoField.new("Last Update Instrument Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdateinstrumenttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the instrument master was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_instrument_time = ProtoField.new("Last Update Instrument Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdateinstrumenttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the instrument master was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_participant_time_utc = ProtoField.new("Last Update Participant Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdateparticipanttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the participant master was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_participant_time = ProtoField.new("Last Update Participant Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdateparticipanttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the participant master was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_portfolio_t_ime_utc = ProtoField.new("Last Update Portfolio T Ime", "nse.nsefo.orderentry.nnf.v9.51.lastupdateportfoliotime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the portfolio was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_portfolio_t_ime = ProtoField.new("Last Update Portfolio T Ime", "nse.nsefo.orderentry.nnf.v9.51.lastupdateportfoliotime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the portfolio was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_security_time_utc = ProtoField.new("Last Update Security Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdatesecuritytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the security master was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_security_time = ProtoField.new("Last Update Security Time", "nse.nsefo.orderentry.nnf.v9.51.lastupdatesecuritytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the security master was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.lasttradedpd = ProtoField.new("Lasttradedpd", "nse.nsefo.orderentry.nnf.v9.51.lasttradedpd", ftypes.DOUBLE, nil, nil, nil, "Last traded price difference")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.life_high = ProtoField.new("Life High", "nse.nsefo.orderentry.nnf.v9.51.lifehigh", ftypes.INT32, nil, nil, nil, "Highest value on record")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.life_low = ProtoField.new("Life Low", "nse.nsefo.orderentry.nnf.v9.51.lifelow", ftypes.INT32, nil, nil, nil, "Lowest value on record")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.limit_high = ProtoField.new("Limit High", "nse.nsefo.orderentry.nnf.v9.51.limithigh", ftypes.DOUBLE, nil, nil, nil, "Upper price limit")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.limit_low = ProtoField.new("Limit Low", "nse.nsefo.orderentry.nnf.v9.51.limitlow", ftypes.DOUBLE, nil, nil, nil, "Lower price limit")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.listing_date_utc = ProtoField.new("Listing Date", "nse.nsefo.orderentry.nnf.v9.51.listingdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the security was listed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.listing_date = ProtoField.new("Listing Date", "nse.nsefo.orderentry.nnf.v9.51.listingdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the security was listed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.local_database_data = ProtoField.new("Local Database Data", "nse.nsefo.orderentry.nnf.v9.51.localdatabasedata", ftypes.STRING, nil, nil, nil, "Record body selected by Inner Transaction Code")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.local_database_record_bytes = ProtoField.new("Local Database Record Bytes", "nse.nsefo.orderentry.nnf.v9.51.localdatabaserecordbytes", ftypes.STRING, nil, nil, nil, "Local database record body no structure reads, as it stands")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.local_update_date_time_utc = ProtoField.new("Local Update Date Time", "nse.nsefo.orderentry.nnf.v9.51.localupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the record was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.local_update_date_time = ProtoField.new("Local Update Date Time", "nse.nsefo.orderentry.nnf.v9.51.localupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the record was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.log_time_utc = ProtoField.new("Log Time", "nse.nsefo.orderentry.nnf.v9.51.logtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the record was logged")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.log_time = ProtoField.new("Log Time", "nse.nsefo.orderentry.nnf.v9.51.logtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the record was logged")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.low = ProtoField.new("Low", "nse.nsefo.orderentry.nnf.v9.51.low", ftypes.INT32, nil, nil, nil, "Lowest index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.low_price = ProtoField.new("Low Price", "nse.nsefo.orderentry.nnf.v9.51.lowprice", ftypes.DOUBLE, nil, nil, nil, "Lowest price")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.low_price_range = ProtoField.new("Low Price Range", "nse.nsefo.orderentry.nnf.v9.51.lowpricerange", ftypes.DOUBLE, nil, nil, nil, "Lowest price allowed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.lowpd = ProtoField.new("Lowpd", "nse.nsefo.orderentry.nnf.v9.51.lowpd", ftypes.DOUBLE, nil, nil, nil, "Lowest price difference")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.margin_percentage = ProtoField.new("Margin Percentage", "nse.nsefo.orderentry.nnf.v9.51.marginpercentage", ftypes.INT32)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market = ProtoField.new("Market", "nse.nsefo.orderentry.nnf.v9.51.market", ftypes.UINT16, {[0]="Market Order", [1]="Not A Market Order"}, base.DEC, 0x4000, "Market order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_closing_index = ProtoField.new("Market Closing Index", "nse.nsefo.orderentry.nnf.v9.51.marketclosingindex", ftypes.INT16, nil, nil, nil, "Closing index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_high_index = ProtoField.new("Market High Index", "nse.nsefo.orderentry.nnf.v9.51.markethighindex", ftypes.INT16, nil, nil, nil, "Highest index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_index = ProtoField.new("Market Index", "nse.nsefo.orderentry.nnf.v9.51.marketindex", ftypes.INT32, nil, nil, nil, "Current market index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_low_index = ProtoField.new("Market Low Index", "nse.nsefo.orderentry.nnf.v9.51.marketlowindex", ftypes.INT16, nil, nil, nil, "Lowest index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_opening_index = ProtoField.new("Market Opening Index", "nse.nsefo.orderentry.nnf.v9.51.marketopeningindex", ftypes.INT16, nil, nil, nil, "Opening index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_start_index = ProtoField.new("Market Start Index", "nse.nsefo.orderentry.nnf.v9.51.marketstartindex", ftypes.INT16, nil, nil, nil, "Index at start")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_status_auction = ProtoField.new("Market Status Auction", "nse.nsefo.orderentry.nnf.v9.51.marketstatusauction", ftypes.INT16, nil, nil, nil, "Status of the auction market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_status_body = ProtoField.new("Market Status Body", "nse.nsefo.orderentry.nnf.v9.51.marketstatusbody", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_status_normal = ProtoField.new("Market Status Normal", "nse.nsefo.orderentry.nnf.v9.51.marketstatusnormal", ftypes.INT16, nil, nil, nil, "Status of the normal market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_status_oddlot = ProtoField.new("Market Status Oddlot", "nse.nsefo.orderentry.nnf.v9.51.marketstatusoddlot", ftypes.INT16, nil, nil, nil, "Status of the odd lot market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_status_spot = ProtoField.new("Market Status Spot", "nse.nsefo.orderentry.nnf.v9.51.marketstatusspot", ftypes.INT16, nil, nil, nil, "Status of the spot market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_type = ProtoField.new("Market Type", "nse.nsefo.orderentry.nnf.v9.51.markettype", ftypes.INT16, nil, nil, nil, "Market the contract trades in")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.matched_ind = ProtoField.new("Matched Ind", "nse.nsefo.orderentry.nnf.v9.51.matchedind", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Order has been matched")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.maximum_gtc_days = ProtoField.new("Maximum Gtc Days", "nse.nsefo.orderentry.nnf.v9.51.maximumgtcdays", ftypes.INT16, nil, nil, nil, "Maximum number of days a Gtc order may live")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.member_type = ProtoField.new("Member Type", "nse.nsefo.orderentry.nnf.v9.51.membertype", ftypes.INT16, nil, nil, nil, "Type of the trading member")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.message_download_data = ProtoField.new("Message Download Data", "nse.nsefo.orderentry.nnf.v9.51.messagedownloaddata", ftypes.STRING, nil, nil, nil, "Downloaded record body selected by Inner Transaction Code")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.message_length = ProtoField.new("Message Length", "nse.nsefo.orderentry.nnf.v9.51.messagelength", ftypes.INT16, nil, nil, nil, "Length of the record including this header")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.message_type = ProtoField.new("Message Type", "nse.nsefo.orderentry.nnf.v9.51.messagetype", ftypes.STRING, nil, nil, nil, "Selects the record carried and the trading session")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.mf = ProtoField.new("Mf", "nse.nsefo.orderentry.nnf.v9.51.mf", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Minimum fill order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.min_fill_aon_1 = ProtoField.new("Min Fill Aon 1", "nse.nsefo.orderentry.nnf.v9.51.minfillaon1", ftypes.INT32, nil, nil, nil, "Minimum quantity that must be filled")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.min_fill_aon_2 = ProtoField.new("Min Fill Aon 2", "nse.nsefo.orderentry.nnf.v9.51.minfillaon2", ftypes.INT32, nil, nil, nil, "Minimum quantity that must be filled")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.minimum_fill = ProtoField.new("Minimum Fill", "nse.nsefo.orderentry.nnf.v9.51.minimumfill", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Eligible for minimum fill orders")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.minimum_fill_aon_volume = ProtoField.new("Minimum Fill Aon Volume", "nse.nsefo.orderentry.nnf.v9.51.minimumfillaonvolume", ftypes.INT32, nil, nil, nil, "Minimum quantity that must be filled")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.minimum_lot_quantity = ProtoField.new("Minimum Lot Quantity", "nse.nsefo.orderentry.nnf.v9.51.minimumlotquantity", ftypes.INT32)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.mit = ProtoField.new("Mit", "nse.nsefo.orderentry.nnf.v9.51.mit", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Market if touched order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.mkt_index = ProtoField.new("Mkt Index", "nse.nsefo.orderentry.nnf.v9.51.mktindex", ftypes.STRING, nil, nil, nil, "MKT_INDEX")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.mkt_replay = ProtoField.new("Mkt Replay", "nse.nsefo.orderentry.nnf.v9.51.mktreplay", ftypes.INT64, nil, nil, nil, "Market replay reference")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.mkt_stats_data = ProtoField.new("Mkt Stats Data", "nse.nsefo.orderentry.nnf.v9.51.mktstatsdata", ftypes.STRING, nil, nil, nil, "MKT_STATS_DATA")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.mkt_type = ProtoField.new("Mkt Type", "nse.nsefo.orderentry.nnf.v9.51.mkttype", ftypes.STRING, nil, nil, nil, "Market the trade belongs to")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.mod_cxl_by_1 = ProtoField.new("Mod Cxl By 1", "nse.nsefo.orderentry.nnf.v9.51.modcxlby1", ftypes.STRING, nil, nil, nil, "Who modified or cancelled the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.modified = ProtoField.new("Modified", "nse.nsefo.orderentry.nnf.v9.51.modified", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Order has been modified")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.modified_cancelled_by = ProtoField.new("Modified Cancelled By", "nse.nsefo.orderentry.nnf.v9.51.modifiedcancelledby", ftypes.STRING, nil, nil, nil, "Who modified or cancelled the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.more_records = ProtoField.new("More Records", "nse.nsefo.orderentry.nnf.v9.51.morerecords", ftypes.STRING, nil, nil, nil, "Y if more records follow in the next packet, N on the last")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ms_spd_leg_info = ProtoField.new("Ms Spd Leg Info", "nse.nsefo.orderentry.nnf.v9.51.msspdleginfo", ftypes.STRING, nil, nil, nil, "MS_SPD_LEG_INFO")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.name = ProtoField.new("Name", "nse.nsefo.orderentry.nnf.v9.51.name", ftypes.STRING, nil, nil, nil, "Name of the index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.new_encryption_tail = ProtoField.new("New Encryption Tail", "nse.nsefo.orderentry.nnf.v9.51.newencryptiontail", ftypes.STRING, nil, nil, nil, "Initialisation vectors used by the new authenticated encryption")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.new_password = ProtoField.new("New Password", "nse.nsefo.orderentry.nnf.v9.51.newpassword", ftypes.STRING, nil, nil, nil, "New password when the user is changing it")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.nnf_field = ProtoField.new("Nnf Field", "nse.nsefo.orderentry.nnf.v9.51.nnffield", ftypes.DOUBLE, nil, nil, nil, "Non Neat front end identifier supplied by the member")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.no_delivery_end_date_utc = ProtoField.new("No Delivery End Date", "nse.nsefo.orderentry.nnf.v9.51.nodeliveryenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "End of the no delivery period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.no_delivery_end_date = ProtoField.new("No Delivery End Date", "nse.nsefo.orderentry.nnf.v9.51.nodeliveryenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "End of the no delivery period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.no_delivery_start_date_utc = ProtoField.new("No Delivery Start Date", "nse.nsefo.orderentry.nnf.v9.51.nodeliverystartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Start of the no delivery period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.no_delivery_start_date = ProtoField.new("No Delivery Start Date", "nse.nsefo.orderentry.nnf.v9.51.nodeliverystartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Start of the no delivery period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.no_of_records = ProtoField.new("No Of Records", "nse.nsefo.orderentry.nnf.v9.51.noofrecords", ftypes.INT16, nil, nil, nil, "Number of portfolio records filled in")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.noofcontractstraded = ProtoField.new("Noofcontractstraded", "nse.nsefo.orderentry.nnf.v9.51.noofcontractstraded", ftypes.INT32, nil, nil, nil, "Number of contracts traded")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.normal_market = ProtoField.new("Normal Market", "nse.nsefo.orderentry.nnf.v9.51.normalmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Eligible for the normal market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.nse_symbol = ProtoField.new("Nse Symbol", "nse.nsefo.orderentry.nnf.v9.51.nsesymbol", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.number_of_industry_records = ProtoField.new("Number Of Industry Records", "nse.nsefo.orderentry.nnf.v9.51.numberofindustryrecords", ftypes.INT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.number_of_packets = ProtoField.new("Number Of Packets", "nse.nsefo.orderentry.nnf.v9.51.numberofpackets", ftypes.INT32, nil, nil, nil, "Number of data packets sent in the bhavcopy")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.number_of_records = ProtoField.new("Number Of Records", "nse.nsefo.orderentry.nnf.v9.51.numberofrecords", ftypes.INT16, nil, nil, nil, "Number of statistics records")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.oddlot_market = ProtoField.new("Oddlot Market", "nse.nsefo.orderentry.nnf.v9.51.oddlotmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Eligible for the odd lot market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.old_account_number = ProtoField.new("Old Account Number", "nse.nsefo.orderentry.nnf.v9.51.oldaccountnumber", ftypes.STRING, nil, nil, nil, "Previous account number")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.old_open_close = ProtoField.new("Old Open Close", "nse.nsefo.orderentry.nnf.v9.51.oldopenclose", ftypes.STRING, nil, nil, nil, "Previous open or close indicator")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.old_pan = ProtoField.new("Old Pan", "nse.nsefo.orderentry.nnf.v9.51.oldpan", ftypes.STRING, nil, nil, nil, "Previous permanent account number")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.old_participant = ProtoField.new("Old Participant", "nse.nsefo.orderentry.nnf.v9.51.oldparticipant", ftypes.STRING, nil, nil, nil, "Previous participant")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.old_token = ProtoField.new("Old Token", "nse.nsefo.orderentry.nnf.v9.51.oldtoken", ftypes.INT32, nil, nil, nil, "Previous token number")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.op_broker_id_1 = ProtoField.new("Op Broker Id 1", "nse.nsefo.orderentry.nnf.v9.51.opbrokerid1", ftypes.STRING, nil, nil, nil, "Counter party trading member Id")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.op_broker_id_2 = ProtoField.new("Op Broker Id 2", "nse.nsefo.orderentry.nnf.v9.51.opbrokerid2", ftypes.STRING, nil, nil, nil, "Counter party trading member Id")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.open = ProtoField.new("Open", "nse.nsefo.orderentry.nnf.v9.51.open", ftypes.INT32, nil, nil, nil, "Opening value")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_close = ProtoField.new("Open Close", "nse.nsefo.orderentry.nnf.v9.51.openclose", ftypes.STRING, nil, nil, nil, "Whether the trade opens or closes a position")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_close_1 = ProtoField.new("Open Close 1", "nse.nsefo.orderentry.nnf.v9.51.openclose1", ftypes.STRING, nil, nil, nil, "Whether the first leg opens or closes a position")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_close_2 = ProtoField.new("Open Close 2", "nse.nsefo.orderentry.nnf.v9.51.openclose2", ftypes.STRING, nil, nil, nil, "Whether the leg opens or closes a position")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_interest_double = ProtoField.new("Open Interest Double", "nse.nsefo.orderentry.nnf.v9.51.openinterestdouble", ftypes.DOUBLE, nil, nil, nil, "Open interest")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_interest_long = ProtoField.new("Open Interest Long", "nse.nsefo.orderentry.nnf.v9.51.openinterestlong", ftypes.INT64, nil, nil, nil, "Open interest")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_price = ProtoField.new("Open Price", "nse.nsefo.orderentry.nnf.v9.51.openprice", ftypes.DOUBLE, nil, nil, nil, "Opening price")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.opening = ProtoField.new("Opening", "nse.nsefo.orderentry.nnf.v9.51.opening", ftypes.INT32, nil, nil, nil, "Opening index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.openpd = ProtoField.new("Openpd", "nse.nsefo.orderentry.nnf.v9.51.openpd", ftypes.DOUBLE, nil, nil, nil, "Opening price difference")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.option_type = ProtoField.new("Option Type", "nse.nsefo.orderentry.nnf.v9.51.optiontype", ftypes.STRING, nil, nil, nil, "Whether the option is a call or a put")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.optiontype_1 = ProtoField.new("Optiontype 1", "nse.nsefo.orderentry.nnf.v9.51.optiontype1", ftypes.STRING, nil, nil, nil, "Option type of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.optiontype_2 = ProtoField.new("Optiontype 2", "nse.nsefo.orderentry.nnf.v9.51.optiontype2", ftypes.STRING, nil, nil, nil, "Option type of the second leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ord_qty_buff = ProtoField.new("Ord Qty Buff", "nse.nsefo.orderentry.nnf.v9.51.ordqtybuff", ftypes.DOUBLE, nil, nil, nil, "Maximum order quantity the user may enter")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ord_val_buff = ProtoField.new("Ord Val Buff", "nse.nsefo.orderentry.nnf.v9.51.ordvalbuff", ftypes.DOUBLE, nil, nil, nil, "Maximum order value the user may enter")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_entry_body = ProtoField.new("Order Entry Body", "nse.nsefo.orderentry.nnf.v9.51.orderentrybody", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_number = ProtoField.new("Order Number", "nse.nsefo.orderentry.nnf.v9.51.ordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number of the order being modified")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_number_1 = ProtoField.new("Order Number 1", "nse.nsefo.orderentry.nnf.v9.51.ordernumber1", ftypes.DOUBLE, nil, nil, nil, "Order number of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_pre_open = ProtoField.new("Order Pre Open", "nse.nsefo.orderentry.nnf.v9.51.orderpreopen", ftypes.UINT16, {[0]="Normal Market Order", [1]="Preopen Session Order"}, base.DEC, 0x0004, "Order belongs to the pre open session")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_qty_limit = ProtoField.new("Order Qty Limit", "nse.nsefo.orderentry.nnf.v9.51.orderqtylimit", ftypes.DOUBLE, nil, nil, nil, "Maximum order quantity")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_type = ProtoField.new("Order Type", "nse.nsefo.orderentry.nnf.v9.51.ordertype", ftypes.INT16, nil, nil, nil, "Type of the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_type_1 = ProtoField.new("Order Type 1", "nse.nsefo.orderentry.nnf.v9.51.ordertype1", ftypes.INT16, nil, nil, nil, "Type of the first leg order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_type_2 = ProtoField.new("Order Type 2", "nse.nsefo.orderentry.nnf.v9.51.ordertype2", ftypes.INT16, nil, nil, nil, "Type of the leg order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_val_limit = ProtoField.new("Order Val Limit", "nse.nsefo.orderentry.nnf.v9.51.ordervallimit", ftypes.DOUBLE, nil, nil, nil, "Maximum order value")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.org_scope = ProtoField.new("Org Scope", "nse.nsefo.orderentry.nnf.v9.51.orgscope", ftypes.STRING, nil, nil, nil, "Reserved for future use")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.original_volume = ProtoField.new("Original Volume", "nse.nsefo.orderentry.nnf.v9.51.originalvolume", ftypes.INT32, nil, nil, nil, "Original quantity of the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.outage_status = ProtoField.new("Outage Status", "nse.nsefo.orderentry.nnf.v9.51.outagestatus", ftypes.INT16, nil, nil, nil, "Whether the outage is starting or ending")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.pan = ProtoField.new("Pan", "nse.nsefo.orderentry.nnf.v9.51.pan", ftypes.STRING, nil, nil, nil, "Permanent account number")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant = ProtoField.new("Participant", "nse.nsefo.orderentry.nnf.v9.51.participant", ftypes.STRING, nil, nil, nil, "Participant the trade is for")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_id = ProtoField.new("Participant Id", "nse.nsefo.orderentry.nnf.v9.51.participantid", ftypes.STRING, nil, nil, nil, "Identifier of the participant")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_name = ProtoField.new("Participant Name", "nse.nsefo.orderentry.nnf.v9.51.participantname", ftypes.STRING, nil, nil, nil, "Name of the participant")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_status = ProtoField.new("Participant Status", "nse.nsefo.orderentry.nnf.v9.51.participantstatus", ftypes.STRING, nil, nil, nil, "Status of the participant")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_type = ProtoField.new("Participant Type", "nse.nsefo.orderentry.nnf.v9.51.participanttype", ftypes.STRING, nil, nil, nil, "Type of participant the order belongs to")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_type_1 = ProtoField.new("Participant Type 1", "nse.nsefo.orderentry.nnf.v9.51.participanttype1", ftypes.STRING, nil, nil, nil, "Type of participant the first leg belongs to")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_update_date_time_utc = ProtoField.new("Participant Update Date Time", "nse.nsefo.orderentry.nnf.v9.51.participantupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the record was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_update_date_time = ProtoField.new("Participant Update Date Time", "nse.nsefo.orderentry.nnf.v9.51.participantupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the record was last updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.participate_in_market_index = ProtoField.new("Participate In Market Index", "nse.nsefo.orderentry.nnf.v9.51.participateinmarketindex", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Participates in the market index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.password = ProtoField.new("Password", "nse.nsefo.orderentry.nnf.v9.51.password", ftypes.STRING, nil, nil, nil, "Password of the user")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.permitted_to_trade = ProtoField.new("Permitted To Trade", "nse.nsefo.orderentry.nnf.v9.51.permittedtotrade", ftypes.INT16, nil, nil, nil, "Whether the security may be traded")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.pl_allowed = ProtoField.new("Pl Allowed", "nse.nsefo.orderentry.nnf.v9.51.plallowed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Position liquidation allowed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.pl_market_status_auction = ProtoField.new("Pl Market Status Auction", "nse.nsefo.orderentry.nnf.v9.51.plmarketstatusauction", ftypes.INT16, nil, nil, nil, "Status of the auction market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.pl_market_status_normal = ProtoField.new("Pl Market Status Normal", "nse.nsefo.orderentry.nnf.v9.51.plmarketstatusnormal", ftypes.INT16, nil, nil, nil, "Status of the normal market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.pl_market_status_oddlot = ProtoField.new("Pl Market Status Oddlot", "nse.nsefo.orderentry.nnf.v9.51.plmarketstatusoddlot", ftypes.INT16, nil, nil, nil, "Status of the odd lot market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.pl_market_status_spot = ProtoField.new("Pl Market Status Spot", "nse.nsefo.orderentry.nnf.v9.51.plmarketstatusspot", ftypes.INT16, nil, nil, nil, "Status of the spot market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.port = ProtoField.new("Port", "nse.nsefo.orderentry.nnf.v9.51.port", ftypes.INT32, nil, nil, nil, "Port number given by the exchange")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.portfolio = ProtoField.new("Portfolio", "nse.nsefo.orderentry.nnf.v9.51.portfolio", ftypes.STRING, nil, nil, nil, "Name of the portfolio")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.portfolio_data = ProtoField.new("Portfolio Data", "nse.nsefo.orderentry.nnf.v9.51.portfoliodata", ftypes.STRING, nil, nil, nil, "PORTFOLIO_DATA")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.pre_open = ProtoField.new("Pre Open", "nse.nsefo.orderentry.nnf.v9.51.preopen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Eligible for the pre open market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.prev_close = ProtoField.new("Prev Close", "nse.nsefo.orderentry.nnf.v9.51.prevclose", ftypes.INT32, nil, nil, nil, "Previous closing value")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.previous_close_price = ProtoField.new("Previous Close Price", "nse.nsefo.orderentry.nnf.v9.51.previouscloseprice", ftypes.DOUBLE, nil, nil, nil, "Previous closing price")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.price = ProtoField.new("Price", "nse.nsefo.orderentry.nnf.v9.51.price", ftypes.DOUBLE, nil, nil, nil, "New price of the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.price_1 = ProtoField.new("Price 1", "nse.nsefo.orderentry.nnf.v9.51.price1", ftypes.DOUBLE, nil, nil, nil, "Price of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.price_2 = ProtoField.new("Price 2", "nse.nsefo.orderentry.nnf.v9.51.price2", ftypes.DOUBLE, nil, nil, nil, "Price of the leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.price_diff = ProtoField.new("Price Diff", "nse.nsefo.orderentry.nnf.v9.51.pricediff", ftypes.DOUBLE, nil, nil, nil, "Price difference between the legs")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.pro_client_1 = ProtoField.new("Pro Client 1", "nse.nsefo.orderentry.nnf.v9.51.proclient1", ftypes.INT16, nil, nil, nil, "Whether the order is proprietary or for a client")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.pro_client_indicator = ProtoField.new("Pro Client Indicator", "nse.nsefo.orderentry.nnf.v9.51.proclientindicator", ftypes.INT16, nil, nil, nil, "Whether the order is proprietary or for a client")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.purpose_reserved_10 = ProtoField.new("Purpose Reserved 10", "nse.nsefo.orderentry.nnf.v9.51.purposereserved10", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.re_admission_date_utc = ProtoField.new("Re Admission Date", "nse.nsefo.orderentry.nnf.v9.51.readmissiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date the security was re admitted")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.re_admission_date = ProtoField.new("Re Admission Date", "nse.nsefo.orderentry.nnf.v9.51.readmissiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date the security was re admitted")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reason_code = ProtoField.new("Reason Code", "nse.nsefo.orderentry.nnf.v9.51.reasoncode", ftypes.INT16, nil, nil, nil, "Reason the give up was rejected")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reason_code_1 = ProtoField.new("Reason Code 1", "nse.nsefo.orderentry.nnf.v9.51.reasoncode1", ftypes.INT16, nil, nil, nil, "Reason the request was rejected or the order changed")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.record_date_utc = ProtoField.new("Record Date", "nse.nsefo.orderentry.nnf.v9.51.recorddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.record_date = ProtoField.new("Record Date", "nse.nsefo.orderentry.nnf.v9.51.recorddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference = ProtoField.new("Reference", "nse.nsefo.orderentry.nnf.v9.51.reference", ftypes.STRING, nil, nil, nil, "Reference supplied with the request")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_amount = ProtoField.new("Reference Price Amount", "nse.nsefo.orderentry.nnf.v9.51.referencepriceamount", ftypes.DOUBLE, nil, nil, nil, "Reference price of the contract, in paise")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_ca_level = ProtoField.new("Reference Price Ca Level", "nse.nsefo.orderentry.nnf.v9.51.referencepricecalevel", ftypes.INT16, nil, nil, nil, "Corporate action level of the contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_contract = ProtoField.new("Reference Price Contract", "nse.nsefo.orderentry.nnf.v9.51.referencepricecontract", ftypes.STRING, nil, nil, nil, "SEC_INFO: instrument name, symbol, series, expiry date, strike price, option type and corporate action level of the contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_expiry_date_utc = ProtoField.new("Reference Price Expiry Date", "nse.nsefo.orderentry.nnf.v9.51.referencepriceexpirydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Expiry date of the contract, seconds from 1980")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_expiry_date = ProtoField.new("Reference Price Expiry Date", "nse.nsefo.orderentry.nnf.v9.51.referencepriceexpirydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Expiry date of the contract, seconds from 1980")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_instrument_name = ProtoField.new("Reference Price Instrument Name", "nse.nsefo.orderentry.nnf.v9.51.referencepriceinstrumentname", ftypes.STRING, nil, nil, nil, "Instrument name of the contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_option_type = ProtoField.new("Reference Price Option Type", "nse.nsefo.orderentry.nnf.v9.51.referencepriceoptiontype", ftypes.STRING, nil, nil, nil, "Option type of the contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_record = ProtoField.new("Reference Price Record", "nse.nsefo.orderentry.nnf.v9.51.referencepricerecord", ftypes.STRING, nil, nil, nil, "TOKEN_AND_REF_PRICE: a contract, its token and its reference price")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_records = ProtoField.new("Reference Price Records", "nse.nsefo.orderentry.nnf.v9.51.referencepricerecords", ftypes.INT16, nil, nil, nil, "Number of the structure's ten token and reference price records that hold one")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_series = ProtoField.new("Reference Price Series", "nse.nsefo.orderentry.nnf.v9.51.referencepriceseries", ftypes.STRING, nil, nil, nil, "Series of the contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_strike_price = ProtoField.new("Reference Price Strike Price", "nse.nsefo.orderentry.nnf.v9.51.referencepricestrikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike price of the contract, in paise")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_symbol = ProtoField.new("Reference Price Symbol", "nse.nsefo.orderentry.nnf.v9.51.referencepricesymbol", ftypes.STRING, nil, nil, nil, "Symbol of the contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_token = ProtoField.new("Reference Price Token", "nse.nsefo.orderentry.nnf.v9.51.referencepricetoken", ftypes.INT32, nil, nil, nil, "Token number of the contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.remaining_volume = ProtoField.new("Remaining Volume", "nse.nsefo.orderentry.nnf.v9.51.remainingvolume", ftypes.INT32, nil, nil, nil, "Quantity still outstanding")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.remark = ProtoField.new("Remark", "nse.nsefo.orderentry.nnf.v9.51.remark", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.report_date_utc = ProtoField.new("Report Date", "nse.nsefo.orderentry.nnf.v9.51.reportdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date of the report")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.report_date = ProtoField.new("Report Date", "nse.nsefo.orderentry.nnf.v9.51.reportdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date of the report")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.report_header_body = ProtoField.new("Report Header Body", "nse.nsefo.orderentry.nnf.v9.51.reportheaderbody", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.report_statistics_body = ProtoField.new("Report Statistics Body", "nse.nsefo.orderentry.nnf.v9.51.reportstatisticsbody", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.report_trailer_body = ProtoField.new("Report Trailer Body", "nse.nsefo.orderentry.nnf.v9.51.reporttrailerbody", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.request_for_open_orders = ProtoField.new("Request For Open Orders", "nse.nsefo.orderentry.nnf.v9.51.requestforopenorders", ftypes.STRING, nil, nil, nil, "Whether open orders are also requested")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.requested_by = ProtoField.new("Requested By", "nse.nsefo.orderentry.nnf.v9.51.requestedby", ftypes.STRING, nil, nil, nil, "Which side requested the change")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_1 = ProtoField.new("Reserved 1", "nse.nsefo.orderentry.nnf.v9.51.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_10 = ProtoField.new("Reserved 10", "nse.nsefo.orderentry.nnf.v9.51.reserved10", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_112 = ProtoField.new("Reserved 112", "nse.nsefo.orderentry.nnf.v9.51.reserved112", ftypes.UINT16, nil, base.DEC, 0x0FFF, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_113 = ProtoField.new("Reserved 113", "nse.nsefo.orderentry.nnf.v9.51.reserved113", ftypes.UINT16, nil, base.DEC, 0x1FFF, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_12 = ProtoField.new("Reserved 12", "nse.nsefo.orderentry.nnf.v9.51.reserved12", ftypes.UINT16, nil, base.DEC, 0x0003, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_13 = ProtoField.new("Reserved 13", "nse.nsefo.orderentry.nnf.v9.51.reserved13", ftypes.UINT16, nil, base.DEC, 0x0007, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_14 = ProtoField.new("Reserved 14", "nse.nsefo.orderentry.nnf.v9.51.reserved14", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_145 = ProtoField.new("Reserved 145", "nse.nsefo.orderentry.nnf.v9.51.reserved145", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_16 = ProtoField.new("Reserved 16", "nse.nsefo.orderentry.nnf.v9.51.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_17 = ProtoField.new("Reserved 17", "nse.nsefo.orderentry.nnf.v9.51.reserved17", ftypes.UINT8, nil, base.DEC, 0x7F, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_2 = ProtoField.new("Reserved 2", "nse.nsefo.orderentry.nnf.v9.51.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_200 = ProtoField.new("Reserved 200", "nse.nsefo.orderentry.nnf.v9.51.reserved200", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_212 = ProtoField.new("Reserved 212", "nse.nsefo.orderentry.nnf.v9.51.reserved212", ftypes.UINT16, nil, base.DEC, 0x0FFE, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_24 = ProtoField.new("Reserved 24", "nse.nsefo.orderentry.nnf.v9.51.reserved24", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_25 = ProtoField.new("Reserved 25", "nse.nsefo.orderentry.nnf.v9.51.reserved25", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_26 = ProtoField.new("Reserved 26", "nse.nsefo.orderentry.nnf.v9.51.reserved26", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_32 = ProtoField.new("Reserved 32", "nse.nsefo.orderentry.nnf.v9.51.reserved32", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_34 = ProtoField.new("Reserved 34", "nse.nsefo.orderentry.nnf.v9.51.reserved34", ftypes.UINT8, nil, base.DEC, 0x0C, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_36 = ProtoField.new("Reserved 36", "nse.nsefo.orderentry.nnf.v9.51.reserved36", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_4 = ProtoField.new("Reserved 4", "nse.nsefo.orderentry.nnf.v9.51.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_5 = ProtoField.new("Reserved 5", "nse.nsefo.orderentry.nnf.v9.51.reserved5", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_52 = ProtoField.new("Reserved 52", "nse.nsefo.orderentry.nnf.v9.51.reserved52", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_60 = ProtoField.new("Reserved 60", "nse.nsefo.orderentry.nnf.v9.51.reserved60", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_68 = ProtoField.new("Reserved 68", "nse.nsefo.orderentry.nnf.v9.51.reserved68", ftypes.UINT8, nil, base.DEC, 0xE0, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_7 = ProtoField.new("Reserved 7", "nse.nsefo.orderentry.nnf.v9.51.reserved7", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_70 = ProtoField.new("Reserved 70", "nse.nsefo.orderentry.nnf.v9.51.reserved70", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_8 = ProtoField.new("Reserved 8", "nse.nsefo.orderentry.nnf.v9.51.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.response_order_number = ProtoField.new("Response Order Number", "nse.nsefo.orderentry.nnf.v9.51.responseordernumber", ftypes.DOUBLE, nil, nil, nil, "Order number the confirmation relates to")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.returned_request = ProtoField.new("Returned Request", "nse.nsefo.orderentry.nnf.v9.51.returnedrequest", ftypes.STRING, nil, nil, nil, "Body of the request as it was sent")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.returned_request_payload = ProtoField.new("Returned Request Payload", "nse.nsefo.orderentry.nnf.v9.51.returnedrequestpayload", ftypes.BYTES, nil, nil, nil, "Body of the request as it was sent, opaque")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.rights = ProtoField.new("Rights", "nse.nsefo.orderentry.nnf.v9.51.rights", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.risk_free_interest_rate = ProtoField.new("Risk Free Interest Rate", "nse.nsefo.orderentry.nnf.v9.51.riskfreeinterestrate", ftypes.INT32)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sec_info = ProtoField.new("Sec Info", "nse.nsefo.orderentry.nnf.v9.51.secinfo", ftypes.STRING, nil, nil, nil, "SEC_INFO")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "nse.nsefo.orderentry.nnf.v9.51.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.second_reserved_16 = ProtoField.new("Second Reserved 16", "nse.nsefo.orderentry.nnf.v9.51.secondreserved16", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.second_reserved_2 = ProtoField.new("Second Reserved 2", "nse.nsefo.orderentry.nnf.v9.51.secondreserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "nse.nsefo.orderentry.nnf.v9.51.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sector_name = ProtoField.new("Sector Name", "nse.nsefo.orderentry.nnf.v9.51.sectorname", ftypes.STRING, nil, nil, nil, "Name of the sector")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.security_eligibility_flags = ProtoField.new("Security Eligibility Flags", "nse.nsefo.orderentry.nnf.v9.51.securityeligibilityflags", ftypes.STRING, nil, nil, nil, "Whether the security is eligible in this market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.security_name = ProtoField.new("Security Name", "nse.nsefo.orderentry.nnf.v9.51.securityname", ftypes.STRING, nil, nil, nil, "Name of the security")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sell_account_number = ProtoField.new("Sell Account Number", "nse.nsefo.orderentry.nnf.v9.51.sellaccountnumber", ftypes.STRING, nil, nil, nil, "Account number on the sell side")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sell_broker_id = ProtoField.new("Sell Broker Id", "nse.nsefo.orderentry.nnf.v9.51.sellbrokerid", ftypes.STRING, nil, nil, nil, "Trading member Id on the sell side")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sell_open_close = ProtoField.new("Sell Open Close", "nse.nsefo.orderentry.nnf.v9.51.sellopenclose", ftypes.STRING, nil, nil, nil, "Whether the sell opens or closes a position")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sell_pan = ProtoField.new("Sell Pan", "nse.nsefo.orderentry.nnf.v9.51.sellpan", ftypes.STRING, nil, nil, nil, "Permanent account number on the sell side")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sequence_number = ProtoField.new("Sequence Number", "nse.nsefo.orderentry.nnf.v9.51.sequencenumber", ftypes.DOUBLE)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.series = ProtoField.new("Series", "nse.nsefo.orderentry.nnf.v9.51.series", ftypes.STRING, nil, nil, nil, "Series of the security")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.session_key = ProtoField.new("Session Key", "nse.nsefo.orderentry.nnf.v9.51.sessionkey", ftypes.STRING, nil, nil, nil, "Session key to be used for authentication")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.settlement_period = ProtoField.new("Settlement Period", "nse.nsefo.orderentry.nnf.v9.51.settlementperiod", ftypes.INT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.settlement_period_1 = ProtoField.new("Settlement Period 1", "nse.nsefo.orderentry.nnf.v9.51.settlementperiod1", ftypes.INT16, nil, nil, nil, "Settlement period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.settlor = ProtoField.new("Settlor", "nse.nsefo.orderentry.nnf.v9.51.settlor", ftypes.STRING, nil, nil, nil, "Settlor of the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.settlor_1 = ProtoField.new("Settlor 1", "nse.nsefo.orderentry.nnf.v9.51.settlor1", ftypes.STRING, nil, nil, nil, "Settlor of the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.show_index = ProtoField.new("Show Index", "nse.nsefo.orderentry.nnf.v9.51.showindex", ftypes.STRING, nil, nil, nil, "Whether the index is shown")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sixth_reserved_1 = ProtoField.new("Sixth Reserved 1", "nse.nsefo.orderentry.nnf.v9.51.sixthreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sl = ProtoField.new("Sl", "nse.nsefo.orderentry.nnf.v9.51.sl", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Stop loss order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.snap_quote_time = ProtoField.new("Snap Quote Time", "nse.nsefo.orderentry.nnf.v9.51.snapquotetime", ftypes.INT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.solicitor_period = ProtoField.new("Solicitor Period", "nse.nsefo.orderentry.nnf.v9.51.solicitorperiod", ftypes.INT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.solicitor_period_1 = ProtoField.new("Solicitor Period 1", "nse.nsefo.orderentry.nnf.v9.51.solicitorperiod1", ftypes.INT16, nil, nil, nil, "Solicitor period")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spd_ord_qty_buff = ProtoField.new("Spd Ord Qty Buff", "nse.nsefo.orderentry.nnf.v9.51.spdordqtybuff", ftypes.DOUBLE, nil, nil, nil, "Maximum spread order quantity the user may enter")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spd_ord_val_buff = ProtoField.new("Spd Ord Val Buff", "nse.nsefo.orderentry.nnf.v9.51.spdordvalbuff", ftypes.DOUBLE, nil, nil, nil, "Maximum spread order value the user may enter")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spd_stats_data = ProtoField.new("Spd Stats Data", "nse.nsefo.orderentry.nnf.v9.51.spdstatsdata", ftypes.STRING, nil, nil, nil, "SPD_STATS_DATA")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spot_market = ProtoField.new("Spot Market", "nse.nsefo.orderentry.nnf.v9.51.spotmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Eligible for the spot market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_order_body = ProtoField.new("Spread Order Body", "nse.nsefo.orderentry.nnf.v9.51.spreadorderbody", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_report_header_body = ProtoField.new("Spread Report Header Body", "nse.nsefo.orderentry.nnf.v9.51.spreadreportheaderbody", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_report_statistics_body = ProtoField.new("Spread Report Statistics Body", "nse.nsefo.orderentry.nnf.v9.51.spreadreportstatisticsbody", ftypes.STRING)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_bcast_destination = ProtoField.new("St Bcast Destination", "nse.nsefo.orderentry.nnf.v9.51.stbcastdestination", ftypes.STRING, nil, nil, nil, "Destinations the broadcast is intended for")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_broker_eligibility_per_mkt = ProtoField.new("St Broker Eligibility Per Mkt", "nse.nsefo.orderentry.nnf.v9.51.stbrokereligibilitypermkt", ftypes.STRING, nil, nil, nil, "Markets the trading member may place orders in")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_eligibility_indicators = ProtoField.new("St Eligibility Indicators", "nse.nsefo.orderentry.nnf.v9.51.steligibilityindicators", ftypes.STRING, nil, nil, nil, "Order attributes the security is eligible for")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_ex_market_status = ProtoField.new("St Ex Market Status", "nse.nsefo.orderentry.nnf.v9.51.stexmarketstatus", ftypes.STRING, nil, nil, nil, "ST_EX_MARKET_STATUS")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_market_status = ProtoField.new("St Market Status", "nse.nsefo.orderentry.nnf.v9.51.stmarketstatus", ftypes.STRING, nil, nil, nil, "ST_MARKET_STATUS")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_order_flags = ProtoField.new("St Order Flags", "nse.nsefo.orderentry.nnf.v9.51.storderflags", ftypes.STRING, nil, nil, nil, "Terms attached to the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_pl_market_status = ProtoField.new("St Pl Market Status", "nse.nsefo.orderentry.nnf.v9.51.stplmarketstatus", ftypes.STRING, nil, nil, nil, "ST_PL_MARKET_STATUS")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_purpose = ProtoField.new("St Purpose", "nse.nsefo.orderentry.nnf.v9.51.stpurpose", ftypes.STRING, nil, nil, nil, "Purpose flags of the security")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_sec_eligibility_per_mkt = ProtoField.new("St Sec Eligibility Per Mkt", "nse.nsefo.orderentry.nnf.v9.51.stseceligibilitypermkt", ftypes.STRING, nil, nil, nil, "ST_SEC_ELIGIBILITY_PER_MKT")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_sec_status_per_market = ProtoField.new("St Sec Status Per Market", "nse.nsefo.orderentry.nnf.v9.51.stsecstatuspermarket", ftypes.STRING, nil, nil, nil, "ST_SEC_STATUS_PER_MARKET")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_stock_eligible_indicators = ProtoField.new("St Stock Eligible Indicators", "nse.nsefo.orderentry.nnf.v9.51.ststockeligibleindicators", ftypes.STRING, nil, nil, nil, "Order attributes the security is eligible for")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.start = ProtoField.new("Start", "nse.nsefo.orderentry.nnf.v9.51.start", ftypes.INT32, nil, nil, nil, "Index at start")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.start_alpha_1 = ProtoField.new("Start Alpha 1", "nse.nsefo.orderentry.nnf.v9.51.startalpha1", ftypes.STRING, nil, nil, nil, "Start of the alpha range")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.static_cryptographic_iv = ProtoField.new("Static Cryptographic Iv", "nse.nsefo.orderentry.nnf.v9.51.staticcryptographiciv", ftypes.STRING, nil, nil, nil, "Fixed half of the initialisation vector")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.status = ProtoField.new("Status", "nse.nsefo.orderentry.nnf.v9.51.status", ftypes.INT16, nil, nil, nil, "Status of the security in this market")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.stpc = ProtoField.new("Stpc", "nse.nsefo.orderentry.nnf.v9.51.stpc", ftypes.UINT8, {[0]="Cancel Order Resulting In Self Trade By Exchange Default", [1]="Cancel Active Order Resulting In Self Trade"}, base.DEC, 0x10, "Self trade prevention check")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.stream_number = ProtoField.new("Stream Number", "nse.nsefo.orderentry.nnf.v9.51.streamnumber", ftypes.INT16, nil, nil, nil, "Impacted stream number, or zero when all streams are impacted")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.strike_price = ProtoField.new("Strike Price", "nse.nsefo.orderentry.nnf.v9.51.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike price of an option contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.strikeprice_1 = ProtoField.new("Strikeprice 1", "nse.nsefo.orderentry.nnf.v9.51.strikeprice1", ftypes.DOUBLE, nil, nil, nil, "Strike price of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.strikeprice_2 = ProtoField.new("Strikeprice 2", "nse.nsefo.orderentry.nnf.v9.51.strikeprice2", ftypes.DOUBLE, nil, nil, nil, "Strike price of the second leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.symbol = ProtoField.new("Symbol", "nse.nsefo.orderentry.nnf.v9.51.symbol", ftypes.STRING, nil, nil, nil, "Symbol of the underlying security")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.symbol_1 = ProtoField.new("Symbol 1", "nse.nsefo.orderentry.nnf.v9.51.symbol1", ftypes.STRING, nil, nil, nil, "Symbol of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.symbol_2 = ProtoField.new("Symbol 2", "nse.nsefo.orderentry.nnf.v9.51.symbol2", ftypes.STRING, nil, nil, nil, "Symbol of the second leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.tandem = ProtoField.new("Tandem", "nse.nsefo.orderentry.nnf.v9.51.tandem", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Destined for Tandem")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.third_reserved_1 = ProtoField.new("Third Reserved 1", "nse.nsefo.orderentry.nnf.v9.51.thirdreserved1", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.third_reserved_16 = ProtoField.new("Third Reserved 16", "nse.nsefo.orderentry.nnf.v9.51.thirdreserved16", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.tick_size = ProtoField.new("Tick Size", "nse.nsefo.orderentry.nnf.v9.51.ticksize", ftypes.INT32)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.time_stamp_1_utc = ProtoField.new("Time Stamp 1", "nse.nsefo.orderentry.nnf.v9.51.timestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Current time in jiffies from the host, 65536 jiffies to the second")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.time_stamp_1 = ProtoField.new("Time Stamp 1", "nse.nsefo.orderentry.nnf.v9.51.timestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Current time in jiffies from the host, 65536 jiffies to the second")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.time_stamp_2 = ProtoField.new("Time Stamp 2", "nse.nsefo.orderentry.nnf.v9.51.timestamp2", ftypes.UINT64, nil, nil, nil, "Number of the machine the packet came from")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.token = ProtoField.new("Token", "nse.nsefo.orderentry.nnf.v9.51.token", ftypes.INT32, nil, nil, nil, "Token number of the contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.token_1 = ProtoField.new("Token 1", "nse.nsefo.orderentry.nnf.v9.51.token1", ftypes.INT32, nil, nil, nil, "Token number of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.token_2 = ProtoField.new("Token 2", "nse.nsefo.orderentry.nnf.v9.51.token2", ftypes.INT32, nil, nil, nil, "Token number of the leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.token_and_eligibility = ProtoField.new("Token And Eligibility", "nse.nsefo.orderentry.nnf.v9.51.tokenandeligibility", ftypes.STRING, nil, nil, nil, "TOKEN_AND_ELIGIBILITY")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.token_no = ProtoField.new("Token No", "nse.nsefo.orderentry.nnf.v9.51.tokenno", ftypes.INT32, nil, nil, nil, "Token number of the contract the order was placed for")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_quantity_traded_long = ProtoField.new("Total Quantity Traded Long", "nse.nsefo.orderentry.nnf.v9.51.totalquantitytradedlong", ftypes.INT64, nil, nil, nil, "Total quantity traded")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_quantity_traded_short = ProtoField.new("Total Quantity Traded Short", "nse.nsefo.orderentry.nnf.v9.51.totalquantitytradedshort", ftypes.UINT32, nil, nil, nil, "Total quantity traded")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_trades = ProtoField.new("Total Trades", "nse.nsefo.orderentry.nnf.v9.51.totaltrades", ftypes.DOUBLE, nil, nil, nil, "Total number of trades")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_value_traded = ProtoField.new("Total Value Traded", "nse.nsefo.orderentry.nnf.v9.51.totalvaluetraded", ftypes.DOUBLE)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_vol_remaining_1 = ProtoField.new("Total Vol Remaining 1", "nse.nsefo.orderentry.nnf.v9.51.totalvolremaining1", ftypes.INT32, nil, nil, nil, "Total quantity still outstanding")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_vol_remaining_2 = ProtoField.new("Total Vol Remaining 2", "nse.nsefo.orderentry.nnf.v9.51.totalvolremaining2", ftypes.INT32, nil, nil, nil, "Total quantity still outstanding")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_volume_remaining = ProtoField.new("Total Volume Remaining", "nse.nsefo.orderentry.nnf.v9.51.totalvolumeremaining", ftypes.INT32, nil, nil, nil, "Total quantity still outstanding")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trade_book_type = ProtoField.new("Trade Book Type", "nse.nsefo.orderentry.nnf.v9.51.tradebooktype", ftypes.STRING, nil, nil, nil, "Book the order belongs to")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.traded = ProtoField.new("Traded", "nse.nsefo.orderentry.nnf.v9.51.traded", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Order has traded at least partly")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trader_id = ProtoField.new("Trader Id", "nse.nsefo.orderentry.nnf.v9.51.traderid", ftypes.INT32, nil, nil, nil, "Trader Id of the connected user")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trader_id_1 = ProtoField.new("Trader Id 1", "nse.nsefo.orderentry.nnf.v9.51.traderid1", ftypes.INT32, nil, nil, nil, "User Id that entered the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trader_name = ProtoField.new("Trader Name", "nse.nsefo.orderentry.nnf.v9.51.tradername", ftypes.STRING, nil, nil, nil, "Name of the trader")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trader_number = ProtoField.new("Trader Number", "nse.nsefo.orderentry.nnf.v9.51.tradernumber", ftypes.INT32, nil, nil, nil, "User Id that entered the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trader_work_station = ProtoField.new("Trader Work Station", "nse.nsefo.orderentry.nnf.v9.51.traderworkstation", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Destined for the trader workstation")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.transaction_code = ProtoField.new("Transaction Code", "nse.nsefo.orderentry.nnf.v9.51.transactioncode", ftypes.INT16, nil, nil, nil, "Transaction code of the record carried")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trd_mod_cxl_bit = ProtoField.new("Trd Mod Cxl Bit", "nse.nsefo.orderentry.nnf.v9.51.trdmodcxlbit", ftypes.STRING, nil, nil, nil, "Trade modify and cancel permission")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trigger_price = ProtoField.new("Trigger Price", "nse.nsefo.orderentry.nnf.v9.51.triggerprice", ftypes.DOUBLE, nil, nil, nil, "Price at which a stop loss order triggers")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trigger_price_1 = ProtoField.new("Trigger Price 1", "nse.nsefo.orderentry.nnf.v9.51.triggerprice1", ftypes.DOUBLE, nil, nil, nil, "Price at which a stop loss order triggers")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trigger_price_2 = ProtoField.new("Trigger Price 2", "nse.nsefo.orderentry.nnf.v9.51.triggerprice2", ftypes.DOUBLE, nil, nil, nil, "Price at which a stop loss order triggers")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.update_portfolio = ProtoField.new("Update Portfolio", "nse.nsefo.orderentry.nnf.v9.51.updateportfolio", ftypes.STRING, nil, nil, nil, "Whether the portfolio is to be updated")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_id = ProtoField.new("User Id", "nse.nsefo.orderentry.nnf.v9.51.userid", ftypes.INT32, nil, nil, nil, "Id of the user signing on")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_limits = ProtoField.new("User Limits", "nse.nsefo.orderentry.nnf.v9.51.userlimits", ftypes.STRING, nil, nil, nil, "USER_LIMITS")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_name = ProtoField.new("User Name", "nse.nsefo.orderentry.nnf.v9.51.username", ftypes.STRING, nil, nil, nil, "Name of the user")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_buy_value_limit = ProtoField.new("User Order Buy Value Limit", "nse.nsefo.orderentry.nnf.v9.51.userorderbuyvaluelimit", ftypes.DOUBLE)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_sell_value_limit = ProtoField.new("User Order Sell Value Limit", "nse.nsefo.orderentry.nnf.v9.51.userordersellvaluelimit", ftypes.DOUBLE)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_used_buy_value_limit = ProtoField.new("User Order Used Buy Value Limit", "nse.nsefo.orderentry.nnf.v9.51.userorderusedbuyvaluelimit", ftypes.DOUBLE, nil, nil, nil, "User order buy value limit used")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_used_sell_value_limit = ProtoField.new("User Order Used Sell Value Limit", "nse.nsefo.orderentry.nnf.v9.51.userorderusedsellvaluelimit", ftypes.DOUBLE, nil, nil, nil, "User order sell value limit used")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_type = ProtoField.new("User Type", "nse.nsefo.orderentry.nnf.v9.51.usertype", ftypes.INT16, nil, nil, nil, "Type of the user")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.version_number = ProtoField.new("Version Number", "nse.nsefo.orderentry.nnf.v9.51.versionnumber", ftypes.INT32, nil, nil, nil, "Version number of the front end")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume = ProtoField.new("Volume", "nse.nsefo.orderentry.nnf.v9.51.volume", ftypes.INT32, nil, nil, nil, "Quantity of the order")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_1 = ProtoField.new("Volume 1", "nse.nsefo.orderentry.nnf.v9.51.volume1", ftypes.INT32, nil, nil, nil, "Quantity of the first leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_2 = ProtoField.new("Volume 2", "nse.nsefo.orderentry.nnf.v9.51.volume2", ftypes.INT32, nil, nil, nil, "Quantity of the leg")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_filled_today = ProtoField.new("Volume Filled Today", "nse.nsefo.orderentry.nnf.v9.51.volumefilledtoday", ftypes.INT32, nil, nil, nil, "Quantity traded today")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_filled_today_1 = ProtoField.new("Volume Filled Today 1", "nse.nsefo.orderentry.nnf.v9.51.volumefilledtoday1", ftypes.INT32, nil, nil, nil, "Quantity traded today")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_filled_today_2 = ProtoField.new("Volume Filled Today 2", "nse.nsefo.orderentry.nnf.v9.51.volumefilledtoday2", ftypes.INT32, nil, nil, nil, "Quantity traded today")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_freeze_percent = ProtoField.new("Volume Freeze Percent", "nse.nsefo.orderentry.nnf.v9.51.volumefreezepercent", ftypes.INT16, nil, nil, nil, "Volume freeze percentage")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.warning_percent = ProtoField.new("Warning Percent", "nse.nsefo.orderentry.nnf.v9.51.warningpercent", ftypes.INT16, nil, nil, nil, "Warning percentage")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.warning_quantity = ProtoField.new("Warning Quantity", "nse.nsefo.orderentry.nnf.v9.51.warningquantity", ftypes.INT32, nil, nil, nil, "Quantity above which a warning is raised")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ws_class_name = ProtoField.new("Ws Class Name", "nse.nsefo.orderentry.nnf.v9.51.wsclassname", ftypes.STRING, nil, nil, nil, "Workstation class name")

-- Nse NseFo OrderEntry Nnf 9.51 Framing
omi_nse_nsefo_orderentry_nnf_v9_51.fields.client_message = ProtoField.new("Client Message", "nse.nsefo.orderentry.nnf.v9.51.clientmessage", ftypes.STRING, nil, nil, nil, "Nnf interactive message sent by the firm")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.client_packet = ProtoField.new("Client Packet", "nse.nsefo.orderentry.nnf.v9.51.clientpacket", ftypes.STRING, nil, nil, nil, "Nnf Tcp block of one or more messages sent by the firm")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.message_header = ProtoField.new("Message Header", "nse.nsefo.orderentry.nnf.v9.51.messageheader", ftypes.STRING, nil, nil, nil, "MESSAGE_HEADER")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.server_message = ProtoField.new("Server Message", "nse.nsefo.orderentry.nnf.v9.51.servermessage", ftypes.STRING, nil, nil, nil, "Nnf interactive message sent by the exchange")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.server_packet = ProtoField.new("Server Packet", "nse.nsefo.orderentry.nnf.v9.51.serverpacket", ftypes.STRING, nil, nil, nil, "Nnf Tcp block of one or more messages sent by the exchange")

-- Nse NseFo OrderEntry 9.51 Application Messages
omi_nse_nsefo_orderentry_nnf_v9_51.fields.box_sign_off_message = ProtoField.new("Box Sign Off Message", "nse.nsefo.orderentry.nnf.v9.51.boxsignoffmessage", ftypes.STRING, nil, nil, nil, "Signs the box off the gateway server")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.box_sign_on_request_in_message = ProtoField.new("Box Sign On Request In Message", "nse.nsefo.orderentry.nnf.v9.51.boxsignonrequestinmessage", ftypes.STRING, nil, nil, nil, "Signs the box on to the allocated gateway server")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.box_sign_on_request_out_message = ProtoField.new("Box Sign On Request Out Message", "nse.nsefo.orderentry.nnf.v9.51.boxsignonrequestoutmessage", ftypes.STRING, nil, nil, nil, "Confirms the box sign on")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_order_value_limit_update_message = ProtoField.new("Branch Order Value Limit Update Message", "nse.nsefo.orderentry.nnf.v9.51.branchordervaluelimitupdatemessage", ftypes.STRING, nil, nil, nil, "Sets the buy and sell value limits for a branch")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_order_value_limit_update_response_message = ProtoField.new("Branch Order Value Limit Update Response Message", "nse.nsefo.orderentry.nnf.v9.51.branchordervaluelimitupdateresponsemessage", ftypes.STRING, nil, nil, nil, "Confirms the buy and sell value limits set for a branch")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.broadcast_journal_vct_message = ProtoField.new("Broadcast Journal Vct Message", "nse.nsefo.orderentry.nnf.v9.51.broadcastjournalvctmessage", ftypes.STRING, nil, nil, nil, "Carries a general message broadcast to the trading terminals; BCAST_MKT_ORD_RSTRCTN_MSG (6532) is sent in this structure when the preopen market order entry restriction period begins")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.collateral_user_status_change_request_message = ProtoField.new("Collateral User Status Change Request Message", "nse.nsefo.orderentry.nnf.v9.51.collateraluserstatuschangerequestmessage", ftypes.STRING, nil, nil, nil, "Changes the collateral status of a user")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.collateral_user_status_change_response_message = ProtoField.new("Collateral User Status Change Response Message", "nse.nsefo.orderentry.nnf.v9.51.collateraluserstatuschangeresponsemessage", ftypes.STRING, nil, nil, nil, "Confirms the collateral status change")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.contingency_broadcast_message = ProtoField.new("Contingency Broadcast Message", "nse.nsefo.orderentry.nnf.v9.51.contingencybroadcastmessage", ftypes.STRING, nil, nil, nil, "Signals the start or end of an outage on one or all matching engine streams")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.control_message_to_trader_message = ProtoField.new("Control Message To Trader Message", "nse.nsefo.orderentry.nnf.v9.51.controlmessagetotradermessage", ftypes.STRING, nil, nil, nil, "Interactive message sent to the trader from Nse Control")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.dealer_limit_update_message = ProtoField.new("Dealer Limit Update Message", "nse.nsefo.orderentry.nnf.v9.51.dealerlimitupdatemessage", ftypes.STRING, nil, nil, nil, "Carries the dealer order quantity and value limits")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_request_message = ProtoField.new("Download Request Message", "nse.nsefo.orderentry.nnf.v9.51.downloadrequestmessage", ftypes.STRING, nil, nil, nil, "Requests the message download for one stream")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.enhanced_market_statistics_report_message = ProtoField.new("Enhanced Market Statistics Report Message", "nse.nsefo.orderentry.nnf.v9.51.enhancedmarketstatisticsreportmessage", ftypes.STRING, nil, nil, nil, "Enhanced bhavcopy market statistics records")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.error_response_message = ProtoField.new("Error Response Message", "nse.nsefo.orderentry.nnf.v9.51.errorresponsemessage", ftypes.STRING, nil, nil, nil, "Describes an error returned for a request")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.exchange_portfolio_request_message = ProtoField.new("Exchange Portfolio Request Message", "nse.nsefo.orderentry.nnf.v9.51.exchangeportfoliorequestmessage", ftypes.STRING, nil, nil, nil, "Requests the exchange defined portfolios updated since a time")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.exchange_portfolio_response_message = ProtoField.new("Exchange Portfolio Response Message", "nse.nsefo.orderentry.nnf.v9.51.exchangeportfolioresponsemessage", ftypes.STRING, nil, nil, nil, "Exchange defined portfolios, up to fifteen a packet")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.gateway_router_request_message = ProtoField.new("Gateway Router Request Message", "nse.nsefo.orderentry.nnf.v9.51.gatewayrouterrequestmessage", ftypes.STRING, nil, nil, nil, "Asks the gateway router which gateway server to connect to")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.gateway_router_response_message = ProtoField.new("Gateway Router Response Message", "nse.nsefo.orderentry.nnf.v9.51.gatewayrouterresponsemessage", ftypes.STRING, nil, nil, nil, "Returns the allocated gateway server and the keys used to encrypt the session")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.giveup_confirmation_message = ProtoField.new("Giveup Confirmation Message", "nse.nsefo.orderentry.nnf.v9.51.giveupconfirmationmessage", ftypes.STRING, nil, nil, nil, "Confirms or rejects a give up of a trade to another trading member. Transaction Code in the header names which")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.global_contracts_message = ProtoField.new("Global Contracts Message", "nse.nsefo.orderentry.nnf.v9.51.globalcontractsmessage", ftypes.STRING, nil, nil, nil, "Carries the values of a global contract")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.global_indices_message = ProtoField.new("Global Indices Message", "nse.nsefo.orderentry.nnf.v9.51.globalindicesmessage", ftypes.STRING, nil, nil, nil, "Carries the values of a global index")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.industry_index_report_message = ProtoField.new("Industry Index Report Message", "nse.nsefo.orderentry.nnf.v9.51.industryindexreportmessage", ftypes.STRING, nil, nil, nil, "Bhavcopy industry index report")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_master_change_message = ProtoField.new("Instrument Master Change Message", "nse.nsefo.orderentry.nnf.v9.51.instrumentmasterchangemessage", ftypes.STRING, nil, nil, nil, "Broadcasts a change to the instrument master")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.invalid_message_length_response_message = ProtoField.new("Invalid Message Length Response Message", "nse.nsefo.orderentry.nnf.v9.51.invalidmessagelengthresponsemessage", ftypes.STRING, nil, nil, nil, "Returns a request sent with a message length the host does not expect")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.kill_switch_request_message = ProtoField.new("Kill Switch Request Message", "nse.nsefo.orderentry.nnf.v9.51.killswitchrequestmessage", ftypes.STRING, nil, nil, nil, "Cancels all of a trader's orders, or all on one contract, carried in the shared order entry structure")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_index_report_message = ProtoField.new("Market Index Report Message", "nse.nsefo.orderentry.nnf.v9.51.marketindexreportmessage", ftypes.STRING, nil, nil, nil, "Bhavcopy market index report")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_statistics_report_message = ProtoField.new("Market Statistics Report Message", "nse.nsefo.orderentry.nnf.v9.51.marketstatisticsreportmessage", ftypes.STRING, nil, nil, nil, "Bhavcopy header, market statistics records or trailer. Message Type selects which")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.message_record_message = ProtoField.new("Message Record Message", "nse.nsefo.orderentry.nnf.v9.51.messagerecordmessage", ftypes.STRING, nil, nil, nil, "Carries one downloaded message wrapped in a second message header")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.normal_order_limit_update_message = ProtoField.new("Normal Order Limit Update Message", "nse.nsefo.orderentry.nnf.v9.51.normalorderlimitupdatemessage", ftypes.STRING, nil, nil, nil, "Sets the order quantity and value limits for a user")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_cancellation_confirmation_message = ProtoField.new("Order Cancellation Confirmation Message", "nse.nsefo.orderentry.nnf.v9.51.ordercancellationconfirmationmessage", ftypes.STRING, nil, nil, nil, "Confirms an order cancellation. Message Length selects the ordinary or the two and three leg layout")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_cancellation_request_message = ProtoField.new("Order Cancellation Request Message", "nse.nsefo.orderentry.nnf.v9.51.ordercancellationrequestmessage", ftypes.STRING, nil, nil, nil, "Order cancellation request, carried in the shared order entry structure")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_confirmation_message = ProtoField.new("Order Confirmation Message", "nse.nsefo.orderentry.nnf.v9.51.orderconfirmationmessage", ftypes.STRING, nil, nil, nil, "Order entry confirmation, carried in the shared order entry structure")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_entry_request_message = ProtoField.new("Order Entry Request Message", "nse.nsefo.orderentry.nnf.v9.51.orderentryrequestmessage", ftypes.STRING, nil, nil, nil, "Order entry request, carried in the shared order entry structure")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_modification_confirmation_message = ProtoField.new("Order Modification Confirmation Message", "nse.nsefo.orderentry.nnf.v9.51.ordermodificationconfirmationmessage", ftypes.STRING, nil, nil, nil, "Order modification confirmation, carried in the shared order entry structure")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_modification_request_message = ProtoField.new("Order Modification Request Message", "nse.nsefo.orderentry.nnf.v9.51.ordermodificationrequestmessage", ftypes.STRING, nil, nil, nil, "Order modification request, carried in the shared order entry structure")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_response_message = ProtoField.new("Order Response Message", "nse.nsefo.orderentry.nnf.v9.51.orderresponsemessage", ftypes.STRING, nil, nil, nil, "Price confirmation, modification and cancellation rejections, freeze, order error and batch cancellation, all carried in the shared order entry structure. Transaction Code in the header names the response")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_master_change_message = ProtoField.new("Participant Master Change Message", "nse.nsefo.orderentry.nnf.v9.51.participantmasterchangemessage", ftypes.STRING, nil, nil, nil, "Broadcasts a change to the participant master")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.price_modification_message = ProtoField.new("Price Modification Message", "nse.nsefo.orderentry.nnf.v9.51.pricemodificationmessage", ftypes.STRING, nil, nil, nil, "Modifies the price of a live order, and its acknowledgement")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reset_user_password_message = ProtoField.new("Reset User Password Message", "nse.nsefo.orderentry.nnf.v9.51.resetuserpasswordmessage", ftypes.STRING, nil, nil, nil, "Requests a reset of the user password")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reset_user_password_response_message = ProtoField.new("Reset User Password Response Message", "nse.nsefo.orderentry.nnf.v9.51.resetuserpasswordresponsemessage", ftypes.STRING, nil, nil, nil, "Confirms a reset of the user password")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sector_index_report_message = ProtoField.new("Sector Index Report Message", "nse.nsefo.orderentry.nnf.v9.51.sectorindexreportmessage", ftypes.STRING, nil, nil, nil, "Bhavcopy sector index report")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.secure_box_registration_request_in_message = ProtoField.new("Secure Box Registration Request In Message", "nse.nsefo.orderentry.nnf.v9.51.secureboxregistrationrequestinmessage", ftypes.STRING, nil, nil, nil, "Registers the box with the allocated gateway server")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.security_master_change_message = ProtoField.new("Security Master Change Message", "nse.nsefo.orderentry.nnf.v9.51.securitymasterchangemessage", ftypes.STRING, nil, nil, nil, "Broadcasts a change to the security master, and periodically the securities changed during the day")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.security_status_change_message = ProtoField.new("Security Status Change Message", "nse.nsefo.orderentry.nnf.v9.51.securitystatuschangemessage", ftypes.STRING, nil, nil, nil, "Broadcasts the status of securities across markets, and in pre open")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sign_off_request_out_message = ProtoField.new("Sign Off Request Out Message", "nse.nsefo.orderentry.nnf.v9.51.signoffrequestoutmessage", ftypes.STRING, nil, nil, nil, "Breaks the virtual circuit between the host and the front end")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sign_on_request_in_message = ProtoField.new("Sign On Request In Message", "nse.nsefo.orderentry.nnf.v9.51.signonrequestinmessage", ftypes.STRING, nil, nil, nil, "Logs a trader on to the trading system")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sign_on_request_out_message = ProtoField.new("Sign On Request Out Message", "nse.nsefo.orderentry.nnf.v9.51.signonrequestoutmessage", ftypes.STRING, nil, nil, nil, "Confirms that the trader has been signed on")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_bhavcopy_message = ProtoField.new("Spread Bhavcopy Message", "nse.nsefo.orderentry.nnf.v9.51.spreadbhavcopymessage", ftypes.STRING, nil, nil, nil, "Spread bhavcopy header, spread statistics records or trailer. Message Type selects which")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_order_entry_message = ProtoField.new("Spread Order Entry Message", "nse.nsefo.orderentry.nnf.v9.51.spreadorderentrymessage", ftypes.STRING, nil, nil, nil, "Spread and 2L and 3L order entry, modification and cancellation requests, carried in the shared spread structure. Transaction Code in the header names the operation")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_order_limit_update_message = ProtoField.new("Spread Order Limit Update Message", "nse.nsefo.orderentry.nnf.v9.51.spreadorderlimitupdatemessage", ftypes.STRING, nil, nil, nil, "Carries the spread order quantity and value limits")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_order_response_message = ProtoField.new("Spread Order Response Message", "nse.nsefo.orderentry.nnf.v9.51.spreadorderresponsemessage", ftypes.STRING, nil, nil, nil, "Spread and 2L and 3L order confirmations, cancellation and modification confirmations and rejections, errors and batch cancellation, all carried in the shared spread structure. Transaction Code in the header names the response")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.system_information_in_message = ProtoField.new("System Information In Message", "nse.nsefo.orderentry.nnf.v9.51.systeminformationinmessage", ftypes.STRING, nil, nil, nil, "Requests the system information of the trading system")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.system_information_out_message = ProtoField.new("System Information Out Message", "nse.nsefo.orderentry.nnf.v9.51.systeminformationoutmessage", ftypes.STRING, nil, nil, nil, "Carries the system information of the trading system")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trade_confirmation_message = ProtoField.new("Trade Confirmation Message", "nse.nsefo.orderentry.nnf.v9.51.tradeconfirmationmessage", ftypes.STRING, nil, nil, nil, "Trade confirmation, stop loss trigger notification, and trade cancellation and modification confirmations and rejections. Transaction Code in the header names the operation")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trade_inquiry_message = ProtoField.new("Trade Inquiry Message", "nse.nsefo.orderentry.nnf.v9.51.tradeinquirymessage", ftypes.STRING, nil, nil, nil, "Trade modification and cancellation requests in the shared trade structure, which the exchange also answers in (TRADE_CANCEL_OUT 5441, TRADE_ERROR 2223). Transaction Code in the header names the operation")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.update_local_database_data_message = ProtoField.new("Update Local Database Data Message", "nse.nsefo.orderentry.nnf.v9.51.updatelocaldatabasedatamessage", ftypes.STRING, nil, nil, nil, "Carries one local database record wrapped in an inner header")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.update_local_database_header_message = ProtoField.new("Update Local Database Header Message", "nse.nsefo.orderentry.nnf.v9.51.updatelocaldatabaseheadermessage", ftypes.STRING, nil, nil, nil, "Opens the local database download")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.update_local_database_in_message = ProtoField.new("Update Local Database In Message", "nse.nsefo.orderentry.nnf.v9.51.updatelocaldatabaseinmessage", ftypes.STRING, nil, nil, nil, "Requests the local database download of contracts and participants")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.update_local_database_trailer_message = ProtoField.new("Update Local Database Trailer Message", "nse.nsefo.orderentry.nnf.v9.51.updatelocaldatabasetrailermessage", ftypes.STRING, nil, nil, nil, "Closes the local database download")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_address_unlock_approve_message = ProtoField.new("User Address Unlock Approve Message", "nse.nsefo.orderentry.nnf.v9.51.useraddressunlockapprovemessage", ftypes.STRING, nil, nil, nil, "Approves the unlock of a user address")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_address_unlock_confirm_message = ProtoField.new("User Address Unlock Confirm Message", "nse.nsefo.orderentry.nnf.v9.51.useraddressunlockconfirmmessage", ftypes.STRING, nil, nil, nil, "Confirms that the unlock request was received")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_address_unlock_request_message = ProtoField.new("User Address Unlock Request Message", "nse.nsefo.orderentry.nnf.v9.51.useraddressunlockrequestmessage", ftypes.STRING, nil, nil, nil, "Requests that a locked user address be unlocked")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_limit_update_message = ProtoField.new("User Order Limit Update Message", "nse.nsefo.orderentry.nnf.v9.51.userorderlimitupdatemessage", ftypes.STRING, nil, nil, nil, "Carries the branch and user order value limits")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_value_limit_update_message = ProtoField.new("User Order Value Limit Update Message", "nse.nsefo.orderentry.nnf.v9.51.userordervaluelimitupdatemessage", ftypes.STRING, nil, nil, nil, "Sets the buy and sell order value limits for a user")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_trade_modify_cancel_status_change_request_message = ProtoField.new("User Trade Modify Cancel Status Change Request Message", "nse.nsefo.orderentry.nnf.v9.51.usertrademodifycancelstatuschangerequestmessage", ftypes.STRING, nil, nil, nil, "Changes whether a user may modify or cancel trades")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_trade_modify_cancel_status_change_response_message = ProtoField.new("User Trade Modify Cancel Status Change Response Message", "nse.nsefo.orderentry.nnf.v9.51.usertrademodifycancelstatuschangeresponsemessage", ftypes.STRING, nil, nil, nil, "Confirms the trade modify and cancel permission change")

-- Nse NseFo OrderEntry 9.51 Session Messages
omi_nse_nsefo_orderentry_nnf_v9_51.fields.header_record_message = ProtoField.new("Header Record Message", "nse.nsefo.orderentry.nnf.v9.51.headerrecordmessage", ftypes.BYTES, nil, nil, nil, "Opens the message download for a stream")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "nse.nsefo.orderentry.nnf.v9.51.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Either side keeps the connection alive")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.secure_box_registration_response_out_message = ProtoField.new("Secure Box Registration Response Out Message", "nse.nsefo.orderentry.nnf.v9.51.secureboxregistrationresponseoutmessage", ftypes.BYTES, nil, nil, nil, "Confirms the box registration, carrying only the message header")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.sign_off_request_in_message = ProtoField.new("Sign Off Request In Message", "nse.nsefo.orderentry.nnf.v9.51.signoffrequestinmessage", ftypes.BYTES, nil, nil, nil, "A trader signs off")
omi_nse_nsefo_orderentry_nnf_v9_51.fields.trailer_record_message = ProtoField.new("Trailer Record Message", "nse.nsefo.orderentry.nnf.v9.51.trailerrecordmessage", ftypes.BYTES, nil, nil, nil, "Signals the message download is complete for a stream")

-- Nse NseFo OrderEntry Nnf 9.51 Generated Fields
omi_nse_nsefo_orderentry_nnf_v9_51.fields.bcast_index_map_details_index = ProtoField.new("Bcast Index Map Details Index", "nse.nsefo.orderentry.nnf.v9.51.bcastindexmapdetailsindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_limits_index = ProtoField.new("Branch Limits Index", "nse.nsefo.orderentry.nnf.v9.51.branchlimitsindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_index_details_index = ProtoField.new("Download Index Details Index", "nse.nsefo.orderentry.nnf.v9.51.downloadindexdetailsindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.enhncd_mkt_stats_data_index = ProtoField.new("Enhncd Mkt Stats Data Index", "nse.nsefo.orderentry.nnf.v9.51.enhncdmktstatsdataindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.index_data_index = ProtoField.new("Index Data Index", "nse.nsefo.orderentry.nnf.v9.51.indexdataindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.industry_index_index = ProtoField.new("Industry Index Index", "nse.nsefo.orderentry.nnf.v9.51.industryindexindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_user_index = ProtoField.new("Instrument User Index", "nse.nsefo.orderentry.nnf.v9.51.instrumentuserindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.mkt_stats_data_index = ProtoField.new("Mkt Stats Data Index", "nse.nsefo.orderentry.nnf.v9.51.mktstatsdataindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.ms_spd_leg_info_index = ProtoField.new("Ms Spd Leg Info Index", "nse.nsefo.orderentry.nnf.v9.51.msspdleginfoindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.portfolio_data_index = ProtoField.new("Portfolio Data Index", "nse.nsefo.orderentry.nnf.v9.51.portfoliodataindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_record_index = ProtoField.new("Reference Price Record Index", "nse.nsefo.orderentry.nnf.v9.51.referencepricerecordindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.spd_stats_data_index = ProtoField.new("Spd Stats Data Index", "nse.nsefo.orderentry.nnf.v9.51.spdstatsdataindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_sec_eligibility_per_mkt_index = ProtoField.new("St Sec Eligibility Per Mkt Index", "nse.nsefo.orderentry.nnf.v9.51.stseceligibilitypermktindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_sec_status_per_market_index = ProtoField.new("St Sec Status Per Market Index", "nse.nsefo.orderentry.nnf.v9.51.stsecstatuspermarketindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.token_and_eligibility_index = ProtoField.new("Token And Eligibility Index", "nse.nsefo.orderentry.nnf.v9.51.tokenandeligibilityindex", ftypes.UINT16)
omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_limits_index = ProtoField.new("User Limits Index", "nse.nsefo.orderentry.nnf.v9.51.userlimitsindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded = ProtoExpert.new("nse.nsefo.orderentry.nnf.v9.51.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes = ProtoExpert.new("nse.nsefo.orderentry.nnf.v9.51.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nse_nsefo_orderentry_nnf_v9_51.experts.message_length_too_small = ProtoExpert.new("nse.nsefo.orderentry.nnf.v9.51.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nse NseFo OrderEntry Nnf 9.51 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nse_nsefo_orderentry_nnf_v9_51.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nse_nsefo_orderentry_nnf_v9_51.zone_offset = 0

-- assumed connection role
local role_enum = {
  { 1, "Resolve from the conversation", 0 },
  { 2, "Initiator", 1 },
  { 3, "Acceptor", 2 }
}


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nse NseFo OrderEntry Nnf 9.51 Element Dissection Options
show.structs = true
show.application_messages = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Nse NseFo OrderEntry Nnf 9.51 Show Options
omi_nse_nsefo_orderentry_nnf_v9_51.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nse_nsefo_orderentry_nnf_v9_51.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nse_nsefo_orderentry_nnf_v9_51.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nse_nsefo_orderentry_nnf_v9_51.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nse_nsefo_orderentry_nnf_v9_51.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_nse_nsefo_orderentry_nnf_v9_51.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_application_messages then
    show.application_messages = omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_application_messages
  end
  if show.headers ~= omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_headers then
    show.headers = omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_headers
  end
  if show.padding ~= omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_padding then
    show.padding = omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_padding
  end
  if show.structs ~= omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_structs then
    show.structs = omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_structs
  end
  if show.indexes ~= omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_indexes then
    show.indexes = omi_nse_nsefo_orderentry_nnf_v9_51.prefs.show_indexes
  end
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format ~= omi_nse_nsefo_orderentry_nnf_v9_51.prefs.timestamp_format then
    nse_nsefo_orderentry_nnf_v9_51.timestamp_format = omi_nse_nsefo_orderentry_nnf_v9_51.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nse_nsefo_orderentry_nnf_v9_51.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nse_nsefo_orderentry_nnf_v9_51.zone_offset = 0

  if hours then
    nse_nsefo_orderentry_nnf_v9_51.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nse_nsefo_orderentry_nnf_v9_51.zone_offset = -nse_nsefo_orderentry_nnf_v9_51.zone_offset
  end
end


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
-- Nse NseFo OrderEntry Nnf 9.51 Fields
-----------------------------------------------------------------------

-- Account Number
nse_nsefo_orderentry_nnf_v9_51.account_number = {}

-- Size: Account Number
nse_nsefo_orderentry_nnf_v9_51.account_number.size = 10

-- Display: Account Number
nse_nsefo_orderentry_nnf_v9_51.account_number.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account Number: No Value"
  end

  return "Account Number: "..value
end

-- Dissect: Account Number
nse_nsefo_orderentry_nnf_v9_51.account_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.account_number.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Account Number: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.account_number, range, value, display)

  return offset + length, value
end

-- Account Number 1
nse_nsefo_orderentry_nnf_v9_51.account_number_1 = {}

-- Size: Account Number 1
nse_nsefo_orderentry_nnf_v9_51.account_number_1.size = 10

-- Display: Account Number 1
nse_nsefo_orderentry_nnf_v9_51.account_number_1.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account Number 1: No Value"
  end

  return "Account Number 1: "..value
end

-- Dissect: Account Number 1
nse_nsefo_orderentry_nnf_v9_51.account_number_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.account_number_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.account_number_1.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Account Number 1: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.account_number_1, range, value, display)

  return offset + length, value
end

-- Action Code
nse_nsefo_orderentry_nnf_v9_51.action_code = {}

-- Size: Action Code
nse_nsefo_orderentry_nnf_v9_51.action_code.size = 3

-- Display: Action Code
nse_nsefo_orderentry_nnf_v9_51.action_code.display = function(value)
  if value == "SYS" then
    return "Action Code: System (SYS)"
  end
  if value == "LIS" then
    return "Action Code: Listing (LIS)"
  end
  if value == "MWL" then
    return "Action Code: Market Wide Oi Limit Message (MWL)"
  end
  if value == "" then
    return "Action Code: No Value (<whitespace>)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Action Code: No Value"
  end

  return "Action Code: Unknown("..value..")"
end

-- Dissect: Action Code
nse_nsefo_orderentry_nnf_v9_51.action_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.action_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.action_code.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.action_code, range, value, display)

  return offset + length, value
end

-- Activity Time
nse_nsefo_orderentry_nnf_v9_51.activity_time = {}

-- Size: Activity Time
nse_nsefo_orderentry_nnf_v9_51.activity_time.size = 4

-- Parse: Activity Time
nse_nsefo_orderentry_nnf_v9_51.activity_time.parse = TvbRange.int

-- Dissect: Activity Time
nse_nsefo_orderentry_nnf_v9_51.activity_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.activity_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.activity_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.activity_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.activity_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Activity Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Activity Type
nse_nsefo_orderentry_nnf_v9_51.activity_type = {}

-- Size: Activity Type
nse_nsefo_orderentry_nnf_v9_51.activity_type.size = 2

-- Display: Activity Type
nse_nsefo_orderentry_nnf_v9_51.activity_type.display = function(value)
  return "Activity Type: "..value
end

-- Dissect: Activity Type
nse_nsefo_orderentry_nnf_v9_51.activity_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.activity_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.activity_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.activity_type, range, value, display)

  return offset + length, value
end

-- Algo Id
nse_nsefo_orderentry_nnf_v9_51.algo_id = {}

-- Size: Algo Id
nse_nsefo_orderentry_nnf_v9_51.algo_id.size = 4

-- Parse: Algo Id
nse_nsefo_orderentry_nnf_v9_51.algo_id.parse = TvbRange.int

-- Display: Algo Id
nse_nsefo_orderentry_nnf_v9_51.algo_id.display = function(value)
  return "Algo Id: "..value
end

-- Dissect: Algo Id
nse_nsefo_orderentry_nnf_v9_51.algo_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.algo_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.algo_id.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.algo_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.algo_id, range, value, display)

  return offset + length, value
end

-- Alpha Char
nse_nsefo_orderentry_nnf_v9_51.alpha_char = {}

-- Size: Alpha Char
nse_nsefo_orderentry_nnf_v9_51.alpha_char.size = 2

-- Display: Alpha Char
nse_nsefo_orderentry_nnf_v9_51.alpha_char.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Alpha Char: No Value"
  end

  return "Alpha Char: "..value
end

-- Dissect: Alpha Char
nse_nsefo_orderentry_nnf_v9_51.alpha_char.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.alpha_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.alpha_char.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.alpha_char, range, value, display)

  return offset + length, value
end

-- Ask Price
nse_nsefo_orderentry_nnf_v9_51.ask_price = {}

-- Size: Ask Price
nse_nsefo_orderentry_nnf_v9_51.ask_price.size = 4

-- Parse: Ask Price
nse_nsefo_orderentry_nnf_v9_51.ask_price.parse = TvbRange.int

-- Display: Ask Price
nse_nsefo_orderentry_nnf_v9_51.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
nse_nsefo_orderentry_nnf_v9_51.ask_price.translate = function(raw)
  return raw/100
end

-- Dissect: Ask Price
nse_nsefo_orderentry_nnf_v9_51.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ask_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.ask_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.ask_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.ask_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ask_price, range, value, display)

  return offset + length, value
end

-- Ask Size
nse_nsefo_orderentry_nnf_v9_51.ask_size = {}

-- Size: Ask Size
nse_nsefo_orderentry_nnf_v9_51.ask_size.size = 8

-- Parse: Ask Size
nse_nsefo_orderentry_nnf_v9_51.ask_size.parse = TvbRange.float

-- Display: Ask Size
nse_nsefo_orderentry_nnf_v9_51.ask_size.display = function(value)
  return "Ask Size: "..string.format("%.0f", value)
end

-- Dissect: Ask Size
nse_nsefo_orderentry_nnf_v9_51.ask_size.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ask_size.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.ask_size.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.ask_size.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ask_size, range, value, display)

  return offset + length, value
end

-- Asset Instrument
nse_nsefo_orderentry_nnf_v9_51.asset_instrument = {}

-- Size: Asset Instrument
nse_nsefo_orderentry_nnf_v9_51.asset_instrument.size = 6

-- Display: Asset Instrument
nse_nsefo_orderentry_nnf_v9_51.asset_instrument.display = function(value)
  return "Asset Instrument: "..value
end

-- Dissect: Asset Instrument
nse_nsefo_orderentry_nnf_v9_51.asset_instrument.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.asset_instrument.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.asset_instrument.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.asset_instrument, range, value, display)

  return offset + length, value
end

-- Asset Name
nse_nsefo_orderentry_nnf_v9_51.asset_name = {}

-- Size: Asset Name
nse_nsefo_orderentry_nnf_v9_51.asset_name.size = 10

-- Display: Asset Name
nse_nsefo_orderentry_nnf_v9_51.asset_name.display = function(value)
  return "Asset Name: "..value
end

-- Dissect: Asset Name
nse_nsefo_orderentry_nnf_v9_51.asset_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.asset_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.asset_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.asset_name, range, value, display)

  return offset + length, value
end

-- Asset Token
nse_nsefo_orderentry_nnf_v9_51.asset_token = {}

-- Size: Asset Token
nse_nsefo_orderentry_nnf_v9_51.asset_token.size = 4

-- Parse: Asset Token
nse_nsefo_orderentry_nnf_v9_51.asset_token.parse = TvbRange.int

-- Display: Asset Token
nse_nsefo_orderentry_nnf_v9_51.asset_token.display = function(value)
  return "Asset Token: "..value
end

-- Dissect: Asset Token
nse_nsefo_orderentry_nnf_v9_51.asset_token.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.asset_token.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.asset_token.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.asset_token.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.asset_token, range, value, display)

  return offset + length, value
end

-- Base Price
nse_nsefo_orderentry_nnf_v9_51.base_price = {}

-- Size: Base Price
nse_nsefo_orderentry_nnf_v9_51.base_price.size = 4

-- Parse: Base Price
nse_nsefo_orderentry_nnf_v9_51.base_price.parse = TvbRange.int

-- Display: Base Price
nse_nsefo_orderentry_nnf_v9_51.base_price.display = function(value)
  return "Base Price: "..value
end

-- Translate: Base Price
nse_nsefo_orderentry_nnf_v9_51.base_price.translate = function(raw)
  return raw/100
end

-- Dissect: Base Price
nse_nsefo_orderentry_nnf_v9_51.base_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.base_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.base_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.base_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.base_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.base_price, range, value, display)

  return offset + length, value
end

-- Batch 2 Start Time
nse_nsefo_orderentry_nnf_v9_51.batch_2_start_time = {}

-- Size: Batch 2 Start Time
nse_nsefo_orderentry_nnf_v9_51.batch_2_start_time.size = 4

-- Parse: Batch 2 Start Time
nse_nsefo_orderentry_nnf_v9_51.batch_2_start_time.parse = TvbRange.int

-- Dissect: Batch 2 Start Time
nse_nsefo_orderentry_nnf_v9_51.batch_2_start_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.batch_2_start_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.batch_2_start_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.batch_2_start_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.batch_2_start_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Batch 2 Start Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Bcast Name
nse_nsefo_orderentry_nnf_v9_51.bcast_name = {}

-- Size: Bcast Name
nse_nsefo_orderentry_nnf_v9_51.bcast_name.size = 26

-- Display: Bcast Name
nse_nsefo_orderentry_nnf_v9_51.bcast_name.display = function(value)
  return "Bcast Name: "..value
end

-- Dissect: Bcast Name
nse_nsefo_orderentry_nnf_v9_51.bcast_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.bcast_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.bcast_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.bcast_name, range, value, display)

  return offset + length, value
end

-- Bid Price
nse_nsefo_orderentry_nnf_v9_51.bid_price = {}

-- Size: Bid Price
nse_nsefo_orderentry_nnf_v9_51.bid_price.size = 4

-- Parse: Bid Price
nse_nsefo_orderentry_nnf_v9_51.bid_price.parse = TvbRange.int

-- Display: Bid Price
nse_nsefo_orderentry_nnf_v9_51.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
nse_nsefo_orderentry_nnf_v9_51.bid_price.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price
nse_nsefo_orderentry_nnf_v9_51.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.bid_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.bid_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.bid_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.bid_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.bid_price, range, value, display)

  return offset + length, value
end

-- Bid Size
nse_nsefo_orderentry_nnf_v9_51.bid_size = {}

-- Size: Bid Size
nse_nsefo_orderentry_nnf_v9_51.bid_size.size = 8

-- Parse: Bid Size
nse_nsefo_orderentry_nnf_v9_51.bid_size.parse = TvbRange.float

-- Display: Bid Size
nse_nsefo_orderentry_nnf_v9_51.bid_size.display = function(value)
  return "Bid Size: "..string.format("%.0f", value)
end

-- Dissect: Bid Size
nse_nsefo_orderentry_nnf_v9_51.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.bid_size.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.bid_size.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.bid_size.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.bid_size, range, value, display)

  return offset + length, value
end

-- Board Lot Quantity
nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity = {}

-- Size: Board Lot Quantity
nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.size = 4

-- Parse: Board Lot Quantity
nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.parse = TvbRange.int

-- Display: Board Lot Quantity
nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.display = function(value)
  return "Board Lot Quantity: "..value
end

-- Dissect: Board Lot Quantity
nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.board_lot_quantity, range, value, display)

  return offset + length, value
end

-- Book Closure End Date
nse_nsefo_orderentry_nnf_v9_51.book_closure_end_date = {}

-- Size: Book Closure End Date
nse_nsefo_orderentry_nnf_v9_51.book_closure_end_date.size = 4

-- Parse: Book Closure End Date
nse_nsefo_orderentry_nnf_v9_51.book_closure_end_date.parse = TvbRange.int

-- Dissect: Book Closure End Date
nse_nsefo_orderentry_nnf_v9_51.book_closure_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.book_closure_end_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.book_closure_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_closure_end_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_closure_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Book Closure Start Date
nse_nsefo_orderentry_nnf_v9_51.book_closure_start_date = {}

-- Size: Book Closure Start Date
nse_nsefo_orderentry_nnf_v9_51.book_closure_start_date.size = 4

-- Parse: Book Closure Start Date
nse_nsefo_orderentry_nnf_v9_51.book_closure_start_date.parse = TvbRange.int

-- Dissect: Book Closure Start Date
nse_nsefo_orderentry_nnf_v9_51.book_closure_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.book_closure_start_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.book_closure_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_closure_start_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_closure_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Book Type
nse_nsefo_orderentry_nnf_v9_51.book_type = {}

-- Size: Book Type
nse_nsefo_orderentry_nnf_v9_51.book_type.size = 2

-- Parse: Book Type
nse_nsefo_orderentry_nnf_v9_51.book_type.parse = TvbRange.int

-- Display: Book Type
nse_nsefo_orderentry_nnf_v9_51.book_type.labels = {
  [1] = "Book Type: Regular Lot Order (1)",
  [2] = "Book Type: Special Terms Order (2)",
  [3] = "Book Type: Stop Loss Mit Order (3)",
  [4] = "Book Type: Negotiated Order (4)",
  [5] = "Book Type: Odd Lot Order (5)",
  [6] = "Book Type: Spot Order (6)",
  [7] = "Book Type: Auction Order (7)",
}

nse_nsefo_orderentry_nnf_v9_51.book_type.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.book_type.labels[value] or "Book Type: Unknown("..value..")"
end

-- Dissect: Book Type
nse_nsefo_orderentry_nnf_v9_51.book_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.book_type.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.book_type.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.book_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_type, range, value, display)

  return offset + length, value
end

-- Book Type 1
nse_nsefo_orderentry_nnf_v9_51.book_type_1 = {}

-- Size: Book Type 1
nse_nsefo_orderentry_nnf_v9_51.book_type_1.size = 2

-- Parse: Book Type 1
nse_nsefo_orderentry_nnf_v9_51.book_type_1.parse = TvbRange.int

-- Display: Book Type 1
nse_nsefo_orderentry_nnf_v9_51.book_type_1.labels = {
  [1] = "Book Type 1: Regular Lot Order (1)",
  [2] = "Book Type 1: Special Terms Order (2)",
}

nse_nsefo_orderentry_nnf_v9_51.book_type_1.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.book_type_1.labels[value] or "Book Type 1: Unknown("..value..")"
end

-- Dissect: Book Type 1
nse_nsefo_orderentry_nnf_v9_51.book_type_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.book_type_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.book_type_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.book_type_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.book_type_1, range, value, display)

  return offset + length, value
end

-- Box Id
nse_nsefo_orderentry_nnf_v9_51.box_id = {}

-- Size: Box Id
nse_nsefo_orderentry_nnf_v9_51.box_id.size = 2

-- Parse: Box Id
nse_nsefo_orderentry_nnf_v9_51.box_id.parse = TvbRange.int

-- Display: Box Id
nse_nsefo_orderentry_nnf_v9_51.box_id.display = function(value)
  return "Box Id: "..value
end

-- Dissect: Box Id
nse_nsefo_orderentry_nnf_v9_51.box_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.box_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.box_id.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.box_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.box_id, range, value, display)

  return offset + length, value
end

-- Branch Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit = {}

-- Size: Branch Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.size = 8

-- Parse: Branch Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.parse = TvbRange.float

-- Display: Branch Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.display = function(value)
  return "Branch Buy Value Limit: "..string.format("%.0f", value)
end

-- Dissect: Branch Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_buy_value_limit, range, value, display)

  return offset + length, value
end

-- Branch Id
nse_nsefo_orderentry_nnf_v9_51.branch_id = {}

-- Size: Branch Id
nse_nsefo_orderentry_nnf_v9_51.branch_id.size = 2

-- Parse: Branch Id
nse_nsefo_orderentry_nnf_v9_51.branch_id.parse = TvbRange.int

-- Display: Branch Id
nse_nsefo_orderentry_nnf_v9_51.branch_id.display = function(value)
  return "Branch Id: "..value
end

-- Dissect: Branch Id
nse_nsefo_orderentry_nnf_v9_51.branch_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.branch_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.branch_id.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.branch_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_id, range, value, display)

  return offset + length, value
end

-- Branch Id 1
nse_nsefo_orderentry_nnf_v9_51.branch_id_1 = {}

-- Size: Branch Id 1
nse_nsefo_orderentry_nnf_v9_51.branch_id_1.size = 2

-- Parse: Branch Id 1
nse_nsefo_orderentry_nnf_v9_51.branch_id_1.parse = TvbRange.int

-- Display: Branch Id 1
nse_nsefo_orderentry_nnf_v9_51.branch_id_1.display = function(value)
  return "Branch Id 1: "..value
end

-- Dissect: Branch Id 1
nse_nsefo_orderentry_nnf_v9_51.branch_id_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.branch_id_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.branch_id_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.branch_id_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_id_1, range, value, display)

  return offset + length, value
end

-- Branch Number
nse_nsefo_orderentry_nnf_v9_51.branch_number = {}

-- Size: Branch Number
nse_nsefo_orderentry_nnf_v9_51.branch_number.size = 2

-- Parse: Branch Number
nse_nsefo_orderentry_nnf_v9_51.branch_number.parse = TvbRange.int

-- Display: Branch Number
nse_nsefo_orderentry_nnf_v9_51.branch_number.display = function(value)
  return "Branch Number: "..value
end

-- Dissect: Branch Number
nse_nsefo_orderentry_nnf_v9_51.branch_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.branch_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.branch_number.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.branch_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_number, range, value, display)

  return offset + length, value
end

-- Branch Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit = {}

-- Size: Branch Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.size = 8

-- Parse: Branch Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.parse = TvbRange.float

-- Display: Branch Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.display = function(value)
  return "Branch Sell Value Limit: "..string.format("%.0f", value)
end

-- Dissect: Branch Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_sell_value_limit, range, value, display)

  return offset + length, value
end

-- Branch Used Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_used_buy_value_limit = {}

-- Size: Branch Used Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_used_buy_value_limit.size = 8

-- Parse: Branch Used Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_used_buy_value_limit.parse = TvbRange.float

-- Display: Branch Used Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_used_buy_value_limit.display = function(value)
  return "Branch Used Buy Value Limit: "..string.format("%.0f", value)
end

-- Dissect: Branch Used Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_used_buy_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.branch_used_buy_value_limit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.branch_used_buy_value_limit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.branch_used_buy_value_limit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_used_buy_value_limit, range, value, display)

  return offset + length, value
end

-- Branch Used Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_used_sell_value_limit = {}

-- Size: Branch Used Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_used_sell_value_limit.size = 8

-- Parse: Branch Used Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_used_sell_value_limit.parse = TvbRange.float

-- Display: Branch Used Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_used_sell_value_limit.display = function(value)
  return "Branch Used Sell Value Limit: "..string.format("%.0f", value)
end

-- Dissect: Branch Used Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.branch_used_sell_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.branch_used_sell_value_limit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.branch_used_sell_value_limit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.branch_used_sell_value_limit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_used_sell_value_limit, range, value, display)

  return offset + length, value
end

-- Broad Cast Message
nse_nsefo_orderentry_nnf_v9_51.broad_cast_message = {}

-- Size: Broad Cast Message
nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.size = 239

-- Display: Broad Cast Message
nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.display = function(value)
  return "Broad Cast Message: "..value
end

-- Dissect: Broad Cast Message
nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.broad_cast_message, range, value, display)

  return offset + length, value
end

-- Broad Cast Message Length
nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length = {}

-- Size: Broad Cast Message Length
nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.size = 2

-- Parse: Broad Cast Message Length
nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.parse = TvbRange.int

-- Display: Broad Cast Message Length
nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.display = function(value)
  return "Broad Cast Message Length: "..value
end

-- Dissect: Broad Cast Message Length
nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.broad_cast_message_length, range, value, display)

  return offset + length, value
end

-- Broker Id
nse_nsefo_orderentry_nnf_v9_51.broker_id = {}

-- Size: Broker Id
nse_nsefo_orderentry_nnf_v9_51.broker_id.size = 5

-- Display: Broker Id
nse_nsefo_orderentry_nnf_v9_51.broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Id: No Value"
  end

  return "Broker Id: "..value
end

-- Dissect: Broker Id
nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Id: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.broker_id, range, value, display)

  return offset + length, value
end

-- Broker Id 1
nse_nsefo_orderentry_nnf_v9_51.broker_id_1 = {}

-- Size: Broker Id 1
nse_nsefo_orderentry_nnf_v9_51.broker_id_1.size = 5

-- Display: Broker Id 1
nse_nsefo_orderentry_nnf_v9_51.broker_id_1.display = function(value)
  return "Broker Id 1: "..value
end

-- Dissect: Broker Id 1
nse_nsefo_orderentry_nnf_v9_51.broker_id_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.broker_id_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.broker_id_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.broker_id_1, range, value, display)

  return offset + length, value
end

-- Broker Name
nse_nsefo_orderentry_nnf_v9_51.broker_name = {}

-- Size: Broker Name
nse_nsefo_orderentry_nnf_v9_51.broker_name.size = 25

-- Display: Broker Name
nse_nsefo_orderentry_nnf_v9_51.broker_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Name: No Value"
  end

  return "Broker Name: "..value
end

-- Dissect: Broker Name
nse_nsefo_orderentry_nnf_v9_51.broker_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.broker_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.broker_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Name: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.broker_name, range, value, display)

  return offset + length, value
end

-- Broker Number
nse_nsefo_orderentry_nnf_v9_51.broker_number = {}

-- Size: Broker Number
nse_nsefo_orderentry_nnf_v9_51.broker_number.size = 5

-- Display: Broker Number
nse_nsefo_orderentry_nnf_v9_51.broker_number.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Broker Number: No Value"
  end

  return "Broker Number: "..value
end

-- Dissect: Broker Number
nse_nsefo_orderentry_nnf_v9_51.broker_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.broker_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.broker_number.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Number: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.broker_number, range, value, display)

  return offset + length, value
end

-- Broker Status
nse_nsefo_orderentry_nnf_v9_51.broker_status = {}

-- Size: Broker Status
nse_nsefo_orderentry_nnf_v9_51.broker_status.size = 1

-- Display: Broker Status
nse_nsefo_orderentry_nnf_v9_51.broker_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Broker Status: No Value"
  end

  return "Broker Status: "..value
end

-- Dissect: Broker Status
nse_nsefo_orderentry_nnf_v9_51.broker_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.broker_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nse_nsefo_orderentry_nnf_v9_51.broker_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Broker Status: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.broker_status, range, value, display)

  return offset + length, value
end

-- Buy Account Number
nse_nsefo_orderentry_nnf_v9_51.buy_account_number = {}

-- Size: Buy Account Number
nse_nsefo_orderentry_nnf_v9_51.buy_account_number.size = 10

-- Display: Buy Account Number
nse_nsefo_orderentry_nnf_v9_51.buy_account_number.display = function(value)
  return "Buy Account Number: "..value
end

-- Dissect: Buy Account Number
nse_nsefo_orderentry_nnf_v9_51.buy_account_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.buy_account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.buy_account_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_account_number, range, value, display)

  return offset + length, value
end

-- Buy Broker Id
nse_nsefo_orderentry_nnf_v9_51.buy_broker_id = {}

-- Size: Buy Broker Id
nse_nsefo_orderentry_nnf_v9_51.buy_broker_id.size = 5

-- Display: Buy Broker Id
nse_nsefo_orderentry_nnf_v9_51.buy_broker_id.display = function(value)
  return "Buy Broker Id: "..value
end

-- Dissect: Buy Broker Id
nse_nsefo_orderentry_nnf_v9_51.buy_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.buy_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.buy_broker_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_broker_id, range, value, display)

  return offset + length, value
end

-- Buy Open Close
nse_nsefo_orderentry_nnf_v9_51.buy_open_close = {}

-- Size: Buy Open Close
nse_nsefo_orderentry_nnf_v9_51.buy_open_close.size = 1

-- Parse: Buy Open Close
nse_nsefo_orderentry_nnf_v9_51.buy_open_close.parse = TvbRange.string

-- Display: Buy Open Close
nse_nsefo_orderentry_nnf_v9_51.buy_open_close.display = function(value)
  return "Buy Open Close: "..value
end

-- Dissect: Buy Open Close
nse_nsefo_orderentry_nnf_v9_51.buy_open_close.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.buy_open_close.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.buy_open_close.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.buy_open_close.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_open_close, range, value, display)

  return offset + length, value
end

-- Buy Pan
nse_nsefo_orderentry_nnf_v9_51.buy_pan = {}

-- Size: Buy Pan
nse_nsefo_orderentry_nnf_v9_51.buy_pan.size = 10

-- Display: Buy Pan
nse_nsefo_orderentry_nnf_v9_51.buy_pan.display = function(value)
  return "Buy Pan: "..value
end

-- Dissect: Buy Pan
nse_nsefo_orderentry_nnf_v9_51.buy_pan.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.buy_pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.buy_pan.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_pan, range, value, display)

  return offset + length, value
end

-- Buy Sell
nse_nsefo_orderentry_nnf_v9_51.buy_sell = {}

-- Size: Buy Sell
nse_nsefo_orderentry_nnf_v9_51.buy_sell.size = 2

-- Parse: Buy Sell
nse_nsefo_orderentry_nnf_v9_51.buy_sell.parse = TvbRange.int

-- Display: Buy Sell
nse_nsefo_orderentry_nnf_v9_51.buy_sell.labels = {
  [1] = "Buy Sell: Buy Order (1)",
  [2] = "Buy Sell: Sell Order (2)",
}

nse_nsefo_orderentry_nnf_v9_51.buy_sell.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.buy_sell.labels[value] or "Buy Sell: Unknown("..value..")"
end

-- Dissect: Buy Sell
nse_nsefo_orderentry_nnf_v9_51.buy_sell.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.buy_sell.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.buy_sell.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.buy_sell.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_sell, range, value, display)

  return offset + length, value
end

-- Buy Sell 1
nse_nsefo_orderentry_nnf_v9_51.buy_sell_1 = {}

-- Size: Buy Sell 1
nse_nsefo_orderentry_nnf_v9_51.buy_sell_1.size = 2

-- Parse: Buy Sell 1
nse_nsefo_orderentry_nnf_v9_51.buy_sell_1.parse = TvbRange.int

-- Display: Buy Sell 1
nse_nsefo_orderentry_nnf_v9_51.buy_sell_1.display = function(value)
  return "Buy Sell 1: "..value
end

-- Dissect: Buy Sell 1
nse_nsefo_orderentry_nnf_v9_51.buy_sell_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.buy_sell_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.buy_sell_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.buy_sell_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_sell_1, range, value, display)

  return offset + length, value
end

-- Buy Sell 2
nse_nsefo_orderentry_nnf_v9_51.buy_sell_2 = {}

-- Size: Buy Sell 2
nse_nsefo_orderentry_nnf_v9_51.buy_sell_2.size = 2

-- Parse: Buy Sell 2
nse_nsefo_orderentry_nnf_v9_51.buy_sell_2.parse = TvbRange.int

-- Display: Buy Sell 2
nse_nsefo_orderentry_nnf_v9_51.buy_sell_2.display = function(value)
  return "Buy Sell 2: "..value
end

-- Dissect: Buy Sell 2
nse_nsefo_orderentry_nnf_v9_51.buy_sell_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.buy_sell_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.buy_sell_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.buy_sell_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_sell_2, range, value, display)

  return offset + length, value
end

-- Buy Sell Indicator
nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.size = 2

-- Parse: Buy Sell Indicator
nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.parse = TvbRange.int

-- Display: Buy Sell Indicator
nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.labels = {
  [1] = "Buy Sell Indicator: Buy Order (1)",
  [2] = "Buy Sell Indicator: Sell Order (2)",
}

nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- C Ord Filler
nse_nsefo_orderentry_nnf_v9_51.c_ord_filler = {}

-- Size: C Ord Filler
nse_nsefo_orderentry_nnf_v9_51.c_ord_filler.size = 24

-- Display: C Ord Filler
nse_nsefo_orderentry_nnf_v9_51.c_ord_filler.display = function(value)
  return "C Ord Filler: "..value
end

-- Dissect: C Ord Filler
nse_nsefo_orderentry_nnf_v9_51.c_ord_filler.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.c_ord_filler.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.c_ord_filler.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.c_ord_filler, range, value, display)

  return offset + length, value
end

-- Ca Level
nse_nsefo_orderentry_nnf_v9_51.ca_level = {}

-- Size: Ca Level
nse_nsefo_orderentry_nnf_v9_51.ca_level.size = 2

-- Parse: Ca Level
nse_nsefo_orderentry_nnf_v9_51.ca_level.parse = TvbRange.int

-- Display: Ca Level
nse_nsefo_orderentry_nnf_v9_51.ca_level.display = function(value)
  return "Ca Level: "..value
end

-- Dissect: Ca Level
nse_nsefo_orderentry_nnf_v9_51.ca_level.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ca_level.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.ca_level.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.ca_level.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ca_level, range, value, display)

  return offset + length, value
end

-- Calevel 1
nse_nsefo_orderentry_nnf_v9_51.calevel_1 = {}

-- Size: Calevel 1
nse_nsefo_orderentry_nnf_v9_51.calevel_1.size = 2

-- Parse: Calevel 1
nse_nsefo_orderentry_nnf_v9_51.calevel_1.parse = TvbRange.int

-- Display: Calevel 1
nse_nsefo_orderentry_nnf_v9_51.calevel_1.display = function(value)
  return "Calevel 1: "..value
end

-- Dissect: Calevel 1
nse_nsefo_orderentry_nnf_v9_51.calevel_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.calevel_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.calevel_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.calevel_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.calevel_1, range, value, display)

  return offset + length, value
end

-- Calevel 2
nse_nsefo_orderentry_nnf_v9_51.calevel_2 = {}

-- Size: Calevel 2
nse_nsefo_orderentry_nnf_v9_51.calevel_2.size = 2

-- Parse: Calevel 2
nse_nsefo_orderentry_nnf_v9_51.calevel_2.parse = TvbRange.int

-- Display: Calevel 2
nse_nsefo_orderentry_nnf_v9_51.calevel_2.display = function(value)
  return "Calevel 2: "..value
end

-- Dissect: Calevel 2
nse_nsefo_orderentry_nnf_v9_51.calevel_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.calevel_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.calevel_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.calevel_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.calevel_2, range, value, display)

  return offset + length, value
end

-- Changed Name
nse_nsefo_orderentry_nnf_v9_51.changed_name = {}

-- Size: Changed Name
nse_nsefo_orderentry_nnf_v9_51.changed_name.size = 10

-- Display: Changed Name
nse_nsefo_orderentry_nnf_v9_51.changed_name.display = function(value)
  return "Changed Name: "..value
end

-- Dissect: Changed Name
nse_nsefo_orderentry_nnf_v9_51.changed_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.changed_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.changed_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.changed_name, range, value, display)

  return offset + length, value
end

-- Chg Open Interest
nse_nsefo_orderentry_nnf_v9_51.chg_open_interest = {}

-- Size: Chg Open Interest
nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.size = 8

-- Parse: Chg Open Interest
nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.parse = TvbRange.int64

-- Display: Chg Open Interest
nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.display = function(value)
  return "Chg Open Interest: "..value
end

-- Dissect: Chg Open Interest
nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.chg_open_interest, range, value, display)

  return offset + length, value
end

-- Clearing Status
nse_nsefo_orderentry_nnf_v9_51.clearing_status = {}

-- Size: Clearing Status
nse_nsefo_orderentry_nnf_v9_51.clearing_status.size = 1

-- Display: Clearing Status
nse_nsefo_orderentry_nnf_v9_51.clearing_status.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Clearing Status: No Value"
  end

  return "Clearing Status: "..value
end

-- Dissect: Clearing Status
nse_nsefo_orderentry_nnf_v9_51.clearing_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.clearing_status.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nse_nsefo_orderentry_nnf_v9_51.clearing_status.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Clearing Status: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.clearing_status, range, value, display)

  return offset + length, value
end

-- Close
nse_nsefo_orderentry_nnf_v9_51.close = {}

-- Size: Close
nse_nsefo_orderentry_nnf_v9_51.close.size = 4

-- Parse: Close
nse_nsefo_orderentry_nnf_v9_51.close.parse = TvbRange.int

-- Display: Close
nse_nsefo_orderentry_nnf_v9_51.close.display = function(value)
  return "Close: "..value
end

-- Dissect: Close
nse_nsefo_orderentry_nnf_v9_51.close.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.close.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.close.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.close.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.close, range, value, display)

  return offset + length, value
end

-- Closeout Flag
nse_nsefo_orderentry_nnf_v9_51.closeout_flag = {}

-- Size: Closeout Flag
nse_nsefo_orderentry_nnf_v9_51.closeout_flag.size = 1

-- Display: Closeout Flag
nse_nsefo_orderentry_nnf_v9_51.closeout_flag.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Closeout Flag: No Value"
  end

  return "Closeout Flag: "..value
end

-- Dissect: Closeout Flag
nse_nsefo_orderentry_nnf_v9_51.closeout_flag.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.closeout_flag.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nse_nsefo_orderentry_nnf_v9_51.closeout_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Closeout Flag: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.closeout_flag, range, value, display)

  return offset + length, value
end

-- Closing
nse_nsefo_orderentry_nnf_v9_51.closing = {}

-- Size: Closing
nse_nsefo_orderentry_nnf_v9_51.closing.size = 4

-- Parse: Closing
nse_nsefo_orderentry_nnf_v9_51.closing.parse = TvbRange.int

-- Display: Closing
nse_nsefo_orderentry_nnf_v9_51.closing.display = function(value)
  return "Closing: "..value
end

-- Dissect: Closing
nse_nsefo_orderentry_nnf_v9_51.closing.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.closing.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.closing.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.closing.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.closing, range, value, display)

  return offset + length, value
end

-- Closing Price
nse_nsefo_orderentry_nnf_v9_51.closing_price = {}

-- Size: Closing Price
nse_nsefo_orderentry_nnf_v9_51.closing_price.size = 4

-- Parse: Closing Price
nse_nsefo_orderentry_nnf_v9_51.closing_price.parse = TvbRange.int

-- Display: Closing Price
nse_nsefo_orderentry_nnf_v9_51.closing_price.display = function(value)
  return "Closing Price: "..value
end

-- Translate: Closing Price
nse_nsefo_orderentry_nnf_v9_51.closing_price.translate = function(raw)
  return raw/100
end

-- Dissect: Closing Price
nse_nsefo_orderentry_nnf_v9_51.closing_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.closing_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.closing_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.closing_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.closing_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.closing_price, range, value, display)

  return offset + length, value
end

-- Col User Bit
nse_nsefo_orderentry_nnf_v9_51.col_user_bit = {}

-- Size: Col User Bit
nse_nsefo_orderentry_nnf_v9_51.col_user_bit.size = 1

-- Parse: Col User Bit
nse_nsefo_orderentry_nnf_v9_51.col_user_bit.parse = TvbRange.string

-- Display: Col User Bit
nse_nsefo_orderentry_nnf_v9_51.col_user_bit.display = function(value)
  return "Col User Bit: "..value
end

-- Dissect: Col User Bit
nse_nsefo_orderentry_nnf_v9_51.col_user_bit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.col_user_bit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.col_user_bit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.col_user_bit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.col_user_bit, range, value, display)

  return offset + length, value
end

-- Colour
nse_nsefo_orderentry_nnf_v9_51.colour = {}

-- Size: Colour
nse_nsefo_orderentry_nnf_v9_51.colour.size = 50

-- Display: Colour
nse_nsefo_orderentry_nnf_v9_51.colour.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Colour: No Value"
  end

  return "Colour: "..value
end

-- Dissect: Colour
nse_nsefo_orderentry_nnf_v9_51.colour.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.colour.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.colour.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Colour: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.colour, range, value, display)

  return offset + length, value
end

-- Competitor Period
nse_nsefo_orderentry_nnf_v9_51.competitor_period = {}

-- Size: Competitor Period
nse_nsefo_orderentry_nnf_v9_51.competitor_period.size = 2

-- Parse: Competitor Period
nse_nsefo_orderentry_nnf_v9_51.competitor_period.parse = TvbRange.int

-- Display: Competitor Period
nse_nsefo_orderentry_nnf_v9_51.competitor_period.display = function(value)
  return "Competitor Period: "..value
end

-- Dissect: Competitor Period
nse_nsefo_orderentry_nnf_v9_51.competitor_period.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.competitor_period.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.competitor_period.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.competitor_period.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.competitor_period, range, value, display)

  return offset + length, value
end

-- Competitor Period 1
nse_nsefo_orderentry_nnf_v9_51.competitor_period_1 = {}

-- Size: Competitor Period 1
nse_nsefo_orderentry_nnf_v9_51.competitor_period_1.size = 2

-- Parse: Competitor Period 1
nse_nsefo_orderentry_nnf_v9_51.competitor_period_1.parse = TvbRange.int

-- Display: Competitor Period 1
nse_nsefo_orderentry_nnf_v9_51.competitor_period_1.display = function(value)
  return "Competitor Period 1: "..value
end

-- Dissect: Competitor Period 1
nse_nsefo_orderentry_nnf_v9_51.competitor_period_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.competitor_period_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.competitor_period_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.competitor_period_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.competitor_period_1, range, value, display)

  return offset + length, value
end

-- Counter Broker Id
nse_nsefo_orderentry_nnf_v9_51.counter_broker_id = {}

-- Size: Counter Broker Id
nse_nsefo_orderentry_nnf_v9_51.counter_broker_id.size = 5

-- Display: Counter Broker Id
nse_nsefo_orderentry_nnf_v9_51.counter_broker_id.display = function(value)
  return "Counter Broker Id: "..value
end

-- Dissect: Counter Broker Id
nse_nsefo_orderentry_nnf_v9_51.counter_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.counter_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.counter_broker_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.counter_broker_id, range, value, display)

  return offset + length, value
end

-- Counter Party Broker Id
nse_nsefo_orderentry_nnf_v9_51.counter_party_broker_id = {}

-- Size: Counter Party Broker Id
nse_nsefo_orderentry_nnf_v9_51.counter_party_broker_id.size = 5

-- Display: Counter Party Broker Id
nse_nsefo_orderentry_nnf_v9_51.counter_party_broker_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Counter Party Broker Id: No Value"
  end

  return "Counter Party Broker Id: "..value
end

-- Dissect: Counter Party Broker Id
nse_nsefo_orderentry_nnf_v9_51.counter_party_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.counter_party_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.counter_party_broker_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Counter Party Broker Id: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.counter_party_broker_id, range, value, display)

  return offset + length, value
end

-- Counter Trader Order Number
nse_nsefo_orderentry_nnf_v9_51.counter_trader_order_number = {}

-- Size: Counter Trader Order Number
nse_nsefo_orderentry_nnf_v9_51.counter_trader_order_number.size = 8

-- Parse: Counter Trader Order Number
nse_nsefo_orderentry_nnf_v9_51.counter_trader_order_number.parse = TvbRange.float

-- Display: Counter Trader Order Number
nse_nsefo_orderentry_nnf_v9_51.counter_trader_order_number.display = function(value)
  return "Counter Trader Order Number: "..string.format("%.0f", value)
end

-- Dissect: Counter Trader Order Number
nse_nsefo_orderentry_nnf_v9_51.counter_trader_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.counter_trader_order_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.counter_trader_order_number.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.counter_trader_order_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.counter_trader_order_number, range, value, display)

  return offset + length, value
end

-- Credit Rating
nse_nsefo_orderentry_nnf_v9_51.credit_rating = {}

-- Size: Credit Rating
nse_nsefo_orderentry_nnf_v9_51.credit_rating.size = 12

-- Display: Credit Rating
nse_nsefo_orderentry_nnf_v9_51.credit_rating.display = function(value)
  return "Credit Rating: "..value
end

-- Dissect: Credit Rating
nse_nsefo_orderentry_nnf_v9_51.credit_rating.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.credit_rating.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.credit_rating.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.credit_rating, range, value, display)

  return offset + length, value
end

-- Cryptographic Additional Key
nse_nsefo_orderentry_nnf_v9_51.cryptographic_additional_key = {}

-- Size: Cryptographic Additional Key
nse_nsefo_orderentry_nnf_v9_51.cryptographic_additional_key.size = 12

-- Display: Cryptographic Additional Key
nse_nsefo_orderentry_nnf_v9_51.cryptographic_additional_key.display = function(value)
  return "Cryptographic Additional Key: "..value
end

-- Dissect: Cryptographic Additional Key
nse_nsefo_orderentry_nnf_v9_51.cryptographic_additional_key.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.cryptographic_additional_key.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.cryptographic_additional_key.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.cryptographic_additional_key, range, value, display)

  return offset + length, value
end

-- Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.cryptographic_iv = {}

-- Size: Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.cryptographic_iv.size = 16

-- Display: Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.cryptographic_iv.display = function(value)
  return "Cryptographic Iv: "..value
end

-- Dissect: Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.cryptographic_iv.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.cryptographic_iv.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.cryptographic_iv.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.cryptographic_iv, range, value, display)

  return offset + length, value
end

-- Cryptographic Key
nse_nsefo_orderentry_nnf_v9_51.cryptographic_key = {}

-- Size: Cryptographic Key
nse_nsefo_orderentry_nnf_v9_51.cryptographic_key.size = 32

-- Display: Cryptographic Key
nse_nsefo_orderentry_nnf_v9_51.cryptographic_key.display = function(value)
  return "Cryptographic Key: "..value
end

-- Dissect: Cryptographic Key
nse_nsefo_orderentry_nnf_v9_51.cryptographic_key.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.cryptographic_key.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.cryptographic_key.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.cryptographic_key, range, value, display)

  return offset + length, value
end

-- Data Payload
nse_nsefo_orderentry_nnf_v9_51.data_payload = {}

-- Display: Data Payload
nse_nsefo_orderentry_nnf_v9_51.data_payload.display = function(value)
  return "Data Payload: "..value
end

-- Dissect runtime sized field: Data Payload
nse_nsefo_orderentry_nnf_v9_51.data_payload.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.data_payload.display(value, packet, parent, size)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.data_payload, range, range:raw(), display)

  return offset + size, value
end

-- Default Settlement Period Auction
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_auction = {}

-- Size: Default Settlement Period Auction
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_auction.size = 2

-- Parse: Default Settlement Period Auction
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_auction.parse = TvbRange.int

-- Display: Default Settlement Period Auction
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_auction.display = function(value)
  return "Default Settlement Period Auction: "..value
end

-- Dissect: Default Settlement Period Auction
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_auction.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_auction.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_auction.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_auction.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.default_settlement_period_auction, range, value, display)

  return offset + length, value
end

-- Default Settlement Period Normal
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_normal = {}

-- Size: Default Settlement Period Normal
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_normal.size = 2

-- Parse: Default Settlement Period Normal
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_normal.parse = TvbRange.int

-- Display: Default Settlement Period Normal
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_normal.display = function(value)
  return "Default Settlement Period Normal: "..value
end

-- Dissect: Default Settlement Period Normal
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_normal.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_normal.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_normal.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_normal.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.default_settlement_period_normal, range, value, display)

  return offset + length, value
end

-- Default Settlement Period Spot
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_spot = {}

-- Size: Default Settlement Period Spot
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_spot.size = 2

-- Parse: Default Settlement Period Spot
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_spot.parse = TvbRange.int

-- Display: Default Settlement Period Spot
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_spot.display = function(value)
  return "Default Settlement Period Spot: "..value
end

-- Dissect: Default Settlement Period Spot
nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_spot.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_spot.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_spot.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_spot.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.default_settlement_period_spot, range, value, display)

  return offset + length, value
end

-- Delete Flag
nse_nsefo_orderentry_nnf_v9_51.delete_flag = {}

-- Size: Delete Flag
nse_nsefo_orderentry_nnf_v9_51.delete_flag.size = 1

-- Display: Delete Flag
nse_nsefo_orderentry_nnf_v9_51.delete_flag.labels = {
  ["Y"] = "Delete Flag: Deleted (Y)",
  ["N"] = "Delete Flag: Not Deleted (N)",
}

nse_nsefo_orderentry_nnf_v9_51.delete_flag.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.delete_flag.labels[value] or "Delete Flag: Unknown("..value..")"
end

-- Dissect: Delete Flag
nse_nsefo_orderentry_nnf_v9_51.delete_flag.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.delete_flag.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nse_nsefo_orderentry_nnf_v9_51.delete_flag.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Delete Flag: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.delete_flag, range, value, display)

  return offset + length, value
end

-- Deleted
nse_nsefo_orderentry_nnf_v9_51.deleted = {}

-- Size: Deleted
nse_nsefo_orderentry_nnf_v9_51.deleted.size = 1

-- Parse: Deleted
nse_nsefo_orderentry_nnf_v9_51.deleted.parse = TvbRange.string

-- Display: Deleted
nse_nsefo_orderentry_nnf_v9_51.deleted.display = function(value)
  return "Deleted: "..value
end

-- Dissect: Deleted
nse_nsefo_orderentry_nnf_v9_51.deleted.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.deleted.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.deleted.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.deleted.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.deleted, range, value, display)

  return offset + length, value
end

-- Disclosed Quantity Percent Allowed
nse_nsefo_orderentry_nnf_v9_51.disclosed_quantity_percent_allowed = {}

-- Size: Disclosed Quantity Percent Allowed
nse_nsefo_orderentry_nnf_v9_51.disclosed_quantity_percent_allowed.size = 2

-- Parse: Disclosed Quantity Percent Allowed
nse_nsefo_orderentry_nnf_v9_51.disclosed_quantity_percent_allowed.parse = TvbRange.int

-- Display: Disclosed Quantity Percent Allowed
nse_nsefo_orderentry_nnf_v9_51.disclosed_quantity_percent_allowed.display = function(value)
  return "Disclosed Quantity Percent Allowed: "..value
end

-- Dissect: Disclosed Quantity Percent Allowed
nse_nsefo_orderentry_nnf_v9_51.disclosed_quantity_percent_allowed.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.disclosed_quantity_percent_allowed.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.disclosed_quantity_percent_allowed.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.disclosed_quantity_percent_allowed.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_quantity_percent_allowed, range, value, display)

  return offset + length, value
end

-- Disclosed Vol 1
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_1 = {}

-- Size: Disclosed Vol 1
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_1.size = 4

-- Parse: Disclosed Vol 1
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_1.parse = TvbRange.int

-- Display: Disclosed Vol 1
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_1.display = function(value)
  return "Disclosed Vol 1: "..value
end

-- Dissect: Disclosed Vol 1
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_vol_1, range, value, display)

  return offset + length, value
end

-- Disclosed Vol 2
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_2 = {}

-- Size: Disclosed Vol 2
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_2.size = 4

-- Parse: Disclosed Vol 2
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_2.parse = TvbRange.int

-- Display: Disclosed Vol 2
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_2.display = function(value)
  return "Disclosed Vol 2: "..value
end

-- Dissect: Disclosed Vol 2
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_vol_2, range, value, display)

  return offset + length, value
end

-- Disclosed Vol Remaining 1
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_1 = {}

-- Size: Disclosed Vol Remaining 1
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_1.size = 4

-- Parse: Disclosed Vol Remaining 1
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_1.parse = TvbRange.int

-- Display: Disclosed Vol Remaining 1
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_1.display = function(value)
  return "Disclosed Vol Remaining 1: "..value
end

-- Dissect: Disclosed Vol Remaining 1
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_vol_remaining_1, range, value, display)

  return offset + length, value
end

-- Disclosed Vol Remaining 2
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_2 = {}

-- Size: Disclosed Vol Remaining 2
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_2.size = 4

-- Parse: Disclosed Vol Remaining 2
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_2.parse = TvbRange.int

-- Display: Disclosed Vol Remaining 2
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_2.display = function(value)
  return "Disclosed Vol Remaining 2: "..value
end

-- Dissect: Disclosed Vol Remaining 2
nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_vol_remaining_2, range, value, display)

  return offset + length, value
end

-- Disclosed Volume
nse_nsefo_orderentry_nnf_v9_51.disclosed_volume = {}

-- Size: Disclosed Volume
nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.size = 4

-- Parse: Disclosed Volume
nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.parse = TvbRange.int

-- Display: Disclosed Volume
nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.display = function(value)
  return "Disclosed Volume: "..value
end

-- Dissect: Disclosed Volume
nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_volume, range, value, display)

  return offset + length, value
end

-- Disclosed Volume Remaining
nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining = {}

-- Size: Disclosed Volume Remaining
nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.size = 4

-- Parse: Disclosed Volume Remaining
nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.parse = TvbRange.int

-- Display: Disclosed Volume Remaining
nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.display = function(value)
  return "Disclosed Volume Remaining: "..value
end

-- Dissect: Disclosed Volume Remaining
nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.disclosed_volume_remaining, range, value, display)

  return offset + length, value
end

-- Download Filler
nse_nsefo_orderentry_nnf_v9_51.download_filler = {}

-- Display: Download Filler
nse_nsefo_orderentry_nnf_v9_51.download_filler.display = function(value)
  return "Download Filler: "..value
end

-- Dissect runtime sized field: Download Filler
nse_nsefo_orderentry_nnf_v9_51.download_filler.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.download_filler.display(value, packet, parent, size)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_filler, range, range:raw(), display)

  return offset + size, value
end

-- Download Logon Payload
nse_nsefo_orderentry_nnf_v9_51.download_logon_payload = {}

-- Display: Download Logon Payload
nse_nsefo_orderentry_nnf_v9_51.download_logon_payload.display = function(value)
  return "Download Logon Payload: "..value
end

-- Dissect runtime sized field: Download Logon Payload
nse_nsefo_orderentry_nnf_v9_51.download_logon_payload.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.download_logon_payload.display(value, packet, parent, size)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_logon_payload, range, range:raw(), display)

  return offset + size, value
end

-- Download Payload
nse_nsefo_orderentry_nnf_v9_51.download_payload = {}

-- Display: Download Payload
nse_nsefo_orderentry_nnf_v9_51.download_payload.display = function(value)
  return "Download Payload: "..value
end

-- Dissect runtime sized field: Download Payload
nse_nsefo_orderentry_nnf_v9_51.download_payload.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.download_payload.display(value, packet, parent, size)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_payload, range, range:raw(), display)

  return offset + size, value
end

-- Download User Id
nse_nsefo_orderentry_nnf_v9_51.download_user_id = {}

-- Size: Download User Id
nse_nsefo_orderentry_nnf_v9_51.download_user_id.size = 4

-- Parse: Download User Id
nse_nsefo_orderentry_nnf_v9_51.download_user_id.parse = TvbRange.le_int

-- Display: Download User Id
nse_nsefo_orderentry_nnf_v9_51.download_user_id.display = function(value)
  return "Download User Id: "..value
end

-- Dissect: Download User Id
nse_nsefo_orderentry_nnf_v9_51.download_user_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.download_user_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.download_user_id.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.download_user_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_user_id, range, value, display)

  return offset + length, value
end

-- Dynamic Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.dynamic_cryptographic_iv = {}

-- Size: Dynamic Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.dynamic_cryptographic_iv.size = 8

-- Parse: Dynamic Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.dynamic_cryptographic_iv.parse = TvbRange.int64

-- Display: Dynamic Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.dynamic_cryptographic_iv.display = function(value)
  return "Dynamic Cryptographic Iv: "..value
end

-- Dissect: Dynamic Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.dynamic_cryptographic_iv.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.dynamic_cryptographic_iv.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.dynamic_cryptographic_iv.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.dynamic_cryptographic_iv.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.dynamic_cryptographic_iv, range, value, display)

  return offset + length, value
end

-- End Alpha 1
nse_nsefo_orderentry_nnf_v9_51.end_alpha_1 = {}

-- Size: End Alpha 1
nse_nsefo_orderentry_nnf_v9_51.end_alpha_1.size = 2

-- Display: End Alpha 1
nse_nsefo_orderentry_nnf_v9_51.end_alpha_1.display = function(value)
  return "End Alpha 1: "..value
end

-- Dissect: End Alpha 1
nse_nsefo_orderentry_nnf_v9_51.end_alpha_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.end_alpha_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.end_alpha_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.end_alpha_1, range, value, display)

  return offset + length, value
end

-- End Time
nse_nsefo_orderentry_nnf_v9_51.end_time = {}

-- Size: End Time
nse_nsefo_orderentry_nnf_v9_51.end_time.size = 4

-- Parse: End Time
nse_nsefo_orderentry_nnf_v9_51.end_time.parse = TvbRange.int

-- Dissect: End Time
nse_nsefo_orderentry_nnf_v9_51.end_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.end_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.end_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.end_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.end_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("End Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Entry Date Time
nse_nsefo_orderentry_nnf_v9_51.entry_date_time = {}

-- Size: Entry Date Time
nse_nsefo_orderentry_nnf_v9_51.entry_date_time.size = 4

-- Parse: Entry Date Time
nse_nsefo_orderentry_nnf_v9_51.entry_date_time.parse = TvbRange.int

-- Dissect: Entry Date Time
nse_nsefo_orderentry_nnf_v9_51.entry_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.entry_date_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.entry_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.entry_date_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.entry_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Entry Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Entry Date Time 1
nse_nsefo_orderentry_nnf_v9_51.entry_date_time_1 = {}

-- Size: Entry Date Time 1
nse_nsefo_orderentry_nnf_v9_51.entry_date_time_1.size = 4

-- Parse: Entry Date Time 1
nse_nsefo_orderentry_nnf_v9_51.entry_date_time_1.parse = TvbRange.int

-- Dissect: Entry Date Time 1
nse_nsefo_orderentry_nnf_v9_51.entry_date_time_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.entry_date_time_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.entry_date_time_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.entry_date_time_1
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.entry_date_time_1_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Entry Date Time 1: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Error Code
nse_nsefo_orderentry_nnf_v9_51.error_code = {}

-- Size: Error Code
nse_nsefo_orderentry_nnf_v9_51.error_code.size = 2

-- Parse: Error Code
nse_nsefo_orderentry_nnf_v9_51.error_code.parse = TvbRange.int

-- Display: Error Code
nse_nsefo_orderentry_nnf_v9_51.error_code.display = function(value)
  if value == 293 then
    return "Error Code: Invalid Instrument Type (293)"
  end
  if value == 509 then
    return "Error Code: Order Number Invalid (509)"
  end
  if value == 8049 then
    return "Error Code: Ord Cxl Initiator Auc Not Allowed (8049)"
  end
  if value == 8485 then
    return "Error Code: Auction Number Invalid (8485)"
  end
  if value == 16000 then
    return "Error Code: Market Closed (16000)"
  end
  if value == 16001 then
    return "Error Code: E Invalid User (16001)"
  end
  if value == 16003 then
    return "Error Code: Error Bad Trans Code (16003)"
  end
  if value == 16004 then
    return "Error Code: E User Already Signed On (16004)"
  end
  if value == 16005 then
    return "Error Code: E Invalid Signoff (16005)"
  end
  if value == 16006 then
    return "Error Code: E Invalid Signon (16006)"
  end
  if value == 16007 then
    return "Error Code: E Signon Not Possible (16007)"
  end
  if value == 16012 then
    return "Error Code: Err Invalid Symbol (16012)"
  end
  if value == 16013 then
    return "Error Code: Err Invalid Order Number (16013)"
  end
  if value == 16014 then
    return "Error Code: E Not Your Order (16014)"
  end
  if value == 16015 then
    return "Error Code: E Not Your Fill (16015)"
  end
  if value == 16016 then
    return "Error Code: E Invalid Fill Number (16016)"
  end
  if value == 16019 then
    return "Error Code: E Stock Not Found (16019)"
  end
  if value == 16020 then
    return "Error Code: E Order Price Out Of Revised Price Ra (16020)"
  end
  if value == 16035 then
    return "Error Code: Security Not Available (16035)"
  end
  if value == 16041 then
    return "Error Code: Broker Not Found (16041)"
  end
  if value == 16042 then
    return "Error Code: User Not Found (16042)"
  end
  if value == 16043 then
    return "Error Code: Duplicate Record (16043)"
  end
  if value == 16044 then
    return "Error Code: E Order Modified (16044)"
  end
  if value == 16049 then
    return "Error Code: Stock Suspended (16049)"
  end
  if value == 16052 then
    return "Error Code: Err Function Not Available (16052)"
  end
  if value == 16053 then
    return "Error Code: E Change Password (16053)"
  end
  if value == 16054 then
    return "Error Code: Err Invalid Branch (16054)"
  end
  if value == 16056 then
    return "Error Code: Oe Program Error (16056)"
  end
  if value == 16063 then
    return "Error Code: Err Invalid Status (16063)"
  end
  if value == 16070 then
    return "Error Code: Err Data Not Changed (16070)"
  end
  if value == 16086 then
    return "Error Code: E Dup Trd Cxl Request (16086)"
  end
  if value == 16098 then
    return "Error Code: Err Invalid Buyer User Id (16098)"
  end
  if value == 16099 then
    return "Error Code: Err Invalid Seller User Id (16099)"
  end
  if value == 16100 then
    return "Error Code: E Invalid Version (16100)"
  end
  if value == 16104 then
    return "Error Code: Oe System Error (16104)"
  end
  if value == 16134 then
    return "Error Code: Err User Disabled (16134)"
  end
  if value == 16145 then
    return "Error Code: Oe Invalid Stock Status (16145)"
  end
  if value == 16148 then
    return "Error Code: Err Invalid User Id (16148)"
  end
  if value == 16154 then
    return "Error Code: Err Invalid Trader Id (16154)"
  end
  if value == 16169 then
    return "Error Code: Oe Ato In Open (16169)"
  end
  if value == 16198 then
    return "Error Code: E Dup Request (16198)"
  end
  if value == 16227 then
    return "Error Code: E Only Cp Allowed (16227)"
  end
  if value == 16228 then
    return "Error Code: E Sl Mit Nt Not Allowed Pclose (16228)"
  end
  if value == 16229 then
    return "Error Code: E Gtc Gtd Ord Not Allowed Pclose (16229)"
  end
  if value == 16230 then
    return "Error Code: Oe Cont Mod Not Allowed (16230)"
  end
  if value == 16231 then
    return "Error Code: Trd Cont Mod Not Allowed (16231)"
  end
  if value == 16233 then
    return "Error Code: Str Pro Partivipant Invalid (16233)"
  end
  if value == 16247 then
    return "Error Code: Error Invalid Price (16247)"
  end
  if value == 16251 then
    return "Error Code: Oe Diff Trd Mod Vol (16251)"
  end
  if value == 16260 then
    return "Error Code: Error User Not Exists In System (16260)"
  end
  if value == 16264 then
    return "Error Code: Err Already Deleted (16264)"
  end
  if value == 16273 then
    return "Error Code: Record Not Found (16273)"
  end
  if value == 16278 then
    return "Error Code: Oe Markets Closed (16278)"
  end
  if value == 16279 then
    return "Error Code: Oe Security Not Admitted (16279)"
  end
  if value == 16280 then
    return "Error Code: Oe Security Matured (16280)"
  end
  if value == 16281 then
    return "Error Code: Oe Security Expelled (16281)"
  end
  if value == 16282 then
    return "Error Code: Oe Issued Cap Exceeds (16282)"
  end
  if value == 16283 then
    return "Error Code: Oe Price Not Mult (16283)"
  end
  if value == 16284 then
    return "Error Code: Oe Price Exceeds Day Min Max (16284)"
  end
  if value == 16285 then
    return "Error Code: Oe Is Not Active (16285)"
  end
  if value == 16300 then
    return "Error Code: E System Wrong State (16300)"
  end
  if value == 16303 then
    return "Error Code: Oe Auction Pending (16303)"
  end
  if value == 16307 then
    return "Error Code: Oe Qty Freeze Can (16307)"
  end
  if value == 16308 then
    return "Error Code: Oe Price Freeze Can (16308)"
  end
  if value == 16311 then
    return "Error Code: Oe Sol Period Over (16311)"
  end
  if value == 16312 then
    return "Error Code: Oe Comp Period Over (16312)"
  end
  if value == 16313 then
    return "Error Code: Oe Auc Period Greater (16313)"
  end
  if value == 16315 then
    return "Error Code: Oe Limit Trigger (16315)"
  end
  if value == 16316 then
    return "Error Code: Oe Trigger Price Not Mult (16316)"
  end
  if value == 16317 then
    return "Error Code: Oe No Aon Attrib (16317)"
  end
  if value == 16318 then
    return "Error Code: Oe No Mf Attrib (16318)"
  end
  if value == 16319 then
    return "Error Code: Oe No Aon In Attrib 1 (16319)"
  end
  if value == 16320 then
    return "Error Code: Oe No Mf Attrib 1 (16320)"
  end
  if value == 16321 then
    return "Error Code: Oe Mf Greater Disc (16321)"
  end
  if value == 16322 then
    return "Error Code: Oe Mf Not Mult (16322)"
  end
  if value == 16323 then
    return "Error Code: Oe Mf Greater Original (16323)"
  end
  if value == 16324 then
    return "Error Code: Oe Disc Greater Original (16324)"
  end
  if value == 16325 then
    return "Error Code: Oe Disc Not Mult (16325)"
  end
  if value == 16326 then
    return "Error Code: Oe Gtd Greater (16326)"
  end
  if value == 16327 then
    return "Error Code: Oe Quantity Gerater Rl (16327)"
  end
  if value == 16328 then
    return "Error Code: Oe Quantity Not Mult Rl (16328)"
  end
  if value == 16329 then
    return "Error Code: Oe Broker Not Permitted (16329)"
  end
  if value == 16330 then
    return "Error Code: Oe Is Suspended (16330)"
  end
  if value == 16333 then
    return "Error Code: Oe Branch Li Mit Exceeded (16333)"
  end
  if value == 16343 then
    return "Error Code: Oe Ord Can Changed (16343)"
  end
  if value == 16344 then
    return "Error Code: Oe Ord Cannot Cancel (16344)"
  end
  if value == 16345 then
    return "Error Code: Oe Init Ord Cancel (16345)"
  end
  if value == 16346 then
    return "Error Code: Oe Ord Cannot Modify (16346)"
  end
  if value == 16348 then
    return "Error Code: Err Trading Not Allowed (16348)"
  end
  if value == 16357 then
    return "Error Code: Oe Nt Rejected (16357)"
  end
  if value == 16363 then
    return "Error Code: Chg St Exists (16363)"
  end
  if value == 16369 then
    return "Error Code: Oe Security In Preopen (16369)"
  end
  if value == 16372 then
    return "Error Code: Oe Inq Not Allowed (16372)"
  end
  if value == 16387 then
    return "Error Code: Oe Security Ineligible (16387)"
  end
  if value == 16388 then
    return "Error Code: E Fok Order Cancelled (16388)"
  end
  if value == 16392 then
    return "Error Code: Turnover Limit Not Provided (16392)"
  end
  if value == 16397 then
    return "Error Code: Err Cannot Mod Auc Order (16397)"
  end
  if value == 16400 then
    return "Error Code: Oe Max Dq Allowed (16400)"
  end
  if value == 16404 then
    return "Error Code: Oe Admin Susp Can (16404)"
  end
  if value == 16405 then
    return "Error Code: E Invalid Buy Sell Type (16405)"
  end
  if value == 16406 then
    return "Error Code: E Invalid Book Type (16406)"
  end
  if value == 16408 then
    return "Error Code: E Invalid Trigger Price (16408)"
  end
  if value == 16414 then
    return "Error Code: E Invalid Pro Client (16414)"
  end
  if value == 16415 then
    return "Error Code: E Invalid Instructions (16415)"
  end
  if value == 16416 then
    return "Error Code: E Invalid Order Parameters (16416)"
  end
  if value == 16418 then
    return "Error Code: E Nnf Req Exceeded (16418)"
  end
  if value == 16419 then
    return "Error Code: Invalid Order (16419)"
  end
  if value == 16420 then
    return "Error Code: Err Box Rate Exceeded At Millisecond Level (16420)"
  end
  if value == 16440 then
    return "Error Code: E Gtd Gt Maturity (16440)"
  end
  if value == 16441 then
    return "Error Code: Dq Not Allowed In Preopen (16441)"
  end
  if value == 16442 then
    return "Error Code: St Ord Not Allowed Popen (16442)"
  end
  if value == 16443 then
    return "Error Code: E Ord Lim Exceeds Ord Val Lim (16443)"
  end
  if value == 16444 then
    return "Error Code: Err Usr Ord Value Limit Exceeded (16444)"
  end
  if value == 16445 then
    return "Error Code: Sl Not Allowed (16445)"
  end
  if value == 16446 then
    return "Error Code: Mit Not Allowed (16446)"
  end
  if value == 16447 then
    return "Error Code: E Ord Not Allowed In Preopen (16447)"
  end
  if value == 16448 then
    return "Error Code: Error Sl Lmt Rsnblty Check (16448)"
  end
  if value == 16514 then
    return "Error Code: E Not Modifiable (16514)"
  end
  if value == 16518 then
    return "Error Code: E Tm Cm Does Not Exist (16518)"
  end
  if value == 16521 then
    return "Error Code: E Not Clg Mem (16521)"
  end
  if value == 16523 then
    return "Error Code: E User Not Corp Mgr (16523)"
  end
  if value == 16532 then
    return "Error Code: E Pm Cm Invalid (16532)"
  end
  if value == 16533 then
    return "Error Code: E Corp Mgr Vu Mod (16533)"
  end
  if value == 16541 then
    return "Error Code: E Invalid Participant (16541)"
  end
  if value == 16550 then
    return "Error Code: E Trade Approved By Cm (16550)"
  end
  if value == 16552 then
    return "Error Code: E Cm Stock Suspended (16552)"
  end
  if value == 16554 then
    return "Error Code: E Broker Not Permitted In Fut (16554)"
  end
  if value == 16555 then
    return "Error Code: E Broker Not Permitted In Opt (16555)"
  end
  if value == 16556 then
    return "Error Code: E Qty Less Than Min Lot (16556)"
  end
  if value == 16557 then
    return "Error Code: E Disc Qty Less Than Min Lot (16557)"
  end
  if value == 16558 then
    return "Error Code: E Mf Qty Less Than Min Lot (16558)"
  end
  if value == 16560 then
    return "Error Code: E Already Rejected (16560)"
  end
  if value == 16561 then
    return "Error Code: E Nt Orders Not Allowed (16561)"
  end
  if value == 16562 then
    return "Error Code: E Nt Trade Not Allowed (16562)"
  end
  if value == 16566 then
    return "Error Code: E Inconsistent Broker Branch (16566)"
  end
  if value == 16570 then
    return "Error Code: M Post Close Start (16570)"
  end
  if value == 16571 then
    return "Error Code: M Post Close Ended (16571)"
  end
  if value == 16572 then
    return "Error Code: M Post Close Trades (16572)"
  end
  if value == 16573 then
    return "Error Code: E Invalid Msg Length (16573)"
  end
  if value == 16574 then
    return "Error Code: E Invalid Open Close Type (16574)"
  end
  if value == 16576 then
    return "Error Code: E Nnf Inq Req Exceeded (16576)"
  end
  if value == 16577 then
    return "Error Code: E Participant And Volume Changed (16577)"
  end
  if value == 16578 then
    return "Error Code: E Invalid Cover Uncover Type (16578)"
  end
  if value == 16580 then
    return "Error Code: E Illegal Participant (16580)"
  end
  if value == 16581 then
    return "Error Code: E Invalid Fill Price (16581)"
  end
  if value == 16583 then
    return "Error Code: E Pro No Participant (16583)"
  end
  if value == 16585 then
    return "Error Code: E Invalid Account No (16585)"
  end
  if value == 16586 then
    return "Error Code: E Allow No Participant Order (16586)"
  end
  if value == 16589 then
    return "Error Code: M Delete All Orders (16589)"
  end
  if value == 16597 then
    return "Error Code: E Cum Ur Ord Val Limit Exceede (16597)"
  end
  if value == 16598 then
    return "Error Code: E Branch Ord Val Limit Exceeded (16598)"
  end
  if value == 16600 then
    return "Error Code: Err Ord Val Exceeded (16600)"
  end
  if value == 16601 then
    return "Error Code: Err Preopen Order Reject (16601)"
  end
  if value == 16602 then
    return "Error Code: E Dealer Value Limit Exceeds (16602)"
  end
  if value == 16604 then
    return "Error Code: E Participant Not Found (16604)"
  end
  if value == 16605 then
    return "Error Code: E Either Leg Failed (16605)"
  end
  if value == 16606 then
    return "Error Code: E Qty Greater Than Freeze Qty (16606)"
  end
  if value == 16607 then
    return "Error Code: E Spread Not Allowed (16607)"
  end
  if value == 16609 then
    return "Error Code: E Spread Allowed If Stock Open (16609)"
  end
  if value == 16610 then
    return "Error Code: E Qty Should Be Same (16610)"
  end
  if value == 16611 then
    return "Error Code: E Ord Mod Qty Frz Not Allowed (16611)"
  end
  if value == 16612 then
    return "Error Code: E Trade Rec Modified (16612)"
  end
  if value == 16615 then
    return "Error Code: E Tm Order Cant Be Modified (16615)"
  end
  if value == 16616 then
    return "Error Code: E Tm Order Cant Be Cancelled (16616)"
  end
  if value == 16617 then
    return "Error Code: E Tm Trade Cant Be Manipulated (16617)"
  end
  if value == 16625 then
    return "Error Code: E Cm Of Tm Suspended (16625)"
  end
  if value == 16626 then
    return "Error Code: E Expdate Not In Ascending Ord (16626)"
  end
  if value == 16627 then
    return "Error Code: E Invalid Contract Comb (16627)"
  end
  if value == 16628 then
    return "Error Code: E Bm Cannot Cancel Cm Orders (16628)"
  end
  if value == 16629 then
    return "Error Code: E Bm Cannot Cancel Bm Orders (16629)"
  end
  if value == 16630 then
    return "Error Code: E Cm Cannot Cancel Cm Orders (16630)"
  end
  if value == 16631 then
    return "Error Code: E Spread In Different Underlying (16631)"
  end
  if value == 16632 then
    return "Error Code: E Invalid Cli Ac (16632)"
  end
  if value == 16636 then
    return "Error Code: E Br Ord Limit Fut Buy Exceeded (16636)"
  end
  if value == 16637 then
    return "Error Code: E Br Ord Limit Fut Sell Exceeded (16637)"
  end
  if value == 16638 then
    return "Error Code: E Br Ord Limit Opt Buy Exceeded (16638)"
  end
  if value == 16639 then
    return "Error Code: E Br Ord Limit Opt Sell Exceeded (16639)"
  end
  if value == 16640 then
    return "Error Code: E Ur Ord Limit Fut Buy Exceeded (16640)"
  end
  if value == 16641 then
    return "Error Code: E Ur Ord Limit Fut Sell Exceeded (16641)"
  end
  if value == 16642 then
    return "Error Code: E Ur Ord Limit Opt Buy Exceeded (16642)"
  end
  if value == 16643 then
    return "Error Code: E Ur Ord Limit Opt Sell Exceeded (16643)"
  end
  if value == 16645 then
    return "Error Code: E Cant Appr Bhav Copy Generated (16645)"
  end
  if value == 16646 then
    return "Error Code: E Collateral Lmt Chk (16646)"
  end
  if value == 16656 then
    return "Error Code: E Address Not Found (16656)"
  end
  if value == 16662 then
    return "Error Code: E Stk In Popen (16662)"
  end
  if value == 16666 then
    return "Error Code: E Invalid Nnf Field (16666)"
  end
  if value == 16667 then
    return "Error Code: E Gtcgtd Not Allowed (16667)"
  end
  if value == 16683 then
    return "Error Code: Err User Already Signed Off (16683)"
  end
  if value == 16684 then
    return "Error Code: Err No Privilege (16684)"
  end
  if value == 16686 then
    return "Error Code: Closeout Order Reject (16686)"
  end
  if value == 16687 then
    return "Error Code: Closeout Frz Reject (16687)"
  end
  if value == 16688 then
    return "Error Code: Closeout Not Allowed (16688)"
  end
  if value == 16690 then
    return "Error Code: Closeout Trdmod Reject (16690)"
  end
  if value == 16706 then
    return "Error Code: Partial Order Reject (16706)"
  end
  if value == 16708 then
    return "Error Code: Partial Quick Order Cxl Rej (16708)"
  end
  if value == 16711 then
    return "Error Code: Error Invalid Sprd Combination (16711)"
  end
  if value == 16713 then
    return "Error Code: E Price Diff Out Of Range (16713)"
  end
  if value == 16725 then
    return "Error Code: Rms Rejected In Preopen (16725)"
  end
  if value == 16730 then
    return "Error Code: Error Algoid Nnfid Mismatch 1 (16730)"
  end
  if value == 16731 then
    return "Error Code: Error Algoid Nnfid Mismatch 2 (16731)"
  end
  if value == 16732 then
    return "Error Code: Error Algo Mkt Not Allowed (16732)"
  end
  if value == 16733 then
    return "Error Code: Error Invalid Nnf Id (16733)"
  end
  if value == 16735 then
    return "Error Code: Error 13 Digit Of Nnfid Invalid (16735)"
  end
  if value == 16736 then
    return "Error Code: Error Algoid Nnfid Mismatch 3 (16736)"
  end
  if value == 16749 then
    return "Error Code: Error Preopn Ato Mod Can Rej (16749)"
  end
  if value == 16752 then
    return "Error Code: Error Preopn Ato Not Allowed (16752)"
  end
  if value == 16778 then
    return "Error Code: Err Usr Not Found In Nnf File (16778)"
  end
  if value == 16793 then
    return "Error Code: E Vc Order Rejected (16793)"
  end
  if value == 16794 then
    return "Error Code: E Ssd Order Rejected (16794)"
  end
  if value == 16795 then
    return "Error Code: E Order Cancelled For Vc (16795)"
  end
  if value == 16796 then
    return "Error Code: E Order Cancelled For Ssd (16796)"
  end
  if value == 16797 then
    return "Error Code: Msg Code Voluntary Close Out Status (16797)"
  end
  if value == 16798 then
    return "Error Code: Msg Code Suspended Status (16798)"
  end
  if value == 16803 then
    return "Error Code: E Bo Price Out Of Range (16803)"
  end
  if value == 16804 then
    return "Error Code: E Bo Excess Quantity (16804)"
  end
  if value == 16805 then
    return "Error Code: E User Ineligible For Bulk Orders (16805)"
  end
  if value == 16806 then
    return "Error Code: E User Not Allowed For Regular (16806)"
  end
  if value == 16807 then
    return "Error Code: E Account Debarred (16807)"
  end
  if value == 16816 then
    return "Error Code: E Account Debarred By Pit (16816)"
  end
  if value == 16810 then
    return "Error Code: Err Usr Already Unlcked (16810)"
  end
  if value == 16811 then
    return "Error Code: Err Duplicate Unlck Alrt (16811)"
  end
  if value == 17022 then
    return "Error Code: Err Actv Num Of Usrs In Brnch Exceeded (17022)"
  end
  if value == 17039 then
    return "Error Code: Ec Trd Mod Rej Cli Cp Mod Not Allowed (17039)"
  end
  if value == 17045 then
    return "Error Code: Error Quantity Lim Exceeds Qty Val Lim (17045)"
  end
  if value == 17046 then
    return "Error Code: User Trd Mod Disabled (17046)"
  end
  if value == 16055 then
    return "Error Code: Preopen Trade Cancellation Not Allowed (16055)"
  end
  if value == 17063 then
    return "Error Code: Err Depndent Sessn Not Active (17063)"
  end
  if value == 17070 then
    return "Error Code: E Trd Price Out Of Stock Tpp (17070)"
  end
  if value == 17071 then
    return "Error Code: E Order Cancelled For Self Trade (17071)"
  end
  if value == 17101 then
    return "Error Code: E Invalid Packet (17101)"
  end
  if value == 17102 then
    return "Error Code: Sssssse Hearbeat Not Received (17102)"
  end
  if value == 17104 then
    return "Error Code: E Invalid Box Id (17104)"
  end
  if value == 17105 then
    return "Error Code: E Seq No Mismatch (17105)"
  end
  if value == 17106 then
    return "Error Code: E Box Rate Exceeded (17106)"
  end
  if value == 17107 then
    return "Error Code: Error Hb Rate Exceeded (17107)"
  end
  if value == 17142 then
    return "Error Code: E Max User Count Exceeded (17142)"
  end
  if value == 16403 then
    return "Error Code: E Invalid Box Ip Combination (16403)"
  end
  if value == 17177 then
    return "Error Code: Err Invalid Pan Id (17177)"
  end
  if value == 17179 then
    return "Error Code: Err Invalid Algo Id (17179)"
  end
  if value == 17180 then
    return "Error Code: Err Invalid Value In Reserved (17180)"
  end
  if value == 17185 then
    return "Error Code: Err Algo Id Disabled (17185)"
  end
  if value == 17186 then
    return "Error Code: Err Order Cancelled Algoid Disabled (17186)"
  end
  if value == 19028 then
    return "Error Code: Err Checksum Failed Gr (19028)"
  end
  if value == 19029 then
    return "Error Code: Err Multiple Gr Query Rcv (19029)"
  end
  if value == 17181 then
    return "Error Code: Err Mkt Order Not Allowed (17181)"
  end
  if value == 17182 then
    return "Error Code: Err Trade Beyond Markup Price (17182)"
  end
  if value == 19030 then
    return "Error Code: Err Encryption Flag Mismatch (19030)"
  end
  if value == 19031 then
    return "Error Code: Err Md 5 Checksum Failure (19031)"
  end
  if value == 17184 then
    return "Error Code: Err User Having Null Rights (17184)"
  end
  if value == 0 then
    return "Error Code: No Error"
  end

  return "Error Code: Unknown("..value..")"
end

-- Dissect: Error Code
nse_nsefo_orderentry_nnf_v9_51.error_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.error_code.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.error_code.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.error_code.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.error_code, range, value, display)

  return offset + length, value
end

-- Error Message
nse_nsefo_orderentry_nnf_v9_51.error_message = {}

-- Size: Error Message
nse_nsefo_orderentry_nnf_v9_51.error_message.size = 128

-- Display: Error Message
nse_nsefo_orderentry_nnf_v9_51.error_message.display = function(value)
  return "Error Message: "..value
end

-- Dissect: Error Message
nse_nsefo_orderentry_nnf_v9_51.error_message.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.error_message.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.error_message.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.error_message, range, value, display)

  return offset + length, value
end

-- Ex Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction = {}

-- Size: Ex Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.size = 2

-- Parse: Ex Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.parse = TvbRange.int

-- Display: Ex Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.labels = {
  [0] = "Ex Market Status Auction: Pre Open (0)",
  [1] = "Ex Market Status Auction: Open (1)",
  [2] = "Ex Market Status Auction: Closed (2)",
  [3] = "Ex Market Status Auction: Pre Open Ended (3)",
  [4] = "Ex Market Status Auction: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.labels[value] or "Ex Market Status Auction: Unknown("..value..")"
end

-- Dissect: Ex Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_market_status_auction, range, value, display)

  return offset + length, value
end

-- Ex Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal = {}

-- Size: Ex Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.size = 2

-- Parse: Ex Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.parse = TvbRange.int

-- Display: Ex Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.labels = {
  [0] = "Ex Market Status Normal: Pre Open (0)",
  [1] = "Ex Market Status Normal: Open (1)",
  [2] = "Ex Market Status Normal: Closed (2)",
  [3] = "Ex Market Status Normal: Pre Open Ended (3)",
  [4] = "Ex Market Status Normal: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.labels[value] or "Ex Market Status Normal: Unknown("..value..")"
end

-- Dissect: Ex Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_market_status_normal, range, value, display)

  return offset + length, value
end

-- Ex Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot = {}

-- Size: Ex Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.size = 2

-- Parse: Ex Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.parse = TvbRange.int

-- Display: Ex Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.labels = {
  [0] = "Ex Market Status Oddlot: Pre Open (0)",
  [1] = "Ex Market Status Oddlot: Open (1)",
  [2] = "Ex Market Status Oddlot: Closed (2)",
  [3] = "Ex Market Status Oddlot: Pre Open Ended (3)",
  [4] = "Ex Market Status Oddlot: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.labels[value] or "Ex Market Status Oddlot: Unknown("..value..")"
end

-- Dissect: Ex Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_market_status_oddlot, range, value, display)

  return offset + length, value
end

-- Ex Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot = {}

-- Size: Ex Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.size = 2

-- Parse: Ex Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.parse = TvbRange.int

-- Display: Ex Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.labels = {
  [0] = "Ex Market Status Spot: Pre Open (0)",
  [1] = "Ex Market Status Spot: Open (1)",
  [2] = "Ex Market Status Spot: Closed (2)",
  [3] = "Ex Market Status Spot: Pre Open Ended (3)",
  [4] = "Ex Market Status Spot: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.labels[value] or "Ex Market Status Spot: Unknown("..value..")"
end

-- Dissect: Ex Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_market_status_spot, range, value, display)

  return offset + length, value
end

-- Exercise End Date
nse_nsefo_orderentry_nnf_v9_51.exercise_end_date = {}

-- Size: Exercise End Date
nse_nsefo_orderentry_nnf_v9_51.exercise_end_date.size = 4

-- Parse: Exercise End Date
nse_nsefo_orderentry_nnf_v9_51.exercise_end_date.parse = TvbRange.int

-- Dissect: Exercise End Date
nse_nsefo_orderentry_nnf_v9_51.exercise_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.exercise_end_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.exercise_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.exercise_end_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.exercise_end_date_utc end

  local seconds = value + 315532800
  local nanos = 0
  parent:add(field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- Exercise Start Date
nse_nsefo_orderentry_nnf_v9_51.exercise_start_date = {}

-- Size: Exercise Start Date
nse_nsefo_orderentry_nnf_v9_51.exercise_start_date.size = 4

-- Parse: Exercise Start Date
nse_nsefo_orderentry_nnf_v9_51.exercise_start_date.parse = TvbRange.int

-- Dissect: Exercise Start Date
nse_nsefo_orderentry_nnf_v9_51.exercise_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.exercise_start_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.exercise_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.exercise_start_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.exercise_start_date_utc end

  local seconds = value + 315532800
  local nanos = 0
  parent:add(field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- Exp Day
nse_nsefo_orderentry_nnf_v9_51.exp_day = {}

-- Size: Exp Day
nse_nsefo_orderentry_nnf_v9_51.exp_day.size = 2

-- Parse: Exp Day
nse_nsefo_orderentry_nnf_v9_51.exp_day.parse = TvbRange.int

-- Display: Exp Day
nse_nsefo_orderentry_nnf_v9_51.exp_day.display = function(value)
  return "Exp Day: "..value
end

-- Dissect: Exp Day
nse_nsefo_orderentry_nnf_v9_51.exp_day.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.exp_day.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.exp_day.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.exp_day.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.exp_day, range, value, display)

  return offset + length, value
end

-- Exp Month
nse_nsefo_orderentry_nnf_v9_51.exp_month = {}

-- Size: Exp Month
nse_nsefo_orderentry_nnf_v9_51.exp_month.size = 2

-- Parse: Exp Month
nse_nsefo_orderentry_nnf_v9_51.exp_month.parse = TvbRange.int

-- Display: Exp Month
nse_nsefo_orderentry_nnf_v9_51.exp_month.display = function(value)
  return "Exp Month: "..value
end

-- Dissect: Exp Month
nse_nsefo_orderentry_nnf_v9_51.exp_month.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.exp_month.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.exp_month.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.exp_month.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.exp_month, range, value, display)

  return offset + length, value
end

-- Exp Year
nse_nsefo_orderentry_nnf_v9_51.exp_year = {}

-- Size: Exp Year
nse_nsefo_orderentry_nnf_v9_51.exp_year.size = 2

-- Parse: Exp Year
nse_nsefo_orderentry_nnf_v9_51.exp_year.parse = TvbRange.int

-- Display: Exp Year
nse_nsefo_orderentry_nnf_v9_51.exp_year.display = function(value)
  return "Exp Year: "..value
end

-- Dissect: Exp Year
nse_nsefo_orderentry_nnf_v9_51.exp_year.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.exp_year.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.exp_year.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.exp_year.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.exp_year, range, value, display)

  return offset + length, value
end

-- Expiry Date
nse_nsefo_orderentry_nnf_v9_51.expiry_date = {}

-- Size: Expiry Date
nse_nsefo_orderentry_nnf_v9_51.expiry_date.size = 4

-- Parse: Expiry Date
nse_nsefo_orderentry_nnf_v9_51.expiry_date.parse = TvbRange.int

-- Dissect: Expiry Date
nse_nsefo_orderentry_nnf_v9_51.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.expiry_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.expiry_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.expiry_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.expiry_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Expiry Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Expirydate 1
nse_nsefo_orderentry_nnf_v9_51.expirydate_1 = {}

-- Size: Expirydate 1
nse_nsefo_orderentry_nnf_v9_51.expirydate_1.size = 4

-- Parse: Expirydate 1
nse_nsefo_orderentry_nnf_v9_51.expirydate_1.parse = TvbRange.int

-- Dissect: Expirydate 1
nse_nsefo_orderentry_nnf_v9_51.expirydate_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.expirydate_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.expirydate_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.expirydate_1
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.expirydate_1_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Expirydate 1: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Expirydate 2
nse_nsefo_orderentry_nnf_v9_51.expirydate_2 = {}

-- Size: Expirydate 2
nse_nsefo_orderentry_nnf_v9_51.expirydate_2.size = 4

-- Parse: Expirydate 2
nse_nsefo_orderentry_nnf_v9_51.expirydate_2.parse = TvbRange.int

-- Dissect: Expirydate 2
nse_nsefo_orderentry_nnf_v9_51.expirydate_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.expirydate_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.expirydate_2.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.expirydate_2
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.expirydate_2_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Expirydate 2: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Expulsion Date
nse_nsefo_orderentry_nnf_v9_51.expulsion_date = {}

-- Size: Expulsion Date
nse_nsefo_orderentry_nnf_v9_51.expulsion_date.size = 4

-- Parse: Expulsion Date
nse_nsefo_orderentry_nnf_v9_51.expulsion_date.parse = TvbRange.int

-- Dissect: Expulsion Date
nse_nsefo_orderentry_nnf_v9_51.expulsion_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.expulsion_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.expulsion_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.expulsion_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.expulsion_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Expulsion Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Extrinsic Value
nse_nsefo_orderentry_nnf_v9_51.extrinsic_value = {}

-- Size: Extrinsic Value
nse_nsefo_orderentry_nnf_v9_51.extrinsic_value.size = 4

-- Parse: Extrinsic Value
nse_nsefo_orderentry_nnf_v9_51.extrinsic_value.parse = TvbRange.int

-- Display: Extrinsic Value
nse_nsefo_orderentry_nnf_v9_51.extrinsic_value.display = function(value)
  return "Extrinsic Value: "..value
end

-- Dissect: Extrinsic Value
nse_nsefo_orderentry_nnf_v9_51.extrinsic_value.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.extrinsic_value.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.extrinsic_value.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.extrinsic_value.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.extrinsic_value, range, value, display)

  return offset + length, value
end

-- Fifth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1 = {}

-- Size: Fifth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.size = 1

-- Parse: Fifth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.parse = TvbRange.bytes

-- Display: Fifth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.display = function(value)
  return "Fifth Reserved 1: "..value
end

-- Dissect: Fifth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.fifth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- Fill Number
nse_nsefo_orderentry_nnf_v9_51.fill_number = {}

-- Size: Fill Number
nse_nsefo_orderentry_nnf_v9_51.fill_number.size = 4

-- Parse: Fill Number
nse_nsefo_orderentry_nnf_v9_51.fill_number.parse = TvbRange.int

-- Display: Fill Number
nse_nsefo_orderentry_nnf_v9_51.fill_number.display = function(value)
  return "Fill Number: "..value
end

-- Dissect: Fill Number
nse_nsefo_orderentry_nnf_v9_51.fill_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.fill_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.fill_number.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.fill_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.fill_number, range, value, display)

  return offset + length, value
end

-- Fill Price
nse_nsefo_orderentry_nnf_v9_51.fill_price = {}

-- Size: Fill Price
nse_nsefo_orderentry_nnf_v9_51.fill_price.size = 4

-- Parse: Fill Price
nse_nsefo_orderentry_nnf_v9_51.fill_price.parse = TvbRange.int

-- Display: Fill Price
nse_nsefo_orderentry_nnf_v9_51.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
nse_nsefo_orderentry_nnf_v9_51.fill_price.translate = function(raw)
  return raw/100
end

-- Dissect: Fill Price
nse_nsefo_orderentry_nnf_v9_51.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.fill_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.fill_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.fill_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.fill_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.fill_price, range, value, display)

  return offset + length, value
end

-- Fill Quantity
nse_nsefo_orderentry_nnf_v9_51.fill_quantity = {}

-- Size: Fill Quantity
nse_nsefo_orderentry_nnf_v9_51.fill_quantity.size = 4

-- Parse: Fill Quantity
nse_nsefo_orderentry_nnf_v9_51.fill_quantity.parse = TvbRange.int

-- Display: Fill Quantity
nse_nsefo_orderentry_nnf_v9_51.fill_quantity.display = function(value)
  return "Fill Quantity: "..value
end

-- Dissect: Fill Quantity
nse_nsefo_orderentry_nnf_v9_51.fill_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.fill_quantity.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.fill_quantity.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.fill_quantity.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.fill_quantity, range, value, display)

  return offset + length, value
end

-- Fill Volume
nse_nsefo_orderentry_nnf_v9_51.fill_volume = {}

-- Size: Fill Volume
nse_nsefo_orderentry_nnf_v9_51.fill_volume.size = 4

-- Parse: Fill Volume
nse_nsefo_orderentry_nnf_v9_51.fill_volume.parse = TvbRange.int

-- Display: Fill Volume
nse_nsefo_orderentry_nnf_v9_51.fill_volume.display = function(value)
  return "Fill Volume: "..value
end

-- Dissect: Fill Volume
nse_nsefo_orderentry_nnf_v9_51.fill_volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.fill_volume.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.fill_volume.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.fill_volume.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.fill_volume, range, value, display)

  return offset + length, value
end

-- Filler
nse_nsefo_orderentry_nnf_v9_51.filler = {}

-- Size: Filler
nse_nsefo_orderentry_nnf_v9_51.filler.size = 1

-- Parse: Filler
nse_nsefo_orderentry_nnf_v9_51.filler.parse = TvbRange.bytes

-- Display: Filler
nse_nsefo_orderentry_nnf_v9_51.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
nse_nsefo_orderentry_nnf_v9_51.filler.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-- Filler 1
nse_nsefo_orderentry_nnf_v9_51.filler_1 = {}

-- Size: Filler 1
nse_nsefo_orderentry_nnf_v9_51.filler_1.size = 1

-- Parse: Filler 1
nse_nsefo_orderentry_nnf_v9_51.filler_1.parse = TvbRange.bytes

-- Display: Filler 1
nse_nsefo_orderentry_nnf_v9_51.filler_1.display = function(value)
  return "Filler 1: "..value
end

-- Dissect: Filler 1
nse_nsefo_orderentry_nnf_v9_51.filler_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_1, range, range:raw(), display)

  return offset + length, value
end

-- Filler 116
nse_nsefo_orderentry_nnf_v9_51.filler_116 = {}

-- Size: Filler 116
nse_nsefo_orderentry_nnf_v9_51.filler_116.size = 2

-- Parse: Filler 116
nse_nsefo_orderentry_nnf_v9_51.filler_116.parse = TvbRange.bytes

-- Display: Filler 116
nse_nsefo_orderentry_nnf_v9_51.filler_116.display = function(value)
  return "Filler 116: "..value
end

-- Dissect: Filler 116
nse_nsefo_orderentry_nnf_v9_51.filler_116.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler_116.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler_116.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler_116.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_116, range, range:raw(), display)

  return offset + length, value
end

-- Filler 17
nse_nsefo_orderentry_nnf_v9_51.filler_17 = {}

-- Size: Filler 17
nse_nsefo_orderentry_nnf_v9_51.filler_17.size = 1

-- Parse: Filler 17
nse_nsefo_orderentry_nnf_v9_51.filler_17.parse = TvbRange.bytes

-- Display: Filler 17
nse_nsefo_orderentry_nnf_v9_51.filler_17.display = function(value)
  return "Filler 17: "..value
end

-- Dissect: Filler 17
nse_nsefo_orderentry_nnf_v9_51.filler_17.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler_17.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler_17.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler_17.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_17, range, range:raw(), display)

  return offset + length, value
end

-- Filler 18
nse_nsefo_orderentry_nnf_v9_51.filler_18 = {}

-- Size: Filler 18
nse_nsefo_orderentry_nnf_v9_51.filler_18.size = 1

-- Parse: Filler 18
nse_nsefo_orderentry_nnf_v9_51.filler_18.parse = TvbRange.bytes

-- Display: Filler 18
nse_nsefo_orderentry_nnf_v9_51.filler_18.display = function(value)
  return "Filler 18: "..value
end

-- Dissect: Filler 18
nse_nsefo_orderentry_nnf_v9_51.filler_18.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler_18.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler_18.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler_18.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_18, range, range:raw(), display)

  return offset + length, value
end

-- Filler 2
nse_nsefo_orderentry_nnf_v9_51.filler_2 = {}

-- Size: Filler 2
nse_nsefo_orderentry_nnf_v9_51.filler_2.size = 4

-- Parse: Filler 2
nse_nsefo_orderentry_nnf_v9_51.filler_2.parse = TvbRange.bytes

-- Display: Filler 2
nse_nsefo_orderentry_nnf_v9_51.filler_2.display = function(value)
  return "Filler 2: "..value
end

-- Dissect: Filler 2
nse_nsefo_orderentry_nnf_v9_51.filler_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler_2.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_2, range, range:raw(), display)

  return offset + length, value
end

-- Filler 3
nse_nsefo_orderentry_nnf_v9_51.filler_3 = {}

-- Size: Filler 3
nse_nsefo_orderentry_nnf_v9_51.filler_3.size = 4

-- Parse: Filler 3
nse_nsefo_orderentry_nnf_v9_51.filler_3.parse = TvbRange.bytes

-- Display: Filler 3
nse_nsefo_orderentry_nnf_v9_51.filler_3.display = function(value)
  return "Filler 3: "..value
end

-- Dissect: Filler 3
nse_nsefo_orderentry_nnf_v9_51.filler_3.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler_3.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler_3.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler_3.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_3, range, range:raw(), display)

  return offset + length, value
end

-- Filler 4
nse_nsefo_orderentry_nnf_v9_51.filler_4 = {}

-- Size: Filler 4
nse_nsefo_orderentry_nnf_v9_51.filler_4.size = 4

-- Parse: Filler 4
nse_nsefo_orderentry_nnf_v9_51.filler_4.parse = TvbRange.bytes

-- Display: Filler 4
nse_nsefo_orderentry_nnf_v9_51.filler_4.display = function(value)
  return "Filler 4: "..value
end

-- Dissect: Filler 4
nse_nsefo_orderentry_nnf_v9_51.filler_4.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler_4.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler_4.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler_4.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_4, range, range:raw(), display)

  return offset + length, value
end

-- Filler 9
nse_nsefo_orderentry_nnf_v9_51.filler_9 = {}

-- Size: Filler 9
nse_nsefo_orderentry_nnf_v9_51.filler_9.size = 1

-- Parse: Filler 9
nse_nsefo_orderentry_nnf_v9_51.filler_9.parse = TvbRange.bytes

-- Display: Filler 9
nse_nsefo_orderentry_nnf_v9_51.filler_9.display = function(value)
  return "Filler 9: "..value
end

-- Dissect: Filler 9
nse_nsefo_orderentry_nnf_v9_51.filler_9.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler_9.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler_9.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler_9.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_9, range, range:raw(), display)

  return offset + length, value
end

-- Filler Options 1
nse_nsefo_orderentry_nnf_v9_51.filler_options_1 = {}

-- Size: Filler Options 1
nse_nsefo_orderentry_nnf_v9_51.filler_options_1.size = 3

-- Parse: Filler Options 1
nse_nsefo_orderentry_nnf_v9_51.filler_options_1.parse = TvbRange.bytes

-- Display: Filler Options 1
nse_nsefo_orderentry_nnf_v9_51.filler_options_1.display = function(value)
  return "Filler Options 1: "..value
end

-- Dissect: Filler Options 1
nse_nsefo_orderentry_nnf_v9_51.filler_options_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler_options_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler_options_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler_options_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_options_1, range, range:raw(), display)

  return offset + length, value
end

-- Filler Y
nse_nsefo_orderentry_nnf_v9_51.filler_y = {}

-- Size: Filler Y
nse_nsefo_orderentry_nnf_v9_51.filler_y.size = 1

-- Parse: Filler Y
nse_nsefo_orderentry_nnf_v9_51.filler_y.parse = TvbRange.bytes

-- Display: Filler Y
nse_nsefo_orderentry_nnf_v9_51.filler_y.display = function(value)
  return "Filler Y: "..value
end

-- Dissect: Filler Y
nse_nsefo_orderentry_nnf_v9_51.filler_y.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.filler_y.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.filler_y.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.filler_y.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.filler_y, range, range:raw(), display)

  return offset + length, value
end

-- Fillerx 1
nse_nsefo_orderentry_nnf_v9_51.fillerx_1 = {}

-- Size: Fillerx 1
nse_nsefo_orderentry_nnf_v9_51.fillerx_1.size = 1

-- Parse: Fillerx 1
nse_nsefo_orderentry_nnf_v9_51.fillerx_1.parse = TvbRange.bytes

-- Display: Fillerx 1
nse_nsefo_orderentry_nnf_v9_51.fillerx_1.display = function(value)
  return "Fillerx 1: "..value
end

-- Dissect: Fillerx 1
nse_nsefo_orderentry_nnf_v9_51.fillerx_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.fillerx_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.fillerx_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.fillerx_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.fillerx_1, range, range:raw(), display)

  return offset + length, value
end

-- Fillerx 2
nse_nsefo_orderentry_nnf_v9_51.fillerx_2 = {}

-- Size: Fillerx 2
nse_nsefo_orderentry_nnf_v9_51.fillerx_2.size = 1

-- Parse: Fillerx 2
nse_nsefo_orderentry_nnf_v9_51.fillerx_2.parse = TvbRange.bytes

-- Display: Fillerx 2
nse_nsefo_orderentry_nnf_v9_51.fillerx_2.display = function(value)
  return "Fillerx 2: "..value
end

-- Dissect: Fillerx 2
nse_nsefo_orderentry_nnf_v9_51.fillerx_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.fillerx_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.fillerx_2.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.fillerx_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.fillerx_2, range, range:raw(), display)

  return offset + length, value
end

-- Fillery 1
nse_nsefo_orderentry_nnf_v9_51.fillery_1 = {}

-- Size: Fillery 1
nse_nsefo_orderentry_nnf_v9_51.fillery_1.size = 1

-- Parse: Fillery 1
nse_nsefo_orderentry_nnf_v9_51.fillery_1.parse = TvbRange.bytes

-- Display: Fillery 1
nse_nsefo_orderentry_nnf_v9_51.fillery_1.display = function(value)
  return "Fillery 1: "..value
end

-- Dissect: Fillery 1
nse_nsefo_orderentry_nnf_v9_51.fillery_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.fillery_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.fillery_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.fillery_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.fillery_1, range, range:raw(), display)

  return offset + length, value
end

-- Firm Name
nse_nsefo_orderentry_nnf_v9_51.firm_name = {}

-- Size: Firm Name
nse_nsefo_orderentry_nnf_v9_51.firm_name.size = 25

-- Display: Firm Name
nse_nsefo_orderentry_nnf_v9_51.firm_name.display = function(value)
  return "Firm Name: "..value
end

-- Dissect: Firm Name
nse_nsefo_orderentry_nnf_v9_51.firm_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.firm_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.firm_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.firm_name, range, value, display)

  return offset + length, value
end

-- Fourth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1 = {}

-- Size: Fourth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.size = 1

-- Parse: Fourth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.parse = TvbRange.bytes

-- Display: Fourth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.display = function(value)
  return "Fourth Reserved 1: "..value
end

-- Dissect: Fourth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.fourth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- Freeze Quantity
nse_nsefo_orderentry_nnf_v9_51.freeze_quantity = {}

-- Size: Freeze Quantity
nse_nsefo_orderentry_nnf_v9_51.freeze_quantity.size = 4

-- Parse: Freeze Quantity
nse_nsefo_orderentry_nnf_v9_51.freeze_quantity.parse = TvbRange.int

-- Display: Freeze Quantity
nse_nsefo_orderentry_nnf_v9_51.freeze_quantity.display = function(value)
  return "Freeze Quantity: "..value
end

-- Dissect: Freeze Quantity
nse_nsefo_orderentry_nnf_v9_51.freeze_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.freeze_quantity.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.freeze_quantity.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.freeze_quantity.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.freeze_quantity, range, value, display)

  return offset + length, value
end

-- Giveup Flag
nse_nsefo_orderentry_nnf_v9_51.giveup_flag = {}

-- Size: Giveup Flag
nse_nsefo_orderentry_nnf_v9_51.giveup_flag.size = 1

-- Parse: Giveup Flag
nse_nsefo_orderentry_nnf_v9_51.giveup_flag.parse = TvbRange.string

-- Display: Giveup Flag
nse_nsefo_orderentry_nnf_v9_51.giveup_flag.display = function(value)
  return "Giveup Flag: "..value
end

-- Dissect: Giveup Flag
nse_nsefo_orderentry_nnf_v9_51.giveup_flag.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.giveup_flag.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.giveup_flag.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.giveup_flag.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.giveup_flag, range, value, display)

  return offset + length, value
end

-- Good Till Date
nse_nsefo_orderentry_nnf_v9_51.good_till_date = {}

-- Size: Good Till Date
nse_nsefo_orderentry_nnf_v9_51.good_till_date.size = 4

-- Parse: Good Till Date
nse_nsefo_orderentry_nnf_v9_51.good_till_date.parse = TvbRange.int

-- Display: Good Till Date
nse_nsefo_orderentry_nnf_v9_51.good_till_date.display = function(value)
  return "Good Till Date: "..value
end

-- Dissect: Good Till Date
nse_nsefo_orderentry_nnf_v9_51.good_till_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.good_till_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.good_till_date.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.good_till_date.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.good_till_date, range, value, display)

  return offset + length, value
end

-- Good Till Date 1
nse_nsefo_orderentry_nnf_v9_51.good_till_date_1 = {}

-- Size: Good Till Date 1
nse_nsefo_orderentry_nnf_v9_51.good_till_date_1.size = 4

-- Parse: Good Till Date 1
nse_nsefo_orderentry_nnf_v9_51.good_till_date_1.parse = TvbRange.int

-- Display: Good Till Date 1
nse_nsefo_orderentry_nnf_v9_51.good_till_date_1.display = function(value)
  return "Good Till Date 1: "..value
end

-- Dissect: Good Till Date 1
nse_nsefo_orderentry_nnf_v9_51.good_till_date_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.good_till_date_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.good_till_date_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.good_till_date_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.good_till_date_1, range, value, display)

  return offset + length, value
end

-- Header Timestamp
nse_nsefo_orderentry_nnf_v9_51.header_timestamp = {}

-- Size: Header Timestamp
nse_nsefo_orderentry_nnf_v9_51.header_timestamp.size = 8

-- Parse: Header Timestamp
nse_nsefo_orderentry_nnf_v9_51.header_timestamp.parse = TvbRange.int64

-- Display: Header Timestamp
nse_nsefo_orderentry_nnf_v9_51.header_timestamp.display = function(value)
  return "Header Timestamp: "..value
end

-- Dissect: Header Timestamp
nse_nsefo_orderentry_nnf_v9_51.header_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.header_timestamp.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.header_timestamp.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.header_timestamp.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.header_timestamp, range, value, display)

  return offset + length, value
end

-- High
nse_nsefo_orderentry_nnf_v9_51.high = {}

-- Size: High
nse_nsefo_orderentry_nnf_v9_51.high.size = 4

-- Parse: High
nse_nsefo_orderentry_nnf_v9_51.high.parse = TvbRange.int

-- Display: High
nse_nsefo_orderentry_nnf_v9_51.high.display = function(value)
  return "High: "..value
end

-- Dissect: High
nse_nsefo_orderentry_nnf_v9_51.high.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.high.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.high.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.high.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.high, range, value, display)

  return offset + length, value
end

-- High Price
nse_nsefo_orderentry_nnf_v9_51.high_price = {}

-- Size: High Price
nse_nsefo_orderentry_nnf_v9_51.high_price.size = 4

-- Parse: High Price
nse_nsefo_orderentry_nnf_v9_51.high_price.parse = TvbRange.int

-- Display: High Price
nse_nsefo_orderentry_nnf_v9_51.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
nse_nsefo_orderentry_nnf_v9_51.high_price.translate = function(raw)
  return raw/100
end

-- Dissect: High Price
nse_nsefo_orderentry_nnf_v9_51.high_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.high_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.high_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.high_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.high_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.high_price, range, value, display)

  return offset + length, value
end

-- High Price Range
nse_nsefo_orderentry_nnf_v9_51.high_price_range = {}

-- Size: High Price Range
nse_nsefo_orderentry_nnf_v9_51.high_price_range.size = 4

-- Parse: High Price Range
nse_nsefo_orderentry_nnf_v9_51.high_price_range.parse = TvbRange.int

-- Display: High Price Range
nse_nsefo_orderentry_nnf_v9_51.high_price_range.display = function(value)
  return "High Price Range: "..value
end

-- Translate: High Price Range
nse_nsefo_orderentry_nnf_v9_51.high_price_range.translate = function(raw)
  return raw/100
end

-- Dissect: High Price Range
nse_nsefo_orderentry_nnf_v9_51.high_price_range.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.high_price_range.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.high_price_range.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.high_price_range.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.high_price_range.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.high_price_range, range, value, display)

  return offset + length, value
end

-- Hipd
nse_nsefo_orderentry_nnf_v9_51.hipd = {}

-- Size: Hipd
nse_nsefo_orderentry_nnf_v9_51.hipd.size = 4

-- Parse: Hipd
nse_nsefo_orderentry_nnf_v9_51.hipd.parse = TvbRange.int

-- Display: Hipd
nse_nsefo_orderentry_nnf_v9_51.hipd.display = function(value)
  return "Hipd: "..value
end

-- Translate: Hipd
nse_nsefo_orderentry_nnf_v9_51.hipd.translate = function(raw)
  return raw/100
end

-- Dissect: Hipd
nse_nsefo_orderentry_nnf_v9_51.hipd.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.hipd.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.hipd.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.hipd.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.hipd.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.hipd, range, value, display)

  return offset + length, value
end

-- Host Switch Context
nse_nsefo_orderentry_nnf_v9_51.host_switch_context = {}

-- Size: Host Switch Context
nse_nsefo_orderentry_nnf_v9_51.host_switch_context.size = 1

-- Display: Host Switch Context
nse_nsefo_orderentry_nnf_v9_51.host_switch_context.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Host Switch Context: No Value"
  end

  return "Host Switch Context: "..value
end

-- Dissect: Host Switch Context
nse_nsefo_orderentry_nnf_v9_51.host_switch_context.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.host_switch_context.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nse_nsefo_orderentry_nnf_v9_51.host_switch_context.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Host Switch Context: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.host_switch_context, range, value, display)

  return offset + length, value
end

-- Index Name
nse_nsefo_orderentry_nnf_v9_51.index_name = {}

-- Size: Index Name
nse_nsefo_orderentry_nnf_v9_51.index_name.size = 15

-- Display: Index Name
nse_nsefo_orderentry_nnf_v9_51.index_name.display = function(value)
  return "Index Name: "..value
end

-- Dissect: Index Name
nse_nsefo_orderentry_nnf_v9_51.index_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.index_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.index_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.index_name, range, value, display)

  return offset + length, value
end

-- Index Value
nse_nsefo_orderentry_nnf_v9_51.index_value = {}

-- Size: Index Value
nse_nsefo_orderentry_nnf_v9_51.index_value.size = 4

-- Parse: Index Value
nse_nsefo_orderentry_nnf_v9_51.index_value.parse = TvbRange.int

-- Display: Index Value
nse_nsefo_orderentry_nnf_v9_51.index_value.display = function(value)
  return "Index Value: "..value
end

-- Dissect: Index Value
nse_nsefo_orderentry_nnf_v9_51.index_value.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.index_value.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.index_value.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.index_value.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.index_value, range, value, display)

  return offset + length, value
end

-- Indicator
nse_nsefo_orderentry_nnf_v9_51.indicator = {}

-- Size: Indicator
nse_nsefo_orderentry_nnf_v9_51.indicator.size = 4

-- Display: Indicator
nse_nsefo_orderentry_nnf_v9_51.indicator.display = function(value)
  return "Indicator: "..value
end

-- Dissect: Indicator
nse_nsefo_orderentry_nnf_v9_51.indicator.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.indicator.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.indicator.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.indicator, range, value, display)

  return offset + length, value
end

-- Industry Name
nse_nsefo_orderentry_nnf_v9_51.industry_name = {}

-- Size: Industry Name
nse_nsefo_orderentry_nnf_v9_51.industry_name.size = 15

-- Display: Industry Name
nse_nsefo_orderentry_nnf_v9_51.industry_name.display = function(value)
  return "Industry Name: "..value
end

-- Dissect: Industry Name
nse_nsefo_orderentry_nnf_v9_51.industry_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.industry_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.industry_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.industry_name, range, value, display)

  return offset + length, value
end

-- Initiated By Control
nse_nsefo_orderentry_nnf_v9_51.initiated_by_control = {}

-- Size: Initiated By Control
nse_nsefo_orderentry_nnf_v9_51.initiated_by_control.size = 1

-- Parse: Initiated By Control
nse_nsefo_orderentry_nnf_v9_51.initiated_by_control.parse = TvbRange.string

-- Display: Initiated By Control
nse_nsefo_orderentry_nnf_v9_51.initiated_by_control.display = function(value)
  return "Initiated By Control: "..value
end

-- Dissect: Initiated By Control
nse_nsefo_orderentry_nnf_v9_51.initiated_by_control.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.initiated_by_control.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.initiated_by_control.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.initiated_by_control.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.initiated_by_control, range, value, display)

  return offset + length, value
end

-- Inner Alpha Char
nse_nsefo_orderentry_nnf_v9_51.inner_alpha_char = {}

-- Size: Inner Alpha Char
nse_nsefo_orderentry_nnf_v9_51.inner_alpha_char.size = 2

-- Display: Inner Alpha Char
nse_nsefo_orderentry_nnf_v9_51.inner_alpha_char.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Inner Alpha Char: No Value"
  end

  return "Inner Alpha Char: "..value
end

-- Dissect: Inner Alpha Char
nse_nsefo_orderentry_nnf_v9_51.inner_alpha_char.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.inner_alpha_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.inner_alpha_char.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_alpha_char, range, value, display)

  return offset + length, value
end

-- Inner Error Code
nse_nsefo_orderentry_nnf_v9_51.inner_error_code = {}

-- Size: Inner Error Code
nse_nsefo_orderentry_nnf_v9_51.inner_error_code.size = 2

-- Parse: Inner Error Code
nse_nsefo_orderentry_nnf_v9_51.inner_error_code.parse = TvbRange.int

-- Display: Inner Error Code
nse_nsefo_orderentry_nnf_v9_51.inner_error_code.display = function(value)
  return "Inner Error Code: "..value
end

-- Dissect: Inner Error Code
nse_nsefo_orderentry_nnf_v9_51.inner_error_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.inner_error_code.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.inner_error_code.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.inner_error_code.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_error_code, range, value, display)

  return offset + length, value
end

-- Inner Log Time
nse_nsefo_orderentry_nnf_v9_51.inner_log_time = {}

-- Size: Inner Log Time
nse_nsefo_orderentry_nnf_v9_51.inner_log_time.size = 4

-- Parse: Inner Log Time
nse_nsefo_orderentry_nnf_v9_51.inner_log_time.parse = TvbRange.int

-- Dissect: Inner Log Time
nse_nsefo_orderentry_nnf_v9_51.inner_log_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.inner_log_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.inner_log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_log_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_log_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Inner Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Inner Message Length
nse_nsefo_orderentry_nnf_v9_51.inner_message_length = {}

-- Size: Inner Message Length
nse_nsefo_orderentry_nnf_v9_51.inner_message_length.size = 2

-- Parse: Inner Message Length
nse_nsefo_orderentry_nnf_v9_51.inner_message_length.parse = TvbRange.int

-- Display: Inner Message Length
nse_nsefo_orderentry_nnf_v9_51.inner_message_length.display = function(value)
  return "Inner Message Length: "..value
end

-- Dissect: Inner Message Length
nse_nsefo_orderentry_nnf_v9_51.inner_message_length.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.inner_message_length.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.inner_message_length.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.inner_message_length.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_message_length, range, value, display)

  return offset + length, value
end

-- Inner Time Stamp 1
nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_1 = {}

-- Size: Inner Time Stamp 1
nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_1.size = 8

-- Parse: Inner Time Stamp 1
nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_1.parse = TvbRange.uint64

-- Dissect: Inner Time Stamp 1
nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_time_stamp_1
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_time_stamp_1_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = parent:add(field, range, NSTime.new(0, 0))
    item:set_text("Inner Time Stamp 1: No Value")
    return offset + length, value
  end

  if value == UInt64(0x30303030, 0x30303030) then
    -- Null: keeps the field's type, reads as its name
    local item = parent:add(field, range, NSTime.new(0, 0))
    item:set_text("Inner Time Stamp 1: Zero Digits")
    return offset + length, value
  end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one;
  -- a jiffy is a 65536th of a second, its remainder scaled to nanoseconds
  local seconds = (value / 65536):tonumber() + 315532800
  local nanos = math.floor((value % 65536):tonumber() * 1000000000 / 65536)

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, nanos))
    item:set_text("Inner Time Stamp 1: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, nanos))

  return offset + length, value
end

-- Inner Time Stamp 2
nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2 = {}

-- Size: Inner Time Stamp 2
nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.size = 8

-- Parse: Inner Time Stamp 2
nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.parse = TvbRange.uint64

-- Display: Inner Time Stamp 2
nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.display = function(value)
  -- Check if field has value
  if value == UInt64(0x00000000, 0x00000000) then
    return "Inner Time Stamp 2: No Value"
  end
  if value == UInt64(0x30303030, 0x30303030) then
    return "Inner Time Stamp 2: Zero Digits"
  end

  return "Inner Time Stamp 2: "..value
end

-- Dissect: Inner Time Stamp 2
nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_time_stamp_2, range, value, display)

  return offset + length, value
end

-- Inner Timestamp
nse_nsefo_orderentry_nnf_v9_51.inner_timestamp = {}

-- Size: Inner Timestamp
nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.size = 8

-- Parse: Inner Timestamp
nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.parse = TvbRange.int64

-- Display: Inner Timestamp
nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.display = function(value)
  return "Inner Timestamp: "..value
end

-- Dissect: Inner Timestamp
nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_timestamp, range, value, display)

  return offset + length, value
end

-- Inner Trader Id
nse_nsefo_orderentry_nnf_v9_51.inner_trader_id = {}

-- Size: Inner Trader Id
nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.size = 4

-- Parse: Inner Trader Id
nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.parse = TvbRange.le_int

-- Display: Inner Trader Id
nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.display = function(value)
  return "Inner Trader Id: "..value
end

-- Dissect: Inner Trader Id
nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_trader_id, range, value, display)

  return offset + length, value
end

-- Inner Transaction Code
nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code = {}

-- Size: Inner Transaction Code
nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.size = 2

-- Parse: Inner Transaction Code
nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.parse = TvbRange.int

-- Display: Inner Transaction Code
nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.display = function(value)
  return "Inner Transaction Code: "..value
end

-- Dissect: Inner Transaction Code
nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_transaction_code, range, value, display)

  return offset + length, value
end

-- Instrument Description
nse_nsefo_orderentry_nnf_v9_51.instrument_description = {}

-- Size: Instrument Description
nse_nsefo_orderentry_nnf_v9_51.instrument_description.size = 25

-- Display: Instrument Description
nse_nsefo_orderentry_nnf_v9_51.instrument_description.display = function(value)
  return "Instrument Description: "..value
end

-- Dissect: Instrument Description
nse_nsefo_orderentry_nnf_v9_51.instrument_description.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.instrument_description.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.instrument_description.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_description, range, value, display)

  return offset + length, value
end

-- Instrument Id
nse_nsefo_orderentry_nnf_v9_51.instrument_id = {}

-- Size: Instrument Id
nse_nsefo_orderentry_nnf_v9_51.instrument_id.size = 2

-- Parse: Instrument Id
nse_nsefo_orderentry_nnf_v9_51.instrument_id.parse = TvbRange.int

-- Display: Instrument Id
nse_nsefo_orderentry_nnf_v9_51.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
nse_nsefo_orderentry_nnf_v9_51.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.instrument_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.instrument_id.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.instrument_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- Instrument Name
nse_nsefo_orderentry_nnf_v9_51.instrument_name = {}

-- Size: Instrument Name
nse_nsefo_orderentry_nnf_v9_51.instrument_name.size = 6

-- Display: Instrument Name
nse_nsefo_orderentry_nnf_v9_51.instrument_name.display = function(value)
  return "Instrument Name: "..value
end

-- Dissect: Instrument Name
nse_nsefo_orderentry_nnf_v9_51.instrument_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.instrument_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.instrument_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_name, range, value, display)

  return offset + length, value
end

-- Instrument Update Time
nse_nsefo_orderentry_nnf_v9_51.instrument_update_time = {}

-- Size: Instrument Update Time
nse_nsefo_orderentry_nnf_v9_51.instrument_update_time.size = 4

-- Parse: Instrument Update Time
nse_nsefo_orderentry_nnf_v9_51.instrument_update_time.parse = TvbRange.int

-- Dissect: Instrument Update Time
nse_nsefo_orderentry_nnf_v9_51.instrument_update_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.instrument_update_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.instrument_update_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_update_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_update_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Instrument Update Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Instrumentname 1
nse_nsefo_orderentry_nnf_v9_51.instrumentname_1 = {}

-- Size: Instrumentname 1
nse_nsefo_orderentry_nnf_v9_51.instrumentname_1.size = 6

-- Display: Instrumentname 1
nse_nsefo_orderentry_nnf_v9_51.instrumentname_1.display = function(value)
  return "Instrumentname 1: "..value
end

-- Dissect: Instrumentname 1
nse_nsefo_orderentry_nnf_v9_51.instrumentname_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.instrumentname_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.instrumentname_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrumentname_1, range, value, display)

  return offset + length, value
end

-- Instrumentname 2
nse_nsefo_orderentry_nnf_v9_51.instrumentname_2 = {}

-- Size: Instrumentname 2
nse_nsefo_orderentry_nnf_v9_51.instrumentname_2.size = 6

-- Display: Instrumentname 2
nse_nsefo_orderentry_nnf_v9_51.instrumentname_2.display = function(value)
  return "Instrumentname 2: "..value
end

-- Dissect: Instrumentname 2
nse_nsefo_orderentry_nnf_v9_51.instrumentname_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.instrumentname_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.instrumentname_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrumentname_2, range, value, display)

  return offset + length, value
end

-- Interest Payment Date
nse_nsefo_orderentry_nnf_v9_51.interest_payment_date = {}

-- Size: Interest Payment Date
nse_nsefo_orderentry_nnf_v9_51.interest_payment_date.size = 4

-- Parse: Interest Payment Date
nse_nsefo_orderentry_nnf_v9_51.interest_payment_date.parse = TvbRange.int

-- Dissect: Interest Payment Date
nse_nsefo_orderentry_nnf_v9_51.interest_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.interest_payment_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.interest_payment_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.interest_payment_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.interest_payment_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Interest Payment Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Intrinsic Value
nse_nsefo_orderentry_nnf_v9_51.intrinsic_value = {}

-- Size: Intrinsic Value
nse_nsefo_orderentry_nnf_v9_51.intrinsic_value.size = 4

-- Parse: Intrinsic Value
nse_nsefo_orderentry_nnf_v9_51.intrinsic_value.parse = TvbRange.int

-- Display: Intrinsic Value
nse_nsefo_orderentry_nnf_v9_51.intrinsic_value.display = function(value)
  return "Intrinsic Value: "..value
end

-- Dissect: Intrinsic Value
nse_nsefo_orderentry_nnf_v9_51.intrinsic_value.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.intrinsic_value.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.intrinsic_value.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.intrinsic_value.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.intrinsic_value, range, value, display)

  return offset + length, value
end

-- Ip Address
nse_nsefo_orderentry_nnf_v9_51.ip_address = {}

-- Size: Ip Address
nse_nsefo_orderentry_nnf_v9_51.ip_address.size = 16

-- Display: Ip Address
nse_nsefo_orderentry_nnf_v9_51.ip_address.display = function(value)
  return "Ip Address: "..value
end

-- Dissect: Ip Address
nse_nsefo_orderentry_nnf_v9_51.ip_address.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ip_address.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.ip_address.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ip_address, range, value, display)

  return offset + length, value
end

-- Issue Maturity Date
nse_nsefo_orderentry_nnf_v9_51.issue_maturity_date = {}

-- Size: Issue Maturity Date
nse_nsefo_orderentry_nnf_v9_51.issue_maturity_date.size = 4

-- Parse: Issue Maturity Date
nse_nsefo_orderentry_nnf_v9_51.issue_maturity_date.parse = TvbRange.int

-- Dissect: Issue Maturity Date
nse_nsefo_orderentry_nnf_v9_51.issue_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.issue_maturity_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.issue_maturity_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.issue_maturity_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.issue_maturity_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Maturity Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Issue Rate
nse_nsefo_orderentry_nnf_v9_51.issue_rate = {}

-- Size: Issue Rate
nse_nsefo_orderentry_nnf_v9_51.issue_rate.size = 2

-- Parse: Issue Rate
nse_nsefo_orderentry_nnf_v9_51.issue_rate.parse = TvbRange.int

-- Display: Issue Rate
nse_nsefo_orderentry_nnf_v9_51.issue_rate.display = function(value)
  return "Issue Rate: "..value
end

-- Dissect: Issue Rate
nse_nsefo_orderentry_nnf_v9_51.issue_rate.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.issue_rate.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.issue_rate.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.issue_rate.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.issue_rate, range, value, display)

  return offset + length, value
end

-- Issue Start Date
nse_nsefo_orderentry_nnf_v9_51.issue_start_date = {}

-- Size: Issue Start Date
nse_nsefo_orderentry_nnf_v9_51.issue_start_date.size = 4

-- Parse: Issue Start Date
nse_nsefo_orderentry_nnf_v9_51.issue_start_date.parse = TvbRange.int

-- Dissect: Issue Start Date
nse_nsefo_orderentry_nnf_v9_51.issue_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.issue_start_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.issue_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.issue_start_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.issue_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Issued Capital
nse_nsefo_orderentry_nnf_v9_51.issued_capital = {}

-- Size: Issued Capital
nse_nsefo_orderentry_nnf_v9_51.issued_capital.size = 8

-- Parse: Issued Capital
nse_nsefo_orderentry_nnf_v9_51.issued_capital.parse = TvbRange.float

-- Display: Issued Capital
nse_nsefo_orderentry_nnf_v9_51.issued_capital.display = function(value)
  return "Issued Capital: "..string.format("%.0f", value)
end

-- Dissect: Issued Capital
nse_nsefo_orderentry_nnf_v9_51.issued_capital.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.issued_capital.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.issued_capital.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.issued_capital.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.issued_capital, range, value, display)

  return offset + length, value
end

-- Key
nse_nsefo_orderentry_nnf_v9_51.key = {}

-- Size: Key
nse_nsefo_orderentry_nnf_v9_51.key.size = 14

-- Display: Key
nse_nsefo_orderentry_nnf_v9_51.key.display = function(value)
  return "Key: "..value
end

-- Dissect: Key
nse_nsefo_orderentry_nnf_v9_51.key.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.key.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.key.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.key, range, value, display)

  return offset + length, value
end

-- Last
nse_nsefo_orderentry_nnf_v9_51.last = {}

-- Size: Last
nse_nsefo_orderentry_nnf_v9_51.last.size = 4

-- Parse: Last
nse_nsefo_orderentry_nnf_v9_51.last.parse = TvbRange.int

-- Display: Last
nse_nsefo_orderentry_nnf_v9_51.last.display = function(value)
  return "Last: "..value
end

-- Dissect: Last
nse_nsefo_orderentry_nnf_v9_51.last.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.last.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.last, range, value, display)

  return offset + length, value
end

-- Last Activity Reference
nse_nsefo_orderentry_nnf_v9_51.last_activity_reference = {}

-- Size: Last Activity Reference
nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.size = 8

-- Parse: Last Activity Reference
nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.parse = TvbRange.int64

-- Display: Last Activity Reference
nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.display = function(value)
  return "Last Activity Reference: "..value
end

-- Dissect: Last Activity Reference
nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_activity_reference, range, value, display)

  return offset + length, value
end

-- Last Modified
nse_nsefo_orderentry_nnf_v9_51.last_modified = {}

-- Size: Last Modified
nse_nsefo_orderentry_nnf_v9_51.last_modified.size = 4

-- Parse: Last Modified
nse_nsefo_orderentry_nnf_v9_51.last_modified.parse = TvbRange.int

-- Dissect: Last Modified
nse_nsefo_orderentry_nnf_v9_51.last_modified.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_modified.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_modified.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Modified: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Last Modified 1
nse_nsefo_orderentry_nnf_v9_51.last_modified_1 = {}

-- Size: Last Modified 1
nse_nsefo_orderentry_nnf_v9_51.last_modified_1.size = 4

-- Parse: Last Modified 1
nse_nsefo_orderentry_nnf_v9_51.last_modified_1.parse = TvbRange.int

-- Dissect: Last Modified 1
nse_nsefo_orderentry_nnf_v9_51.last_modified_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_modified_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_modified_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified_1
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified_1_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Modified 1: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Last Modified Date Time
nse_nsefo_orderentry_nnf_v9_51.last_modified_date_time = {}

-- Size: Last Modified Date Time
nse_nsefo_orderentry_nnf_v9_51.last_modified_date_time.size = 4

-- Parse: Last Modified Date Time
nse_nsefo_orderentry_nnf_v9_51.last_modified_date_time.parse = TvbRange.int

-- Dissect: Last Modified Date Time
nse_nsefo_orderentry_nnf_v9_51.last_modified_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_modified_date_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_modified_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified_date_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_modified_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Modified Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Last Password Change Date
nse_nsefo_orderentry_nnf_v9_51.last_password_change_date = {}

-- Size: Last Password Change Date
nse_nsefo_orderentry_nnf_v9_51.last_password_change_date.size = 4

-- Parse: Last Password Change Date
nse_nsefo_orderentry_nnf_v9_51.last_password_change_date.parse = TvbRange.int

-- Dissect: Last Password Change Date
nse_nsefo_orderentry_nnf_v9_51.last_password_change_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_password_change_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_password_change_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_password_change_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_password_change_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Password Change Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Last Update Date Time
nse_nsefo_orderentry_nnf_v9_51.last_update_date_time = {}

-- Size: Last Update Date Time
nse_nsefo_orderentry_nnf_v9_51.last_update_date_time.size = 4

-- Parse: Last Update Date Time
nse_nsefo_orderentry_nnf_v9_51.last_update_date_time.parse = TvbRange.int

-- Dissect: Last Update Date Time
nse_nsefo_orderentry_nnf_v9_51.last_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_update_date_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_date_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Last Update Dt Time
nse_nsefo_orderentry_nnf_v9_51.last_update_dt_time = {}

-- Size: Last Update Dt Time
nse_nsefo_orderentry_nnf_v9_51.last_update_dt_time.size = 4

-- Parse: Last Update Dt Time
nse_nsefo_orderentry_nnf_v9_51.last_update_dt_time.parse = TvbRange.int

-- Dissect: Last Update Dt Time
nse_nsefo_orderentry_nnf_v9_51.last_update_dt_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_update_dt_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_update_dt_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_dt_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_dt_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Dt Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Last Update Index Time
nse_nsefo_orderentry_nnf_v9_51.last_update_index_time = {}

-- Size: Last Update Index Time
nse_nsefo_orderentry_nnf_v9_51.last_update_index_time.size = 4

-- Parse: Last Update Index Time
nse_nsefo_orderentry_nnf_v9_51.last_update_index_time.parse = TvbRange.int

-- Dissect: Last Update Index Time
nse_nsefo_orderentry_nnf_v9_51.last_update_index_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_update_index_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_update_index_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_index_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_index_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Index Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Last Update Instrument Time
nse_nsefo_orderentry_nnf_v9_51.last_update_instrument_time = {}

-- Size: Last Update Instrument Time
nse_nsefo_orderentry_nnf_v9_51.last_update_instrument_time.size = 4

-- Parse: Last Update Instrument Time
nse_nsefo_orderentry_nnf_v9_51.last_update_instrument_time.parse = TvbRange.int

-- Dissect: Last Update Instrument Time
nse_nsefo_orderentry_nnf_v9_51.last_update_instrument_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_update_instrument_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_update_instrument_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_instrument_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_instrument_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Instrument Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Last Update Participant Time
nse_nsefo_orderentry_nnf_v9_51.last_update_participant_time = {}

-- Size: Last Update Participant Time
nse_nsefo_orderentry_nnf_v9_51.last_update_participant_time.size = 4

-- Parse: Last Update Participant Time
nse_nsefo_orderentry_nnf_v9_51.last_update_participant_time.parse = TvbRange.int

-- Dissect: Last Update Participant Time
nse_nsefo_orderentry_nnf_v9_51.last_update_participant_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_update_participant_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_update_participant_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_participant_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_participant_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Participant Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Last Update Portfolio T Ime
nse_nsefo_orderentry_nnf_v9_51.last_update_portfolio_t_ime = {}

-- Size: Last Update Portfolio T Ime
nse_nsefo_orderentry_nnf_v9_51.last_update_portfolio_t_ime.size = 4

-- Parse: Last Update Portfolio T Ime
nse_nsefo_orderentry_nnf_v9_51.last_update_portfolio_t_ime.parse = TvbRange.int

-- Dissect: Last Update Portfolio T Ime
nse_nsefo_orderentry_nnf_v9_51.last_update_portfolio_t_ime.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_update_portfolio_t_ime.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_update_portfolio_t_ime.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_portfolio_t_ime
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_portfolio_t_ime_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Portfolio T Ime: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Last Update Security Time
nse_nsefo_orderentry_nnf_v9_51.last_update_security_time = {}

-- Size: Last Update Security Time
nse_nsefo_orderentry_nnf_v9_51.last_update_security_time.size = 4

-- Parse: Last Update Security Time
nse_nsefo_orderentry_nnf_v9_51.last_update_security_time.parse = TvbRange.int

-- Dissect: Last Update Security Time
nse_nsefo_orderentry_nnf_v9_51.last_update_security_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.last_update_security_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.last_update_security_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_security_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.last_update_security_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Security Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Lasttradedpd
nse_nsefo_orderentry_nnf_v9_51.lasttradedpd = {}

-- Size: Lasttradedpd
nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.size = 4

-- Parse: Lasttradedpd
nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.parse = TvbRange.int

-- Display: Lasttradedpd
nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.display = function(value)
  return "Lasttradedpd: "..value
end

-- Translate: Lasttradedpd
nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.translate = function(raw)
  return raw/100
end

-- Dissect: Lasttradedpd
nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.lasttradedpd, range, value, display)

  return offset + length, value
end

-- Life High
nse_nsefo_orderentry_nnf_v9_51.life_high = {}

-- Size: Life High
nse_nsefo_orderentry_nnf_v9_51.life_high.size = 4

-- Parse: Life High
nse_nsefo_orderentry_nnf_v9_51.life_high.parse = TvbRange.int

-- Display: Life High
nse_nsefo_orderentry_nnf_v9_51.life_high.display = function(value)
  return "Life High: "..value
end

-- Dissect: Life High
nse_nsefo_orderentry_nnf_v9_51.life_high.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.life_high.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.life_high.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.life_high.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.life_high, range, value, display)

  return offset + length, value
end

-- Life Low
nse_nsefo_orderentry_nnf_v9_51.life_low = {}

-- Size: Life Low
nse_nsefo_orderentry_nnf_v9_51.life_low.size = 4

-- Parse: Life Low
nse_nsefo_orderentry_nnf_v9_51.life_low.parse = TvbRange.int

-- Display: Life Low
nse_nsefo_orderentry_nnf_v9_51.life_low.display = function(value)
  return "Life Low: "..value
end

-- Dissect: Life Low
nse_nsefo_orderentry_nnf_v9_51.life_low.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.life_low.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.life_low.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.life_low.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.life_low, range, value, display)

  return offset + length, value
end

-- Limit High
nse_nsefo_orderentry_nnf_v9_51.limit_high = {}

-- Size: Limit High
nse_nsefo_orderentry_nnf_v9_51.limit_high.size = 4

-- Parse: Limit High
nse_nsefo_orderentry_nnf_v9_51.limit_high.parse = TvbRange.int

-- Display: Limit High
nse_nsefo_orderentry_nnf_v9_51.limit_high.display = function(value)
  return "Limit High: "..value
end

-- Translate: Limit High
nse_nsefo_orderentry_nnf_v9_51.limit_high.translate = function(raw)
  return raw/100
end

-- Dissect: Limit High
nse_nsefo_orderentry_nnf_v9_51.limit_high.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.limit_high.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.limit_high.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.limit_high.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.limit_high.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.limit_high, range, value, display)

  return offset + length, value
end

-- Limit Low
nse_nsefo_orderentry_nnf_v9_51.limit_low = {}

-- Size: Limit Low
nse_nsefo_orderentry_nnf_v9_51.limit_low.size = 4

-- Parse: Limit Low
nse_nsefo_orderentry_nnf_v9_51.limit_low.parse = TvbRange.int

-- Display: Limit Low
nse_nsefo_orderentry_nnf_v9_51.limit_low.display = function(value)
  return "Limit Low: "..value
end

-- Translate: Limit Low
nse_nsefo_orderentry_nnf_v9_51.limit_low.translate = function(raw)
  return raw/100
end

-- Dissect: Limit Low
nse_nsefo_orderentry_nnf_v9_51.limit_low.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.limit_low.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.limit_low.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.limit_low.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.limit_low.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.limit_low, range, value, display)

  return offset + length, value
end

-- Listing Date
nse_nsefo_orderentry_nnf_v9_51.listing_date = {}

-- Size: Listing Date
nse_nsefo_orderentry_nnf_v9_51.listing_date.size = 4

-- Parse: Listing Date
nse_nsefo_orderentry_nnf_v9_51.listing_date.parse = TvbRange.int

-- Dissect: Listing Date
nse_nsefo_orderentry_nnf_v9_51.listing_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.listing_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.listing_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.listing_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.listing_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Listing Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Local Update Date Time
nse_nsefo_orderentry_nnf_v9_51.local_update_date_time = {}

-- Size: Local Update Date Time
nse_nsefo_orderentry_nnf_v9_51.local_update_date_time.size = 4

-- Parse: Local Update Date Time
nse_nsefo_orderentry_nnf_v9_51.local_update_date_time.parse = TvbRange.int

-- Dissect: Local Update Date Time
nse_nsefo_orderentry_nnf_v9_51.local_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.local_update_date_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.local_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.local_update_date_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.local_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Local Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Log Time
nse_nsefo_orderentry_nnf_v9_51.log_time = {}

-- Size: Log Time
nse_nsefo_orderentry_nnf_v9_51.log_time.size = 4

-- Parse: Log Time
nse_nsefo_orderentry_nnf_v9_51.log_time.parse = TvbRange.int

-- Dissect: Log Time
nse_nsefo_orderentry_nnf_v9_51.log_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.log_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.log_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.log_time_utc end

  if value == 0 then
    -- Null: keeps the field's type, reads as its name
    local item = parent:add(field, range, NSTime.new(0, 0))
    item:set_text("Log Time: No Value")
    return offset + length, value
  end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Low
nse_nsefo_orderentry_nnf_v9_51.low = {}

-- Size: Low
nse_nsefo_orderentry_nnf_v9_51.low.size = 4

-- Parse: Low
nse_nsefo_orderentry_nnf_v9_51.low.parse = TvbRange.int

-- Display: Low
nse_nsefo_orderentry_nnf_v9_51.low.display = function(value)
  return "Low: "..value
end

-- Dissect: Low
nse_nsefo_orderentry_nnf_v9_51.low.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.low.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.low.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.low.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.low, range, value, display)

  return offset + length, value
end

-- Low Price
nse_nsefo_orderentry_nnf_v9_51.low_price = {}

-- Size: Low Price
nse_nsefo_orderentry_nnf_v9_51.low_price.size = 4

-- Parse: Low Price
nse_nsefo_orderentry_nnf_v9_51.low_price.parse = TvbRange.int

-- Display: Low Price
nse_nsefo_orderentry_nnf_v9_51.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
nse_nsefo_orderentry_nnf_v9_51.low_price.translate = function(raw)
  return raw/100
end

-- Dissect: Low Price
nse_nsefo_orderentry_nnf_v9_51.low_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.low_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.low_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.low_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.low_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.low_price, range, value, display)

  return offset + length, value
end

-- Low Price Range
nse_nsefo_orderentry_nnf_v9_51.low_price_range = {}

-- Size: Low Price Range
nse_nsefo_orderentry_nnf_v9_51.low_price_range.size = 4

-- Parse: Low Price Range
nse_nsefo_orderentry_nnf_v9_51.low_price_range.parse = TvbRange.int

-- Display: Low Price Range
nse_nsefo_orderentry_nnf_v9_51.low_price_range.display = function(value)
  return "Low Price Range: "..value
end

-- Translate: Low Price Range
nse_nsefo_orderentry_nnf_v9_51.low_price_range.translate = function(raw)
  return raw/100
end

-- Dissect: Low Price Range
nse_nsefo_orderentry_nnf_v9_51.low_price_range.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.low_price_range.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.low_price_range.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.low_price_range.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.low_price_range.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.low_price_range, range, value, display)

  return offset + length, value
end

-- Lowpd
nse_nsefo_orderentry_nnf_v9_51.lowpd = {}

-- Size: Lowpd
nse_nsefo_orderentry_nnf_v9_51.lowpd.size = 4

-- Parse: Lowpd
nse_nsefo_orderentry_nnf_v9_51.lowpd.parse = TvbRange.int

-- Display: Lowpd
nse_nsefo_orderentry_nnf_v9_51.lowpd.display = function(value)
  return "Lowpd: "..value
end

-- Translate: Lowpd
nse_nsefo_orderentry_nnf_v9_51.lowpd.translate = function(raw)
  return raw/100
end

-- Dissect: Lowpd
nse_nsefo_orderentry_nnf_v9_51.lowpd.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.lowpd.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.lowpd.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.lowpd.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.lowpd.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.lowpd, range, value, display)

  return offset + length, value
end

-- Margin Percentage
nse_nsefo_orderentry_nnf_v9_51.margin_percentage = {}

-- Size: Margin Percentage
nse_nsefo_orderentry_nnf_v9_51.margin_percentage.size = 4

-- Parse: Margin Percentage
nse_nsefo_orderentry_nnf_v9_51.margin_percentage.parse = TvbRange.int

-- Display: Margin Percentage
nse_nsefo_orderentry_nnf_v9_51.margin_percentage.display = function(value)
  return "Margin Percentage: "..value
end

-- Dissect: Margin Percentage
nse_nsefo_orderentry_nnf_v9_51.margin_percentage.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.margin_percentage.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.margin_percentage.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.margin_percentage.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.margin_percentage, range, value, display)

  return offset + length, value
end

-- Market Closing Index
nse_nsefo_orderentry_nnf_v9_51.market_closing_index = {}

-- Size: Market Closing Index
nse_nsefo_orderentry_nnf_v9_51.market_closing_index.size = 2

-- Parse: Market Closing Index
nse_nsefo_orderentry_nnf_v9_51.market_closing_index.parse = TvbRange.int

-- Display: Market Closing Index
nse_nsefo_orderentry_nnf_v9_51.market_closing_index.display = function(value)
  return "Market Closing Index: "..value
end

-- Dissect: Market Closing Index
nse_nsefo_orderentry_nnf_v9_51.market_closing_index.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_closing_index.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_closing_index.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_closing_index.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_closing_index, range, value, display)

  return offset + length, value
end

-- Market High Index
nse_nsefo_orderentry_nnf_v9_51.market_high_index = {}

-- Size: Market High Index
nse_nsefo_orderentry_nnf_v9_51.market_high_index.size = 2

-- Parse: Market High Index
nse_nsefo_orderentry_nnf_v9_51.market_high_index.parse = TvbRange.int

-- Display: Market High Index
nse_nsefo_orderentry_nnf_v9_51.market_high_index.display = function(value)
  return "Market High Index: "..value
end

-- Dissect: Market High Index
nse_nsefo_orderentry_nnf_v9_51.market_high_index.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_high_index.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_high_index.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_high_index.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_high_index, range, value, display)

  return offset + length, value
end

-- Market Index
nse_nsefo_orderentry_nnf_v9_51.market_index = {}

-- Size: Market Index
nse_nsefo_orderentry_nnf_v9_51.market_index.size = 4

-- Parse: Market Index
nse_nsefo_orderentry_nnf_v9_51.market_index.parse = TvbRange.int

-- Display: Market Index
nse_nsefo_orderentry_nnf_v9_51.market_index.display = function(value)
  return "Market Index: "..value
end

-- Dissect: Market Index
nse_nsefo_orderentry_nnf_v9_51.market_index.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_index.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_index.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_index.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_index, range, value, display)

  return offset + length, value
end

-- Market Low Index
nse_nsefo_orderentry_nnf_v9_51.market_low_index = {}

-- Size: Market Low Index
nse_nsefo_orderentry_nnf_v9_51.market_low_index.size = 2

-- Parse: Market Low Index
nse_nsefo_orderentry_nnf_v9_51.market_low_index.parse = TvbRange.int

-- Display: Market Low Index
nse_nsefo_orderentry_nnf_v9_51.market_low_index.display = function(value)
  return "Market Low Index: "..value
end

-- Dissect: Market Low Index
nse_nsefo_orderentry_nnf_v9_51.market_low_index.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_low_index.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_low_index.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_low_index.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_low_index, range, value, display)

  return offset + length, value
end

-- Market Opening Index
nse_nsefo_orderentry_nnf_v9_51.market_opening_index = {}

-- Size: Market Opening Index
nse_nsefo_orderentry_nnf_v9_51.market_opening_index.size = 2

-- Parse: Market Opening Index
nse_nsefo_orderentry_nnf_v9_51.market_opening_index.parse = TvbRange.int

-- Display: Market Opening Index
nse_nsefo_orderentry_nnf_v9_51.market_opening_index.display = function(value)
  return "Market Opening Index: "..value
end

-- Dissect: Market Opening Index
nse_nsefo_orderentry_nnf_v9_51.market_opening_index.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_opening_index.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_opening_index.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_opening_index.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_opening_index, range, value, display)

  return offset + length, value
end

-- Market Start Index
nse_nsefo_orderentry_nnf_v9_51.market_start_index = {}

-- Size: Market Start Index
nse_nsefo_orderentry_nnf_v9_51.market_start_index.size = 2

-- Parse: Market Start Index
nse_nsefo_orderentry_nnf_v9_51.market_start_index.parse = TvbRange.int

-- Display: Market Start Index
nse_nsefo_orderentry_nnf_v9_51.market_start_index.display = function(value)
  return "Market Start Index: "..value
end

-- Dissect: Market Start Index
nse_nsefo_orderentry_nnf_v9_51.market_start_index.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_start_index.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_start_index.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_start_index.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_start_index, range, value, display)

  return offset + length, value
end

-- Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.market_status_auction = {}

-- Size: Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.market_status_auction.size = 2

-- Parse: Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.market_status_auction.parse = TvbRange.int

-- Display: Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.market_status_auction.labels = {
  [0] = "Market Status Auction: Pre Open (0)",
  [1] = "Market Status Auction: Open (1)",
  [2] = "Market Status Auction: Closed (2)",
  [3] = "Market Status Auction: Pre Open Ended (3)",
  [4] = "Market Status Auction: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.market_status_auction.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.market_status_auction.labels[value] or "Market Status Auction: Unknown("..value..")"
end

-- Dissect: Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.market_status_auction.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_status_auction.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_status_auction.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_status_auction.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_status_auction, range, value, display)

  return offset + length, value
end

-- Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.market_status_normal = {}

-- Size: Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.market_status_normal.size = 2

-- Parse: Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.market_status_normal.parse = TvbRange.int

-- Display: Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.market_status_normal.labels = {
  [0] = "Market Status Normal: Pre Open (0)",
  [1] = "Market Status Normal: Open (1)",
  [2] = "Market Status Normal: Closed (2)",
  [3] = "Market Status Normal: Pre Open Ended (3)",
  [4] = "Market Status Normal: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.market_status_normal.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.market_status_normal.labels[value] or "Market Status Normal: Unknown("..value..")"
end

-- Dissect: Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.market_status_normal.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_status_normal.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_status_normal.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_status_normal.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_status_normal, range, value, display)

  return offset + length, value
end

-- Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot = {}

-- Size: Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.size = 2

-- Parse: Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.parse = TvbRange.int

-- Display: Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.labels = {
  [0] = "Market Status Oddlot: Pre Open (0)",
  [1] = "Market Status Oddlot: Open (1)",
  [2] = "Market Status Oddlot: Closed (2)",
  [3] = "Market Status Oddlot: Pre Open Ended (3)",
  [4] = "Market Status Oddlot: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.labels[value] or "Market Status Oddlot: Unknown("..value..")"
end

-- Dissect: Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_status_oddlot, range, value, display)

  return offset + length, value
end

-- Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.market_status_spot = {}

-- Size: Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.market_status_spot.size = 2

-- Parse: Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.market_status_spot.parse = TvbRange.int

-- Display: Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.market_status_spot.labels = {
  [0] = "Market Status Spot: Pre Open (0)",
  [1] = "Market Status Spot: Open (1)",
  [2] = "Market Status Spot: Closed (2)",
  [3] = "Market Status Spot: Pre Open Ended (3)",
  [4] = "Market Status Spot: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.market_status_spot.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.market_status_spot.labels[value] or "Market Status Spot: Unknown("..value..")"
end

-- Dissect: Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.market_status_spot.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_status_spot.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_status_spot.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_status_spot.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_status_spot, range, value, display)

  return offset + length, value
end

-- Market Type
nse_nsefo_orderentry_nnf_v9_51.market_type = {}

-- Size: Market Type
nse_nsefo_orderentry_nnf_v9_51.market_type.size = 2

-- Parse: Market Type
nse_nsefo_orderentry_nnf_v9_51.market_type.parse = TvbRange.int

-- Display: Market Type
nse_nsefo_orderentry_nnf_v9_51.market_type.labels = {
  [1] = "Market Type: Normal Market (1)",
  [2] = "Market Type: Odd Lot Market (2)",
  [3] = "Market Type: Spot Market (3)",
  [4] = "Market Type: Auction Market (4)",
}

nse_nsefo_orderentry_nnf_v9_51.market_type.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.market_type.labels[value] or "Market Type: Unknown("..value..")"
end

-- Dissect: Market Type
nse_nsefo_orderentry_nnf_v9_51.market_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.market_type.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.market_type.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.market_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_type, range, value, display)

  return offset + length, value
end

-- Maximum Gtc Days
nse_nsefo_orderentry_nnf_v9_51.maximum_gtc_days = {}

-- Size: Maximum Gtc Days
nse_nsefo_orderentry_nnf_v9_51.maximum_gtc_days.size = 2

-- Parse: Maximum Gtc Days
nse_nsefo_orderentry_nnf_v9_51.maximum_gtc_days.parse = TvbRange.int

-- Display: Maximum Gtc Days
nse_nsefo_orderentry_nnf_v9_51.maximum_gtc_days.display = function(value)
  return "Maximum Gtc Days: "..value
end

-- Dissect: Maximum Gtc Days
nse_nsefo_orderentry_nnf_v9_51.maximum_gtc_days.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.maximum_gtc_days.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.maximum_gtc_days.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.maximum_gtc_days.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.maximum_gtc_days, range, value, display)

  return offset + length, value
end

-- Member Type
nse_nsefo_orderentry_nnf_v9_51.member_type = {}

-- Size: Member Type
nse_nsefo_orderentry_nnf_v9_51.member_type.size = 2

-- Parse: Member Type
nse_nsefo_orderentry_nnf_v9_51.member_type.parse = TvbRange.int

-- Display: Member Type
nse_nsefo_orderentry_nnf_v9_51.member_type.display = function(value)
  return "Member Type: "..value
end

-- Dissect: Member Type
nse_nsefo_orderentry_nnf_v9_51.member_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.member_type.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.member_type.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.member_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.member_type, range, value, display)

  return offset + length, value
end

-- Message Length
nse_nsefo_orderentry_nnf_v9_51.message_length = {}

-- Size: Message Length
nse_nsefo_orderentry_nnf_v9_51.message_length.size = 2

-- Parse: Message Length
nse_nsefo_orderentry_nnf_v9_51.message_length.parse = TvbRange.int

-- Display: Message Length
nse_nsefo_orderentry_nnf_v9_51.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nse_nsefo_orderentry_nnf_v9_51.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.message_length.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.message_length.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.message_length.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.message_length, range, value, display)

  return offset + length, value
end

-- Message Type
nse_nsefo_orderentry_nnf_v9_51.message_type = {}

-- Size: Message Type
nse_nsefo_orderentry_nnf_v9_51.message_type.size = 1

-- Parse: Message Type
nse_nsefo_orderentry_nnf_v9_51.message_type.parse = TvbRange.string

-- Display: Message Type
nse_nsefo_orderentry_nnf_v9_51.message_type.display = function(value)
  return "Message Type: "..value
end

-- Dissect: Message Type
nse_nsefo_orderentry_nnf_v9_51.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.message_type.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.message_type.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.message_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.message_type, range, value, display)

  return offset + length, value
end

-- Min Fill Aon 1
nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_1 = {}

-- Size: Min Fill Aon 1
nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_1.size = 4

-- Parse: Min Fill Aon 1
nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_1.parse = TvbRange.int

-- Display: Min Fill Aon 1
nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_1.display = function(value)
  return "Min Fill Aon 1: "..value
end

-- Dissect: Min Fill Aon 1
nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.min_fill_aon_1, range, value, display)

  return offset + length, value
end

-- Min Fill Aon 2
nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_2 = {}

-- Size: Min Fill Aon 2
nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_2.size = 4

-- Parse: Min Fill Aon 2
nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_2.parse = TvbRange.int

-- Display: Min Fill Aon 2
nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_2.display = function(value)
  return "Min Fill Aon 2: "..value
end

-- Dissect: Min Fill Aon 2
nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.min_fill_aon_2, range, value, display)

  return offset + length, value
end

-- Minimum Fill Aon Volume
nse_nsefo_orderentry_nnf_v9_51.minimum_fill_aon_volume = {}

-- Size: Minimum Fill Aon Volume
nse_nsefo_orderentry_nnf_v9_51.minimum_fill_aon_volume.size = 4

-- Parse: Minimum Fill Aon Volume
nse_nsefo_orderentry_nnf_v9_51.minimum_fill_aon_volume.parse = TvbRange.int

-- Display: Minimum Fill Aon Volume
nse_nsefo_orderentry_nnf_v9_51.minimum_fill_aon_volume.display = function(value)
  return "Minimum Fill Aon Volume: "..value
end

-- Dissect: Minimum Fill Aon Volume
nse_nsefo_orderentry_nnf_v9_51.minimum_fill_aon_volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.minimum_fill_aon_volume.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.minimum_fill_aon_volume.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.minimum_fill_aon_volume.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.minimum_fill_aon_volume, range, value, display)

  return offset + length, value
end

-- Minimum Lot Quantity
nse_nsefo_orderentry_nnf_v9_51.minimum_lot_quantity = {}

-- Size: Minimum Lot Quantity
nse_nsefo_orderentry_nnf_v9_51.minimum_lot_quantity.size = 4

-- Parse: Minimum Lot Quantity
nse_nsefo_orderentry_nnf_v9_51.minimum_lot_quantity.parse = TvbRange.int

-- Display: Minimum Lot Quantity
nse_nsefo_orderentry_nnf_v9_51.minimum_lot_quantity.display = function(value)
  return "Minimum Lot Quantity: "..value
end

-- Dissect: Minimum Lot Quantity
nse_nsefo_orderentry_nnf_v9_51.minimum_lot_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.minimum_lot_quantity.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.minimum_lot_quantity.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.minimum_lot_quantity.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.minimum_lot_quantity, range, value, display)

  return offset + length, value
end

-- Mkt Replay
nse_nsefo_orderentry_nnf_v9_51.mkt_replay = {}

-- Size: Mkt Replay
nse_nsefo_orderentry_nnf_v9_51.mkt_replay.size = 8

-- Parse: Mkt Replay
nse_nsefo_orderentry_nnf_v9_51.mkt_replay.parse = TvbRange.int64

-- Display: Mkt Replay
nse_nsefo_orderentry_nnf_v9_51.mkt_replay.display = function(value)
  return "Mkt Replay: "..value
end

-- Dissect: Mkt Replay
nse_nsefo_orderentry_nnf_v9_51.mkt_replay.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.mkt_replay.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.mkt_replay.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.mkt_replay.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.mkt_replay, range, value, display)

  return offset + length, value
end

-- Mkt Type
nse_nsefo_orderentry_nnf_v9_51.mkt_type = {}

-- Size: Mkt Type
nse_nsefo_orderentry_nnf_v9_51.mkt_type.size = 1

-- Parse: Mkt Type
nse_nsefo_orderentry_nnf_v9_51.mkt_type.parse = TvbRange.string

-- Display: Mkt Type
nse_nsefo_orderentry_nnf_v9_51.mkt_type.labels = {
  ["1"] = "Mkt Type: Normal Market (1)",
  ["2"] = "Mkt Type: Odd Lot Market (2)",
  ["3"] = "Mkt Type: Spot Market (3)",
  ["4"] = "Mkt Type: Auction Market (4)",
}

nse_nsefo_orderentry_nnf_v9_51.mkt_type.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.mkt_type.labels[value] or "Mkt Type: Unknown("..value..")"
end

-- Dissect: Mkt Type
nse_nsefo_orderentry_nnf_v9_51.mkt_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.mkt_type.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.mkt_type.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.mkt_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.mkt_type, range, value, display)

  return offset + length, value
end

-- Mod Cxl By 1
nse_nsefo_orderentry_nnf_v9_51.mod_cxl_by_1 = {}

-- Size: Mod Cxl By 1
nse_nsefo_orderentry_nnf_v9_51.mod_cxl_by_1.size = 1

-- Parse: Mod Cxl By 1
nse_nsefo_orderentry_nnf_v9_51.mod_cxl_by_1.parse = TvbRange.string

-- Display: Mod Cxl By 1
nse_nsefo_orderentry_nnf_v9_51.mod_cxl_by_1.display = function(value)
  return "Mod Cxl By 1: "..value
end

-- Dissect: Mod Cxl By 1
nse_nsefo_orderentry_nnf_v9_51.mod_cxl_by_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.mod_cxl_by_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.mod_cxl_by_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.mod_cxl_by_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.mod_cxl_by_1, range, value, display)

  return offset + length, value
end

-- Modified Cancelled By
nse_nsefo_orderentry_nnf_v9_51.modified_cancelled_by = {}

-- Size: Modified Cancelled By
nse_nsefo_orderentry_nnf_v9_51.modified_cancelled_by.size = 1

-- Display: Modified Cancelled By
nse_nsefo_orderentry_nnf_v9_51.modified_cancelled_by.display = function(value)
  if value == "T" then
    return "Modified Cancelled By: Trader (T)"
  end
  if value == "B" then
    return "Modified Cancelled By: Branch Manager (B)"
  end
  if value == "M" then
    return "Modified Cancelled By: Corporate Manager (M)"
  end
  if value == "C" then
    return "Modified Cancelled By: Exchange (C)"
  end
  if value == " " then
    return "Modified Cancelled By: No Value (<whitespace>)"
  end

  return "Modified Cancelled By: Unknown("..value..")"
end

-- Dissect: Modified Cancelled By
nse_nsefo_orderentry_nnf_v9_51.modified_cancelled_by.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.modified_cancelled_by.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nse_nsefo_orderentry_nnf_v9_51.modified_cancelled_by.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.modified_cancelled_by, range, value, display)

  return offset + length, value
end

-- More Records
nse_nsefo_orderentry_nnf_v9_51.more_records = {}

-- Size: More Records
nse_nsefo_orderentry_nnf_v9_51.more_records.size = 1

-- Parse: More Records
nse_nsefo_orderentry_nnf_v9_51.more_records.parse = TvbRange.string

-- Display: More Records
nse_nsefo_orderentry_nnf_v9_51.more_records.display = function(value)
  return "More Records: "..value
end

-- Dissect: More Records
nse_nsefo_orderentry_nnf_v9_51.more_records.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.more_records.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.more_records.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.more_records.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.more_records, range, value, display)

  return offset + length, value
end

-- Name
nse_nsefo_orderentry_nnf_v9_51.name = {}

-- Size: Name
nse_nsefo_orderentry_nnf_v9_51.name.size = 50

-- Display: Name
nse_nsefo_orderentry_nnf_v9_51.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
nse_nsefo_orderentry_nnf_v9_51.name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.name, range, value, display)

  return offset + length, value
end

-- New Password
nse_nsefo_orderentry_nnf_v9_51.new_password = {}

-- Size: New Password
nse_nsefo_orderentry_nnf_v9_51.new_password.size = 8

-- Display: New Password
nse_nsefo_orderentry_nnf_v9_51.new_password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "New Password: No Value"
  end

  return "New Password: "..value
end

-- Dissect: New Password
nse_nsefo_orderentry_nnf_v9_51.new_password.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.new_password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.new_password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "New Password: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.new_password, range, value, display)

  return offset + length, value
end

-- Nnf Field
nse_nsefo_orderentry_nnf_v9_51.nnf_field = {}

-- Size: Nnf Field
nse_nsefo_orderentry_nnf_v9_51.nnf_field.size = 8

-- Parse: Nnf Field
nse_nsefo_orderentry_nnf_v9_51.nnf_field.parse = TvbRange.float

-- Display: Nnf Field
nse_nsefo_orderentry_nnf_v9_51.nnf_field.display = function(value)
  return "Nnf Field: "..string.format("%.0f", value)
end

-- Dissect: Nnf Field
nse_nsefo_orderentry_nnf_v9_51.nnf_field.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.nnf_field.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.nnf_field.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.nnf_field.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.nnf_field, range, value, display)

  return offset + length, value
end

-- No Delivery End Date
nse_nsefo_orderentry_nnf_v9_51.no_delivery_end_date = {}

-- Size: No Delivery End Date
nse_nsefo_orderentry_nnf_v9_51.no_delivery_end_date.size = 4

-- Parse: No Delivery End Date
nse_nsefo_orderentry_nnf_v9_51.no_delivery_end_date.parse = TvbRange.int

-- Dissect: No Delivery End Date
nse_nsefo_orderentry_nnf_v9_51.no_delivery_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.no_delivery_end_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.no_delivery_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.no_delivery_end_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.no_delivery_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- No Delivery Start Date
nse_nsefo_orderentry_nnf_v9_51.no_delivery_start_date = {}

-- Size: No Delivery Start Date
nse_nsefo_orderentry_nnf_v9_51.no_delivery_start_date.size = 4

-- Parse: No Delivery Start Date
nse_nsefo_orderentry_nnf_v9_51.no_delivery_start_date.parse = TvbRange.int

-- Dissect: No Delivery Start Date
nse_nsefo_orderentry_nnf_v9_51.no_delivery_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.no_delivery_start_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.no_delivery_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.no_delivery_start_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.no_delivery_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- No Of Records
nse_nsefo_orderentry_nnf_v9_51.no_of_records = {}

-- Size: No Of Records
nse_nsefo_orderentry_nnf_v9_51.no_of_records.size = 2

-- Parse: No Of Records
nse_nsefo_orderentry_nnf_v9_51.no_of_records.parse = TvbRange.int

-- Display: No Of Records
nse_nsefo_orderentry_nnf_v9_51.no_of_records.display = function(value)
  return "No Of Records: "..value
end

-- Dissect: No Of Records
nse_nsefo_orderentry_nnf_v9_51.no_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.no_of_records.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.no_of_records.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.no_of_records.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.no_of_records, range, value, display)

  return offset + length, value
end

-- Noofcontractstraded
nse_nsefo_orderentry_nnf_v9_51.noofcontractstraded = {}

-- Size: Noofcontractstraded
nse_nsefo_orderentry_nnf_v9_51.noofcontractstraded.size = 4

-- Parse: Noofcontractstraded
nse_nsefo_orderentry_nnf_v9_51.noofcontractstraded.parse = TvbRange.int

-- Display: Noofcontractstraded
nse_nsefo_orderentry_nnf_v9_51.noofcontractstraded.display = function(value)
  return "Noofcontractstraded: "..value
end

-- Dissect: Noofcontractstraded
nse_nsefo_orderentry_nnf_v9_51.noofcontractstraded.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.noofcontractstraded.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.noofcontractstraded.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.noofcontractstraded.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.noofcontractstraded, range, value, display)

  return offset + length, value
end

-- Nse Symbol
nse_nsefo_orderentry_nnf_v9_51.nse_symbol = {}

-- Size: Nse Symbol
nse_nsefo_orderentry_nnf_v9_51.nse_symbol.size = 16

-- Display: Nse Symbol
nse_nsefo_orderentry_nnf_v9_51.nse_symbol.display = function(value)
  return "Nse Symbol: "..value
end

-- Dissect: Nse Symbol
nse_nsefo_orderentry_nnf_v9_51.nse_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.nse_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.nse_symbol.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.nse_symbol, range, value, display)

  return offset + length, value
end

-- Number Of Industry Records
nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records = {}

-- Size: Number Of Industry Records
nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.size = 2

-- Parse: Number Of Industry Records
nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.parse = TvbRange.int

-- Display: Number Of Industry Records
nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.display = function(value)
  return "Number Of Industry Records: "..value
end

-- Dissect: Number Of Industry Records
nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.number_of_industry_records, range, value, display)

  return offset + length, value
end

-- Number Of Packets
nse_nsefo_orderentry_nnf_v9_51.number_of_packets = {}

-- Size: Number Of Packets
nse_nsefo_orderentry_nnf_v9_51.number_of_packets.size = 4

-- Parse: Number Of Packets
nse_nsefo_orderentry_nnf_v9_51.number_of_packets.parse = TvbRange.int

-- Display: Number Of Packets
nse_nsefo_orderentry_nnf_v9_51.number_of_packets.display = function(value)
  return "Number Of Packets: "..value
end

-- Dissect: Number Of Packets
nse_nsefo_orderentry_nnf_v9_51.number_of_packets.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.number_of_packets.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.number_of_packets.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.number_of_packets.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.number_of_packets, range, value, display)

  return offset + length, value
end

-- Number Of Records
nse_nsefo_orderentry_nnf_v9_51.number_of_records = {}

-- Size: Number Of Records
nse_nsefo_orderentry_nnf_v9_51.number_of_records.size = 2

-- Parse: Number Of Records
nse_nsefo_orderentry_nnf_v9_51.number_of_records.parse = TvbRange.int

-- Display: Number Of Records
nse_nsefo_orderentry_nnf_v9_51.number_of_records.display = function(value)
  return "Number Of Records: "..value
end

-- Dissect: Number Of Records
nse_nsefo_orderentry_nnf_v9_51.number_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.number_of_records.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.number_of_records.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.number_of_records.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.number_of_records, range, value, display)

  return offset + length, value
end

-- Old Account Number
nse_nsefo_orderentry_nnf_v9_51.old_account_number = {}

-- Size: Old Account Number
nse_nsefo_orderentry_nnf_v9_51.old_account_number.size = 10

-- Display: Old Account Number
nse_nsefo_orderentry_nnf_v9_51.old_account_number.display = function(value)
  return "Old Account Number: "..value
end

-- Dissect: Old Account Number
nse_nsefo_orderentry_nnf_v9_51.old_account_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.old_account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.old_account_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.old_account_number, range, value, display)

  return offset + length, value
end

-- Old Open Close
nse_nsefo_orderentry_nnf_v9_51.old_open_close = {}

-- Size: Old Open Close
nse_nsefo_orderentry_nnf_v9_51.old_open_close.size = 1

-- Parse: Old Open Close
nse_nsefo_orderentry_nnf_v9_51.old_open_close.parse = TvbRange.string

-- Display: Old Open Close
nse_nsefo_orderentry_nnf_v9_51.old_open_close.display = function(value)
  return "Old Open Close: "..value
end

-- Dissect: Old Open Close
nse_nsefo_orderentry_nnf_v9_51.old_open_close.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.old_open_close.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.old_open_close.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.old_open_close.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.old_open_close, range, value, display)

  return offset + length, value
end

-- Old Pan
nse_nsefo_orderentry_nnf_v9_51.old_pan = {}

-- Size: Old Pan
nse_nsefo_orderentry_nnf_v9_51.old_pan.size = 10

-- Display: Old Pan
nse_nsefo_orderentry_nnf_v9_51.old_pan.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Old Pan: No Value"
  end

  return "Old Pan: "..value
end

-- Dissect: Old Pan
nse_nsefo_orderentry_nnf_v9_51.old_pan.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.old_pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.old_pan.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Old Pan: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.old_pan, range, value, display)

  return offset + length, value
end

-- Old Participant
nse_nsefo_orderentry_nnf_v9_51.old_participant = {}

-- Size: Old Participant
nse_nsefo_orderentry_nnf_v9_51.old_participant.size = 12

-- Display: Old Participant
nse_nsefo_orderentry_nnf_v9_51.old_participant.display = function(value)
  return "Old Participant: "..value
end

-- Dissect: Old Participant
nse_nsefo_orderentry_nnf_v9_51.old_participant.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.old_participant.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.old_participant.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.old_participant, range, value, display)

  return offset + length, value
end

-- Old Token
nse_nsefo_orderentry_nnf_v9_51.old_token = {}

-- Size: Old Token
nse_nsefo_orderentry_nnf_v9_51.old_token.size = 4

-- Parse: Old Token
nse_nsefo_orderentry_nnf_v9_51.old_token.parse = TvbRange.int

-- Display: Old Token
nse_nsefo_orderentry_nnf_v9_51.old_token.display = function(value)
  return "Old Token: "..value
end

-- Dissect: Old Token
nse_nsefo_orderentry_nnf_v9_51.old_token.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.old_token.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.old_token.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.old_token.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.old_token, range, value, display)

  return offset + length, value
end

-- Op Broker Id 1
nse_nsefo_orderentry_nnf_v9_51.op_broker_id_1 = {}

-- Size: Op Broker Id 1
nse_nsefo_orderentry_nnf_v9_51.op_broker_id_1.size = 5

-- Display: Op Broker Id 1
nse_nsefo_orderentry_nnf_v9_51.op_broker_id_1.display = function(value)
  return "Op Broker Id 1: "..value
end

-- Dissect: Op Broker Id 1
nse_nsefo_orderentry_nnf_v9_51.op_broker_id_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.op_broker_id_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.op_broker_id_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.op_broker_id_1, range, value, display)

  return offset + length, value
end

-- Op Broker Id 2
nse_nsefo_orderentry_nnf_v9_51.op_broker_id_2 = {}

-- Size: Op Broker Id 2
nse_nsefo_orderentry_nnf_v9_51.op_broker_id_2.size = 5

-- Display: Op Broker Id 2
nse_nsefo_orderentry_nnf_v9_51.op_broker_id_2.display = function(value)
  return "Op Broker Id 2: "..value
end

-- Dissect: Op Broker Id 2
nse_nsefo_orderentry_nnf_v9_51.op_broker_id_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.op_broker_id_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.op_broker_id_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.op_broker_id_2, range, value, display)

  return offset + length, value
end

-- Open
nse_nsefo_orderentry_nnf_v9_51.open = {}

-- Size: Open
nse_nsefo_orderentry_nnf_v9_51.open.size = 4

-- Parse: Open
nse_nsefo_orderentry_nnf_v9_51.open.parse = TvbRange.int

-- Display: Open
nse_nsefo_orderentry_nnf_v9_51.open.display = function(value)
  return "Open: "..value
end

-- Dissect: Open
nse_nsefo_orderentry_nnf_v9_51.open.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.open.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.open.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.open.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.open, range, value, display)

  return offset + length, value
end

-- Open Close
nse_nsefo_orderentry_nnf_v9_51.open_close = {}

-- Size: Open Close
nse_nsefo_orderentry_nnf_v9_51.open_close.size = 1

-- Parse: Open Close
nse_nsefo_orderentry_nnf_v9_51.open_close.parse = TvbRange.string

-- Display: Open Close
nse_nsefo_orderentry_nnf_v9_51.open_close.display = function(value)
  return "Open Close: "..value
end

-- Dissect: Open Close
nse_nsefo_orderentry_nnf_v9_51.open_close.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.open_close.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.open_close.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.open_close.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_close, range, value, display)

  return offset + length, value
end

-- Open Close 1
nse_nsefo_orderentry_nnf_v9_51.open_close_1 = {}

-- Size: Open Close 1
nse_nsefo_orderentry_nnf_v9_51.open_close_1.size = 1

-- Parse: Open Close 1
nse_nsefo_orderentry_nnf_v9_51.open_close_1.parse = TvbRange.string

-- Display: Open Close 1
nse_nsefo_orderentry_nnf_v9_51.open_close_1.display = function(value)
  return "Open Close 1: "..value
end

-- Dissect: Open Close 1
nse_nsefo_orderentry_nnf_v9_51.open_close_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.open_close_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.open_close_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.open_close_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_close_1, range, value, display)

  return offset + length, value
end

-- Open Close 2
nse_nsefo_orderentry_nnf_v9_51.open_close_2 = {}

-- Size: Open Close 2
nse_nsefo_orderentry_nnf_v9_51.open_close_2.size = 1

-- Parse: Open Close 2
nse_nsefo_orderentry_nnf_v9_51.open_close_2.parse = TvbRange.string

-- Display: Open Close 2
nse_nsefo_orderentry_nnf_v9_51.open_close_2.display = function(value)
  return "Open Close 2: "..value
end

-- Dissect: Open Close 2
nse_nsefo_orderentry_nnf_v9_51.open_close_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.open_close_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.open_close_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.open_close_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_close_2, range, value, display)

  return offset + length, value
end

-- Open Interest Double
nse_nsefo_orderentry_nnf_v9_51.open_interest_double = {}

-- Size: Open Interest Double
nse_nsefo_orderentry_nnf_v9_51.open_interest_double.size = 8

-- Parse: Open Interest Double
nse_nsefo_orderentry_nnf_v9_51.open_interest_double.parse = TvbRange.float

-- Display: Open Interest Double
nse_nsefo_orderentry_nnf_v9_51.open_interest_double.display = function(value)
  return "Open Interest Double: "..string.format("%.0f", value)
end

-- Dissect: Open Interest Double
nse_nsefo_orderentry_nnf_v9_51.open_interest_double.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.open_interest_double.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.open_interest_double.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.open_interest_double.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_interest_double, range, value, display)

  return offset + length, value
end

-- Open Interest Long
nse_nsefo_orderentry_nnf_v9_51.open_interest_long = {}

-- Size: Open Interest Long
nse_nsefo_orderentry_nnf_v9_51.open_interest_long.size = 8

-- Parse: Open Interest Long
nse_nsefo_orderentry_nnf_v9_51.open_interest_long.parse = TvbRange.int64

-- Display: Open Interest Long
nse_nsefo_orderentry_nnf_v9_51.open_interest_long.display = function(value)
  return "Open Interest Long: "..value
end

-- Dissect: Open Interest Long
nse_nsefo_orderentry_nnf_v9_51.open_interest_long.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.open_interest_long.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.open_interest_long.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.open_interest_long.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_interest_long, range, value, display)

  return offset + length, value
end

-- Open Price
nse_nsefo_orderentry_nnf_v9_51.open_price = {}

-- Size: Open Price
nse_nsefo_orderentry_nnf_v9_51.open_price.size = 4

-- Parse: Open Price
nse_nsefo_orderentry_nnf_v9_51.open_price.parse = TvbRange.int

-- Display: Open Price
nse_nsefo_orderentry_nnf_v9_51.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
nse_nsefo_orderentry_nnf_v9_51.open_price.translate = function(raw)
  return raw/100
end

-- Dissect: Open Price
nse_nsefo_orderentry_nnf_v9_51.open_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.open_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.open_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.open_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.open_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.open_price, range, value, display)

  return offset + length, value
end

-- Opening
nse_nsefo_orderentry_nnf_v9_51.opening = {}

-- Size: Opening
nse_nsefo_orderentry_nnf_v9_51.opening.size = 4

-- Parse: Opening
nse_nsefo_orderentry_nnf_v9_51.opening.parse = TvbRange.int

-- Display: Opening
nse_nsefo_orderentry_nnf_v9_51.opening.display = function(value)
  return "Opening: "..value
end

-- Dissect: Opening
nse_nsefo_orderentry_nnf_v9_51.opening.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.opening.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.opening.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.opening.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.opening, range, value, display)

  return offset + length, value
end

-- Openpd
nse_nsefo_orderentry_nnf_v9_51.openpd = {}

-- Size: Openpd
nse_nsefo_orderentry_nnf_v9_51.openpd.size = 4

-- Parse: Openpd
nse_nsefo_orderentry_nnf_v9_51.openpd.parse = TvbRange.int

-- Display: Openpd
nse_nsefo_orderentry_nnf_v9_51.openpd.display = function(value)
  return "Openpd: "..value
end

-- Translate: Openpd
nse_nsefo_orderentry_nnf_v9_51.openpd.translate = function(raw)
  return raw/100
end

-- Dissect: Openpd
nse_nsefo_orderentry_nnf_v9_51.openpd.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.openpd.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.openpd.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.openpd.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.openpd.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.openpd, range, value, display)

  return offset + length, value
end

-- Option Type
nse_nsefo_orderentry_nnf_v9_51.option_type = {}

-- Size: Option Type
nse_nsefo_orderentry_nnf_v9_51.option_type.size = 2

-- Display: Option Type
nse_nsefo_orderentry_nnf_v9_51.option_type.display = function(value)
  if value == "CE" then
    return "Option Type: Call Option (CE)"
  end
  if value == "PE" then
    return "Option Type: Put Option (PE)"
  end
  if value == "XX" then
    return "Option Type: Futures Contract (XX)"
  end
  if value == "" then
    return "Option Type: No Value (<whitespace>)"
  end

  -- Check if field has value
  if value == nil or value == '' then
    return "Option Type: No Value"
  end

  return "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nse_nsefo_orderentry_nnf_v9_51.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.option_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.option_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.option_type, range, value, display)

  return offset + length, value
end

-- Optiontype 1
nse_nsefo_orderentry_nnf_v9_51.optiontype_1 = {}

-- Size: Optiontype 1
nse_nsefo_orderentry_nnf_v9_51.optiontype_1.size = 2

-- Display: Optiontype 1
nse_nsefo_orderentry_nnf_v9_51.optiontype_1.display = function(value)
  return "Optiontype 1: "..value
end

-- Dissect: Optiontype 1
nse_nsefo_orderentry_nnf_v9_51.optiontype_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.optiontype_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.optiontype_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.optiontype_1, range, value, display)

  return offset + length, value
end

-- Optiontype 2
nse_nsefo_orderentry_nnf_v9_51.optiontype_2 = {}

-- Size: Optiontype 2
nse_nsefo_orderentry_nnf_v9_51.optiontype_2.size = 2

-- Display: Optiontype 2
nse_nsefo_orderentry_nnf_v9_51.optiontype_2.display = function(value)
  return "Optiontype 2: "..value
end

-- Dissect: Optiontype 2
nse_nsefo_orderentry_nnf_v9_51.optiontype_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.optiontype_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.optiontype_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.optiontype_2, range, value, display)

  return offset + length, value
end

-- Ord Qty Buff
nse_nsefo_orderentry_nnf_v9_51.ord_qty_buff = {}

-- Size: Ord Qty Buff
nse_nsefo_orderentry_nnf_v9_51.ord_qty_buff.size = 8

-- Parse: Ord Qty Buff
nse_nsefo_orderentry_nnf_v9_51.ord_qty_buff.parse = TvbRange.float

-- Display: Ord Qty Buff
nse_nsefo_orderentry_nnf_v9_51.ord_qty_buff.display = function(value)
  return "Ord Qty Buff: "..string.format("%.0f", value)
end

-- Dissect: Ord Qty Buff
nse_nsefo_orderentry_nnf_v9_51.ord_qty_buff.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ord_qty_buff.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.ord_qty_buff.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.ord_qty_buff.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ord_qty_buff, range, value, display)

  return offset + length, value
end

-- Ord Val Buff
nse_nsefo_orderentry_nnf_v9_51.ord_val_buff = {}

-- Size: Ord Val Buff
nse_nsefo_orderentry_nnf_v9_51.ord_val_buff.size = 8

-- Parse: Ord Val Buff
nse_nsefo_orderentry_nnf_v9_51.ord_val_buff.parse = TvbRange.float

-- Display: Ord Val Buff
nse_nsefo_orderentry_nnf_v9_51.ord_val_buff.display = function(value)
  return "Ord Val Buff: "..string.format("%.0f", value)
end

-- Dissect: Ord Val Buff
nse_nsefo_orderentry_nnf_v9_51.ord_val_buff.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ord_val_buff.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.ord_val_buff.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.ord_val_buff.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ord_val_buff, range, value, display)

  return offset + length, value
end

-- Order Number
nse_nsefo_orderentry_nnf_v9_51.order_number = {}

-- Size: Order Number
nse_nsefo_orderentry_nnf_v9_51.order_number.size = 8

-- Parse: Order Number
nse_nsefo_orderentry_nnf_v9_51.order_number.parse = TvbRange.float

-- Display: Order Number
nse_nsefo_orderentry_nnf_v9_51.order_number.display = function(value)
  return "Order Number: "..string.format("%.0f", value)
end

-- Dissect: Order Number
nse_nsefo_orderentry_nnf_v9_51.order_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.order_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.order_number.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.order_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_number, range, value, display)

  return offset + length, value
end

-- Order Number 1
nse_nsefo_orderentry_nnf_v9_51.order_number_1 = {}

-- Size: Order Number 1
nse_nsefo_orderentry_nnf_v9_51.order_number_1.size = 8

-- Parse: Order Number 1
nse_nsefo_orderentry_nnf_v9_51.order_number_1.parse = TvbRange.float

-- Display: Order Number 1
nse_nsefo_orderentry_nnf_v9_51.order_number_1.display = function(value)
  return "Order Number 1: "..string.format("%.0f", value)
end

-- Dissect: Order Number 1
nse_nsefo_orderentry_nnf_v9_51.order_number_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.order_number_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.order_number_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.order_number_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_number_1, range, value, display)

  return offset + length, value
end

-- Order Qty Limit
nse_nsefo_orderentry_nnf_v9_51.order_qty_limit = {}

-- Size: Order Qty Limit
nse_nsefo_orderentry_nnf_v9_51.order_qty_limit.size = 8

-- Parse: Order Qty Limit
nse_nsefo_orderentry_nnf_v9_51.order_qty_limit.parse = TvbRange.float

-- Display: Order Qty Limit
nse_nsefo_orderentry_nnf_v9_51.order_qty_limit.display = function(value)
  return "Order Qty Limit: "..string.format("%.0f", value)
end

-- Dissect: Order Qty Limit
nse_nsefo_orderentry_nnf_v9_51.order_qty_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.order_qty_limit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.order_qty_limit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.order_qty_limit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_qty_limit, range, value, display)

  return offset + length, value
end

-- Order Type
nse_nsefo_orderentry_nnf_v9_51.order_type = {}

-- Size: Order Type
nse_nsefo_orderentry_nnf_v9_51.order_type.size = 2

-- Parse: Order Type
nse_nsefo_orderentry_nnf_v9_51.order_type.parse = TvbRange.int

-- Display: Order Type
nse_nsefo_orderentry_nnf_v9_51.order_type.display = function(value)
  return "Order Type: "..value
end

-- Dissect: Order Type
nse_nsefo_orderentry_nnf_v9_51.order_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.order_type.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.order_type.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.order_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_type, range, value, display)

  return offset + length, value
end

-- Order Type 1
nse_nsefo_orderentry_nnf_v9_51.order_type_1 = {}

-- Size: Order Type 1
nse_nsefo_orderentry_nnf_v9_51.order_type_1.size = 2

-- Parse: Order Type 1
nse_nsefo_orderentry_nnf_v9_51.order_type_1.parse = TvbRange.int

-- Display: Order Type 1
nse_nsefo_orderentry_nnf_v9_51.order_type_1.display = function(value)
  return "Order Type 1: "..value
end

-- Dissect: Order Type 1
nse_nsefo_orderentry_nnf_v9_51.order_type_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.order_type_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.order_type_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.order_type_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_type_1, range, value, display)

  return offset + length, value
end

-- Order Type 2
nse_nsefo_orderentry_nnf_v9_51.order_type_2 = {}

-- Size: Order Type 2
nse_nsefo_orderentry_nnf_v9_51.order_type_2.size = 2

-- Parse: Order Type 2
nse_nsefo_orderentry_nnf_v9_51.order_type_2.parse = TvbRange.int

-- Display: Order Type 2
nse_nsefo_orderentry_nnf_v9_51.order_type_2.display = function(value)
  return "Order Type 2: "..value
end

-- Dissect: Order Type 2
nse_nsefo_orderentry_nnf_v9_51.order_type_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.order_type_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.order_type_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.order_type_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_type_2, range, value, display)

  return offset + length, value
end

-- Order Val Limit
nse_nsefo_orderentry_nnf_v9_51.order_val_limit = {}

-- Size: Order Val Limit
nse_nsefo_orderentry_nnf_v9_51.order_val_limit.size = 8

-- Parse: Order Val Limit
nse_nsefo_orderentry_nnf_v9_51.order_val_limit.parse = TvbRange.float

-- Display: Order Val Limit
nse_nsefo_orderentry_nnf_v9_51.order_val_limit.display = function(value)
  return "Order Val Limit: "..string.format("%.0f", value)
end

-- Dissect: Order Val Limit
nse_nsefo_orderentry_nnf_v9_51.order_val_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.order_val_limit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.order_val_limit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.order_val_limit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_val_limit, range, value, display)

  return offset + length, value
end

-- Org Scope
nse_nsefo_orderentry_nnf_v9_51.org_scope = {}

-- Size: Org Scope
nse_nsefo_orderentry_nnf_v9_51.org_scope.size = 1

-- Parse: Org Scope
nse_nsefo_orderentry_nnf_v9_51.org_scope.parse = TvbRange.string

-- Display: Org Scope
nse_nsefo_orderentry_nnf_v9_51.org_scope.display = function(value)
  return "Org Scope: "..value
end

-- Dissect: Org Scope
nse_nsefo_orderentry_nnf_v9_51.org_scope.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.org_scope.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.org_scope.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.org_scope.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.org_scope, range, value, display)

  return offset + length, value
end

-- Original Volume
nse_nsefo_orderentry_nnf_v9_51.original_volume = {}

-- Size: Original Volume
nse_nsefo_orderentry_nnf_v9_51.original_volume.size = 4

-- Parse: Original Volume
nse_nsefo_orderentry_nnf_v9_51.original_volume.parse = TvbRange.int

-- Display: Original Volume
nse_nsefo_orderentry_nnf_v9_51.original_volume.display = function(value)
  return "Original Volume: "..value
end

-- Dissect: Original Volume
nse_nsefo_orderentry_nnf_v9_51.original_volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.original_volume.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.original_volume.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.original_volume.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.original_volume, range, value, display)

  return offset + length, value
end

-- Outage Status
nse_nsefo_orderentry_nnf_v9_51.outage_status = {}

-- Size: Outage Status
nse_nsefo_orderentry_nnf_v9_51.outage_status.size = 2

-- Parse: Outage Status
nse_nsefo_orderentry_nnf_v9_51.outage_status.parse = TvbRange.int

-- Display: Outage Status
nse_nsefo_orderentry_nnf_v9_51.outage_status.labels = {
  [0] = "Outage Status: End Of Outage (0)",
  [1] = "Outage Status: Start Of Outage (1)",
}

nse_nsefo_orderentry_nnf_v9_51.outage_status.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.outage_status.labels[value] or "Outage Status: Unknown("..value..")"
end

-- Dissect: Outage Status
nse_nsefo_orderentry_nnf_v9_51.outage_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.outage_status.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.outage_status.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.outage_status.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.outage_status, range, value, display)

  return offset + length, value
end

-- Pan
nse_nsefo_orderentry_nnf_v9_51.pan = {}

-- Size: Pan
nse_nsefo_orderentry_nnf_v9_51.pan.size = 10

-- Display: Pan
nse_nsefo_orderentry_nnf_v9_51.pan.display = function(value)
  return "Pan: "..value
end

-- Dissect: Pan
nse_nsefo_orderentry_nnf_v9_51.pan.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.pan.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.pan, range, value, display)

  return offset + length, value
end

-- Participant
nse_nsefo_orderentry_nnf_v9_51.participant = {}

-- Size: Participant
nse_nsefo_orderentry_nnf_v9_51.participant.size = 12

-- Display: Participant
nse_nsefo_orderentry_nnf_v9_51.participant.display = function(value)
  return "Participant: "..value
end

-- Dissect: Participant
nse_nsefo_orderentry_nnf_v9_51.participant.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.participant.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.participant.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant, range, value, display)

  return offset + length, value
end

-- Participant Id
nse_nsefo_orderentry_nnf_v9_51.participant_id = {}

-- Size: Participant Id
nse_nsefo_orderentry_nnf_v9_51.participant_id.size = 12

-- Display: Participant Id
nse_nsefo_orderentry_nnf_v9_51.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
nse_nsefo_orderentry_nnf_v9_51.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.participant_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_id, range, value, display)

  return offset + length, value
end

-- Participant Name
nse_nsefo_orderentry_nnf_v9_51.participant_name = {}

-- Size: Participant Name
nse_nsefo_orderentry_nnf_v9_51.participant_name.size = 25

-- Display: Participant Name
nse_nsefo_orderentry_nnf_v9_51.participant_name.display = function(value)
  return "Participant Name: "..value
end

-- Dissect: Participant Name
nse_nsefo_orderentry_nnf_v9_51.participant_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.participant_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.participant_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_name, range, value, display)

  return offset + length, value
end

-- Participant Status
nse_nsefo_orderentry_nnf_v9_51.participant_status = {}

-- Size: Participant Status
nse_nsefo_orderentry_nnf_v9_51.participant_status.size = 1

-- Parse: Participant Status
nse_nsefo_orderentry_nnf_v9_51.participant_status.parse = TvbRange.string

-- Display: Participant Status
nse_nsefo_orderentry_nnf_v9_51.participant_status.labels = {
  ["S"] = "Participant Status: Suspended (S)",
  ["A"] = "Participant Status: Active (A)",
}

nse_nsefo_orderentry_nnf_v9_51.participant_status.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.participant_status.labels[value] or "Participant Status: Unknown("..value..")"
end

-- Dissect: Participant Status
nse_nsefo_orderentry_nnf_v9_51.participant_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.participant_status.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.participant_status.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.participant_status.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_status, range, value, display)

  return offset + length, value
end

-- Participant Type
nse_nsefo_orderentry_nnf_v9_51.participant_type = {}

-- Size: Participant Type
nse_nsefo_orderentry_nnf_v9_51.participant_type.size = 1

-- Display: Participant Type
nse_nsefo_orderentry_nnf_v9_51.participant_type.display = function(value)
  if value == "I" then
    return "Participant Type: Initiator (I)"
  end
  if value == "C" then
    return "Participant Type: Competitor (C)"
  end
  if value == "S" then
    return "Participant Type: Solicitor (S)"
  end
  if value == " " then
    return "Participant Type: No Value (<whitespace>)"
  end

  return "Participant Type: Unknown("..value..")"
end

-- Dissect: Participant Type
nse_nsefo_orderentry_nnf_v9_51.participant_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.participant_type.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nse_nsefo_orderentry_nnf_v9_51.participant_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_type, range, value, display)

  return offset + length, value
end

-- Participant Type 1
nse_nsefo_orderentry_nnf_v9_51.participant_type_1 = {}

-- Size: Participant Type 1
nse_nsefo_orderentry_nnf_v9_51.participant_type_1.size = 1

-- Parse: Participant Type 1
nse_nsefo_orderentry_nnf_v9_51.participant_type_1.parse = TvbRange.string

-- Display: Participant Type 1
nse_nsefo_orderentry_nnf_v9_51.participant_type_1.display = function(value)
  return "Participant Type 1: "..value
end

-- Dissect: Participant Type 1
nse_nsefo_orderentry_nnf_v9_51.participant_type_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.participant_type_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.participant_type_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.participant_type_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_type_1, range, value, display)

  return offset + length, value
end

-- Participant Update Date Time
nse_nsefo_orderentry_nnf_v9_51.participant_update_date_time = {}

-- Size: Participant Update Date Time
nse_nsefo_orderentry_nnf_v9_51.participant_update_date_time.size = 4

-- Parse: Participant Update Date Time
nse_nsefo_orderentry_nnf_v9_51.participant_update_date_time.parse = TvbRange.int

-- Dissect: Participant Update Date Time
nse_nsefo_orderentry_nnf_v9_51.participant_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.participant_update_date_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.participant_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_update_date_time
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Participant Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Password
nse_nsefo_orderentry_nnf_v9_51.password = {}

-- Size: Password
nse_nsefo_orderentry_nnf_v9_51.password.size = 8

-- Display: Password
nse_nsefo_orderentry_nnf_v9_51.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
nse_nsefo_orderentry_nnf_v9_51.password.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Password: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.password, range, value, display)

  return offset + length, value
end

-- Permitted To Trade
nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade = {}

-- Size: Permitted To Trade
nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.size = 2

-- Parse: Permitted To Trade
nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.parse = TvbRange.int

-- Display: Permitted To Trade
nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.labels = {
  [0] = "Permitted To Trade: Listed But Not Permitted To Trade (0)",
  [1] = "Permitted To Trade: Permitted To Trade (1)",
  [2] = "Permitted To Trade: Bse Listed (2)",
}

nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.labels[value] or "Permitted To Trade: Unknown("..value..")"
end

-- Dissect: Permitted To Trade
nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.permitted_to_trade, range, value, display)

  return offset + length, value
end

-- Pl Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction = {}

-- Size: Pl Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.size = 2

-- Parse: Pl Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.parse = TvbRange.int

-- Display: Pl Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.labels = {
  [0] = "Pl Market Status Auction: Pre Open (0)",
  [1] = "Pl Market Status Auction: Open (1)",
  [2] = "Pl Market Status Auction: Closed (2)",
  [3] = "Pl Market Status Auction: Pre Open Ended (3)",
  [4] = "Pl Market Status Auction: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.labels[value] or "Pl Market Status Auction: Unknown("..value..")"
end

-- Dissect: Pl Market Status Auction
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.pl_market_status_auction, range, value, display)

  return offset + length, value
end

-- Pl Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal = {}

-- Size: Pl Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.size = 2

-- Parse: Pl Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.parse = TvbRange.int

-- Display: Pl Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.labels = {
  [0] = "Pl Market Status Normal: Pre Open (0)",
  [1] = "Pl Market Status Normal: Open (1)",
  [2] = "Pl Market Status Normal: Closed (2)",
  [3] = "Pl Market Status Normal: Pre Open Ended (3)",
  [4] = "Pl Market Status Normal: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.labels[value] or "Pl Market Status Normal: Unknown("..value..")"
end

-- Dissect: Pl Market Status Normal
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.pl_market_status_normal, range, value, display)

  return offset + length, value
end

-- Pl Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot = {}

-- Size: Pl Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.size = 2

-- Parse: Pl Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.parse = TvbRange.int

-- Display: Pl Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.labels = {
  [0] = "Pl Market Status Oddlot: Pre Open (0)",
  [1] = "Pl Market Status Oddlot: Open (1)",
  [2] = "Pl Market Status Oddlot: Closed (2)",
  [3] = "Pl Market Status Oddlot: Pre Open Ended (3)",
  [4] = "Pl Market Status Oddlot: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.labels[value] or "Pl Market Status Oddlot: Unknown("..value..")"
end

-- Dissect: Pl Market Status Oddlot
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.pl_market_status_oddlot, range, value, display)

  return offset + length, value
end

-- Pl Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot = {}

-- Size: Pl Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.size = 2

-- Parse: Pl Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.parse = TvbRange.int

-- Display: Pl Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.labels = {
  [0] = "Pl Market Status Spot: Pre Open (0)",
  [1] = "Pl Market Status Spot: Open (1)",
  [2] = "Pl Market Status Spot: Closed (2)",
  [3] = "Pl Market Status Spot: Pre Open Ended (3)",
  [4] = "Pl Market Status Spot: Postclose (4)",
}

nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.labels[value] or "Pl Market Status Spot: Unknown("..value..")"
end

-- Dissect: Pl Market Status Spot
nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.pl_market_status_spot, range, value, display)

  return offset + length, value
end

-- Port
nse_nsefo_orderentry_nnf_v9_51.port = {}

-- Size: Port
nse_nsefo_orderentry_nnf_v9_51.port.size = 4

-- Parse: Port
nse_nsefo_orderentry_nnf_v9_51.port.parse = TvbRange.int

-- Display: Port
nse_nsefo_orderentry_nnf_v9_51.port.display = function(value)
  return "Port: "..value
end

-- Dissect: Port
nse_nsefo_orderentry_nnf_v9_51.port.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.port.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.port.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.port.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.port, range, value, display)

  return offset + length, value
end

-- Portfolio
nse_nsefo_orderentry_nnf_v9_51.portfolio = {}

-- Size: Portfolio
nse_nsefo_orderentry_nnf_v9_51.portfolio.size = 10

-- Display: Portfolio
nse_nsefo_orderentry_nnf_v9_51.portfolio.display = function(value)
  return "Portfolio: "..value
end

-- Dissect: Portfolio
nse_nsefo_orderentry_nnf_v9_51.portfolio.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.portfolio.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.portfolio.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.portfolio, range, value, display)

  return offset + length, value
end

-- Prev Close
nse_nsefo_orderentry_nnf_v9_51.prev_close = {}

-- Size: Prev Close
nse_nsefo_orderentry_nnf_v9_51.prev_close.size = 4

-- Parse: Prev Close
nse_nsefo_orderentry_nnf_v9_51.prev_close.parse = TvbRange.int

-- Display: Prev Close
nse_nsefo_orderentry_nnf_v9_51.prev_close.display = function(value)
  return "Prev Close: "..value
end

-- Dissect: Prev Close
nse_nsefo_orderentry_nnf_v9_51.prev_close.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.prev_close.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.prev_close.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.prev_close.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.prev_close, range, value, display)

  return offset + length, value
end

-- Previous Close Price
nse_nsefo_orderentry_nnf_v9_51.previous_close_price = {}

-- Size: Previous Close Price
nse_nsefo_orderentry_nnf_v9_51.previous_close_price.size = 4

-- Parse: Previous Close Price
nse_nsefo_orderentry_nnf_v9_51.previous_close_price.parse = TvbRange.int

-- Display: Previous Close Price
nse_nsefo_orderentry_nnf_v9_51.previous_close_price.display = function(value)
  return "Previous Close Price: "..value
end

-- Translate: Previous Close Price
nse_nsefo_orderentry_nnf_v9_51.previous_close_price.translate = function(raw)
  return raw/100
end

-- Dissect: Previous Close Price
nse_nsefo_orderentry_nnf_v9_51.previous_close_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.previous_close_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.previous_close_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.previous_close_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.previous_close_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.previous_close_price, range, value, display)

  return offset + length, value
end

-- Price
nse_nsefo_orderentry_nnf_v9_51.price = {}

-- Size: Price
nse_nsefo_orderentry_nnf_v9_51.price.size = 4

-- Parse: Price
nse_nsefo_orderentry_nnf_v9_51.price.parse = TvbRange.int

-- Display: Price
nse_nsefo_orderentry_nnf_v9_51.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nse_nsefo_orderentry_nnf_v9_51.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nse_nsefo_orderentry_nnf_v9_51.price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.price, range, value, display)

  return offset + length, value
end

-- Price 1
nse_nsefo_orderentry_nnf_v9_51.price_1 = {}

-- Size: Price 1
nse_nsefo_orderentry_nnf_v9_51.price_1.size = 4

-- Parse: Price 1
nse_nsefo_orderentry_nnf_v9_51.price_1.parse = TvbRange.int

-- Display: Price 1
nse_nsefo_orderentry_nnf_v9_51.price_1.display = function(value)
  return "Price 1: "..value
end

-- Translate: Price 1
nse_nsefo_orderentry_nnf_v9_51.price_1.translate = function(raw)
  return raw/100
end

-- Dissect: Price 1
nse_nsefo_orderentry_nnf_v9_51.price_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.price_1.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.price_1.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.price_1.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.price_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.price_1, range, value, display)

  return offset + length, value
end

-- Price 2
nse_nsefo_orderentry_nnf_v9_51.price_2 = {}

-- Size: Price 2
nse_nsefo_orderentry_nnf_v9_51.price_2.size = 4

-- Parse: Price 2
nse_nsefo_orderentry_nnf_v9_51.price_2.parse = TvbRange.int

-- Display: Price 2
nse_nsefo_orderentry_nnf_v9_51.price_2.display = function(value)
  return "Price 2: "..value
end

-- Translate: Price 2
nse_nsefo_orderentry_nnf_v9_51.price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Price 2
nse_nsefo_orderentry_nnf_v9_51.price_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.price_2.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.price_2.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.price_2.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.price_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.price_2, range, value, display)

  return offset + length, value
end

-- Price Diff
nse_nsefo_orderentry_nnf_v9_51.price_diff = {}

-- Size: Price Diff
nse_nsefo_orderentry_nnf_v9_51.price_diff.size = 4

-- Parse: Price Diff
nse_nsefo_orderentry_nnf_v9_51.price_diff.parse = TvbRange.int

-- Display: Price Diff
nse_nsefo_orderentry_nnf_v9_51.price_diff.display = function(value)
  return "Price Diff: "..value
end

-- Translate: Price Diff
nse_nsefo_orderentry_nnf_v9_51.price_diff.translate = function(raw)
  return raw/100
end

-- Dissect: Price Diff
nse_nsefo_orderentry_nnf_v9_51.price_diff.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.price_diff.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.price_diff.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.price_diff.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.price_diff.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.price_diff, range, value, display)

  return offset + length, value
end

-- Pro Client 1
nse_nsefo_orderentry_nnf_v9_51.pro_client_1 = {}

-- Size: Pro Client 1
nse_nsefo_orderentry_nnf_v9_51.pro_client_1.size = 2

-- Parse: Pro Client 1
nse_nsefo_orderentry_nnf_v9_51.pro_client_1.parse = TvbRange.int

-- Display: Pro Client 1
nse_nsefo_orderentry_nnf_v9_51.pro_client_1.display = function(value)
  return "Pro Client 1: "..value
end

-- Dissect: Pro Client 1
nse_nsefo_orderentry_nnf_v9_51.pro_client_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.pro_client_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.pro_client_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.pro_client_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.pro_client_1, range, value, display)

  return offset + length, value
end

-- Pro Client Indicator
nse_nsefo_orderentry_nnf_v9_51.pro_client_indicator = {}

-- Size: Pro Client Indicator
nse_nsefo_orderentry_nnf_v9_51.pro_client_indicator.size = 2

-- Parse: Pro Client Indicator
nse_nsefo_orderentry_nnf_v9_51.pro_client_indicator.parse = TvbRange.int

-- Display: Pro Client Indicator
nse_nsefo_orderentry_nnf_v9_51.pro_client_indicator.display = function(value)
  return "Pro Client Indicator: "..value
end

-- Dissect: Pro Client Indicator
nse_nsefo_orderentry_nnf_v9_51.pro_client_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.pro_client_indicator.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.pro_client_indicator.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.pro_client_indicator.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.pro_client_indicator, range, value, display)

  return offset + length, value
end

-- Re Admission Date
nse_nsefo_orderentry_nnf_v9_51.re_admission_date = {}

-- Size: Re Admission Date
nse_nsefo_orderentry_nnf_v9_51.re_admission_date.size = 4

-- Parse: Re Admission Date
nse_nsefo_orderentry_nnf_v9_51.re_admission_date.parse = TvbRange.int

-- Dissect: Re Admission Date
nse_nsefo_orderentry_nnf_v9_51.re_admission_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.re_admission_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.re_admission_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.re_admission_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.re_admission_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Re Admission Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Reason Code
nse_nsefo_orderentry_nnf_v9_51.reason_code = {}

-- Size: Reason Code
nse_nsefo_orderentry_nnf_v9_51.reason_code.size = 2

-- Parse: Reason Code
nse_nsefo_orderentry_nnf_v9_51.reason_code.parse = TvbRange.int

-- Display: Reason Code
nse_nsefo_orderentry_nnf_v9_51.reason_code.display = function(value)
  if value == 2 then
    return "Reason Code: Exercise (2)"
  end
  if value == 3 then
    return "Reason Code: Position Liquidation (3)"
  end
  if value == 5 then
    return "Reason Code: Security (5)"
  end
  if value == 6 then
    return "Reason Code: Broker (6)"
  end
  if value == 7 then
    return "Reason Code: Branch (7)"
  end
  if value == 8 then
    return "Reason Code: User (8)"
  end
  if value == 9 then
    return "Reason Code: Participant (9)"
  end
  if value == 10 then
    return "Reason Code: Counter Party (10)"
  end
  if value == 11 then
    return "Reason Code: Order Number (11)"
  end
  if value == 12 then
    return "Reason Code: Market Status (12)"
  end
  if value == 15 then
    return "Reason Code: Auction Number (15)"
  end
  if value == 16 then
    return "Reason Code: Order Type (16)"
  end
  if value == 17 then
    return "Reason Code: Price Freeze (17)"
  end
  if value == 18 then
    return "Reason Code: Quantity Freeze (18)"
  end
  if value == 20 then
    return "Reason Code: Contract (20)"
  end
  if value == 30 then
    return "Reason Code: Exercise Mode Mismatch (30)"
  end
  if value == 0 then
    return "Reason Code: No Value"
  end

  return "Reason Code: Unknown("..value..")"
end

-- Dissect: Reason Code
nse_nsefo_orderentry_nnf_v9_51.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reason_code.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reason_code.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.reason_code.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reason_code, range, value, display)

  return offset + length, value
end

-- Reason Code 1
nse_nsefo_orderentry_nnf_v9_51.reason_code_1 = {}

-- Size: Reason Code 1
nse_nsefo_orderentry_nnf_v9_51.reason_code_1.size = 2

-- Parse: Reason Code 1
nse_nsefo_orderentry_nnf_v9_51.reason_code_1.parse = TvbRange.int

-- Display: Reason Code 1
nse_nsefo_orderentry_nnf_v9_51.reason_code_1.display = function(value)
  return "Reason Code 1: "..value
end

-- Dissect: Reason Code 1
nse_nsefo_orderentry_nnf_v9_51.reason_code_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reason_code_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reason_code_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.reason_code_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reason_code_1, range, value, display)

  return offset + length, value
end

-- Record Date
nse_nsefo_orderentry_nnf_v9_51.record_date = {}

-- Size: Record Date
nse_nsefo_orderentry_nnf_v9_51.record_date.size = 4

-- Parse: Record Date
nse_nsefo_orderentry_nnf_v9_51.record_date.parse = TvbRange.int

-- Dissect: Record Date
nse_nsefo_orderentry_nnf_v9_51.record_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.record_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.record_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.record_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.record_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Record Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Reference
nse_nsefo_orderentry_nnf_v9_51.reference = {}

-- Size: Reference
nse_nsefo_orderentry_nnf_v9_51.reference.size = 4

-- Display: Reference
nse_nsefo_orderentry_nnf_v9_51.reference.display = function(value)
  return "Reference: "..value
end

-- Dissect: Reference
nse_nsefo_orderentry_nnf_v9_51.reference.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.reference.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference, range, value, display)

  return offset + length, value
end

-- Reference Price Amount
nse_nsefo_orderentry_nnf_v9_51.reference_price_amount = {}

-- Size: Reference Price Amount
nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.size = 4

-- Parse: Reference Price Amount
nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.parse = TvbRange.le_int

-- Display: Reference Price Amount
nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.display = function(value)
  return "Reference Price Amount: "..value
end

-- Translate: Reference Price Amount
nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.translate = function(raw)
  return raw/100
end

-- Dissect: Reference Price Amount
nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_amount, range, value, display)

  return offset + length, value
end

-- Reference Price Ca Level
nse_nsefo_orderentry_nnf_v9_51.reference_price_ca_level = {}

-- Size: Reference Price Ca Level
nse_nsefo_orderentry_nnf_v9_51.reference_price_ca_level.size = 2

-- Parse: Reference Price Ca Level
nse_nsefo_orderentry_nnf_v9_51.reference_price_ca_level.parse = TvbRange.le_int

-- Display: Reference Price Ca Level
nse_nsefo_orderentry_nnf_v9_51.reference_price_ca_level.display = function(value)
  return "Reference Price Ca Level: "..value
end

-- Dissect: Reference Price Ca Level
nse_nsefo_orderentry_nnf_v9_51.reference_price_ca_level.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference_price_ca_level.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reference_price_ca_level.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_ca_level.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_ca_level, range, value, display)

  return offset + length, value
end

-- Reference Price Expiry Date
nse_nsefo_orderentry_nnf_v9_51.reference_price_expiry_date = {}

-- Size: Reference Price Expiry Date
nse_nsefo_orderentry_nnf_v9_51.reference_price_expiry_date.size = 4

-- Parse: Reference Price Expiry Date
nse_nsefo_orderentry_nnf_v9_51.reference_price_expiry_date.parse = TvbRange.le_int

-- Dissect: Reference Price Expiry Date
nse_nsefo_orderentry_nnf_v9_51.reference_price_expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference_price_expiry_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reference_price_expiry_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_expiry_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_expiry_date_utc end

  local seconds = value + 315532800
  local nanos = 0
  parent:add(field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- Reference Price Instrument Name
nse_nsefo_orderentry_nnf_v9_51.reference_price_instrument_name = {}

-- Size: Reference Price Instrument Name
nse_nsefo_orderentry_nnf_v9_51.reference_price_instrument_name.size = 6

-- Display: Reference Price Instrument Name
nse_nsefo_orderentry_nnf_v9_51.reference_price_instrument_name.display = function(value)
  return "Reference Price Instrument Name: "..value
end

-- Dissect: Reference Price Instrument Name
nse_nsefo_orderentry_nnf_v9_51.reference_price_instrument_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference_price_instrument_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_instrument_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_instrument_name, range, value, display)

  return offset + length, value
end

-- Reference Price Option Type
nse_nsefo_orderentry_nnf_v9_51.reference_price_option_type = {}

-- Size: Reference Price Option Type
nse_nsefo_orderentry_nnf_v9_51.reference_price_option_type.size = 2

-- Display: Reference Price Option Type
nse_nsefo_orderentry_nnf_v9_51.reference_price_option_type.display = function(value)
  return "Reference Price Option Type: "..value
end

-- Dissect: Reference Price Option Type
nse_nsefo_orderentry_nnf_v9_51.reference_price_option_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference_price_option_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_option_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_option_type, range, value, display)

  return offset + length, value
end

-- Reference Price Records
nse_nsefo_orderentry_nnf_v9_51.reference_price_records = {}

-- Size: Reference Price Records
nse_nsefo_orderentry_nnf_v9_51.reference_price_records.size = 2

-- Parse: Reference Price Records
nse_nsefo_orderentry_nnf_v9_51.reference_price_records.parse = TvbRange.le_int

-- Display: Reference Price Records
nse_nsefo_orderentry_nnf_v9_51.reference_price_records.display = function(value)
  return "Reference Price Records: "..value
end

-- Dissect: Reference Price Records
nse_nsefo_orderentry_nnf_v9_51.reference_price_records.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference_price_records.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reference_price_records.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_records.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_records, range, value, display)

  return offset + length, value
end

-- Reference Price Series
nse_nsefo_orderentry_nnf_v9_51.reference_price_series = {}

-- Size: Reference Price Series
nse_nsefo_orderentry_nnf_v9_51.reference_price_series.size = 2

-- Display: Reference Price Series
nse_nsefo_orderentry_nnf_v9_51.reference_price_series.display = function(value)
  return "Reference Price Series: "..value
end

-- Dissect: Reference Price Series
nse_nsefo_orderentry_nnf_v9_51.reference_price_series.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference_price_series.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_series.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_series, range, value, display)

  return offset + length, value
end

-- Reference Price Strike Price
nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price = {}

-- Size: Reference Price Strike Price
nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.size = 4

-- Parse: Reference Price Strike Price
nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.parse = TvbRange.le_int

-- Display: Reference Price Strike Price
nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.display = function(raw, value)
  -- Check null sentinel value
  if raw == -1 then
    return "Reference Price Strike Price: No Value"
  end

  return "Reference Price Strike Price: "..value
end

-- Translate: Reference Price Strike Price
nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.translate = function(raw)
  -- Check null sentinel value
  if raw == -1 then
    return 0/0
  end

  return raw/100
end

-- Dissect: Reference Price Strike Price
nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.display(raw, value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_strike_price, range, value, display)

  return offset + length, value
end

-- Reference Price Symbol
nse_nsefo_orderentry_nnf_v9_51.reference_price_symbol = {}

-- Size: Reference Price Symbol
nse_nsefo_orderentry_nnf_v9_51.reference_price_symbol.size = 10

-- Display: Reference Price Symbol
nse_nsefo_orderentry_nnf_v9_51.reference_price_symbol.display = function(value)
  return "Reference Price Symbol: "..value
end

-- Dissect: Reference Price Symbol
nse_nsefo_orderentry_nnf_v9_51.reference_price_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference_price_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_symbol.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_symbol, range, value, display)

  return offset + length, value
end

-- Reference Price Token
nse_nsefo_orderentry_nnf_v9_51.reference_price_token = {}

-- Size: Reference Price Token
nse_nsefo_orderentry_nnf_v9_51.reference_price_token.size = 4

-- Parse: Reference Price Token
nse_nsefo_orderentry_nnf_v9_51.reference_price_token.parse = TvbRange.le_int

-- Display: Reference Price Token
nse_nsefo_orderentry_nnf_v9_51.reference_price_token.display = function(value)
  return "Reference Price Token: "..value
end

-- Dissect: Reference Price Token
nse_nsefo_orderentry_nnf_v9_51.reference_price_token.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reference_price_token.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reference_price_token.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_token.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_token, range, value, display)

  return offset + length, value
end

-- Remaining Volume
nse_nsefo_orderentry_nnf_v9_51.remaining_volume = {}

-- Size: Remaining Volume
nse_nsefo_orderentry_nnf_v9_51.remaining_volume.size = 4

-- Parse: Remaining Volume
nse_nsefo_orderentry_nnf_v9_51.remaining_volume.parse = TvbRange.int

-- Display: Remaining Volume
nse_nsefo_orderentry_nnf_v9_51.remaining_volume.display = function(value)
  return "Remaining Volume: "..value
end

-- Dissect: Remaining Volume
nse_nsefo_orderentry_nnf_v9_51.remaining_volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.remaining_volume.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.remaining_volume.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.remaining_volume.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.remaining_volume, range, value, display)

  return offset + length, value
end

-- Remark
nse_nsefo_orderentry_nnf_v9_51.remark = {}

-- Size: Remark
nse_nsefo_orderentry_nnf_v9_51.remark.size = 25

-- Display: Remark
nse_nsefo_orderentry_nnf_v9_51.remark.display = function(value)
  return "Remark: "..value
end

-- Dissect: Remark
nse_nsefo_orderentry_nnf_v9_51.remark.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.remark.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.remark.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.remark, range, value, display)

  return offset + length, value
end

-- Report Date
nse_nsefo_orderentry_nnf_v9_51.report_date = {}

-- Size: Report Date
nse_nsefo_orderentry_nnf_v9_51.report_date.size = 4

-- Parse: Report Date
nse_nsefo_orderentry_nnf_v9_51.report_date.parse = TvbRange.int

-- Dissect: Report Date
nse_nsefo_orderentry_nnf_v9_51.report_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.report_date.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.report_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.report_date
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.report_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, 0))
    item:set_text("Report Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, 0))

  return offset + length, value
end

-- Request For Open Orders
nse_nsefo_orderentry_nnf_v9_51.request_for_open_orders = {}

-- Size: Request For Open Orders
nse_nsefo_orderentry_nnf_v9_51.request_for_open_orders.size = 1

-- Parse: Request For Open Orders
nse_nsefo_orderentry_nnf_v9_51.request_for_open_orders.parse = TvbRange.string

-- Display: Request For Open Orders
nse_nsefo_orderentry_nnf_v9_51.request_for_open_orders.display = function(value)
  return "Request For Open Orders: "..value
end

-- Dissect: Request For Open Orders
nse_nsefo_orderentry_nnf_v9_51.request_for_open_orders.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.request_for_open_orders.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.request_for_open_orders.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.request_for_open_orders.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.request_for_open_orders, range, value, display)

  return offset + length, value
end

-- Requested By
nse_nsefo_orderentry_nnf_v9_51.requested_by = {}

-- Size: Requested By
nse_nsefo_orderentry_nnf_v9_51.requested_by.size = 1

-- Parse: Requested By
nse_nsefo_orderentry_nnf_v9_51.requested_by.parse = TvbRange.string

-- Display: Requested By
nse_nsefo_orderentry_nnf_v9_51.requested_by.display = function(value)
  return "Requested By: "..value
end

-- Dissect: Requested By
nse_nsefo_orderentry_nnf_v9_51.requested_by.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.requested_by.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.requested_by.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.requested_by.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.requested_by, range, value, display)

  return offset + length, value
end

-- Reserved 1
nse_nsefo_orderentry_nnf_v9_51.reserved_1 = {}

-- Size: Reserved 1
nse_nsefo_orderentry_nnf_v9_51.reserved_1.size = 1

-- Parse: Reserved 1
nse_nsefo_orderentry_nnf_v9_51.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nse_nsefo_orderentry_nnf_v9_51.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 10
nse_nsefo_orderentry_nnf_v9_51.reserved_10 = {}

-- Size: Reserved 10
nse_nsefo_orderentry_nnf_v9_51.reserved_10.size = 10

-- Parse: Reserved 10
nse_nsefo_orderentry_nnf_v9_51.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
nse_nsefo_orderentry_nnf_v9_51.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
nse_nsefo_orderentry_nnf_v9_51.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_10.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_10.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_10.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 14
nse_nsefo_orderentry_nnf_v9_51.reserved_14 = {}

-- Size: Reserved 14
nse_nsefo_orderentry_nnf_v9_51.reserved_14.size = 14

-- Parse: Reserved 14
nse_nsefo_orderentry_nnf_v9_51.reserved_14.parse = TvbRange.bytes

-- Display: Reserved 14
nse_nsefo_orderentry_nnf_v9_51.reserved_14.display = function(value)
  return "Reserved 14: "..value
end

-- Dissect: Reserved 14
nse_nsefo_orderentry_nnf_v9_51.reserved_14.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_14.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_14.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_14.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_14, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 145
nse_nsefo_orderentry_nnf_v9_51.reserved_145 = {}

-- Size: Reserved 145
nse_nsefo_orderentry_nnf_v9_51.reserved_145.size = 145

-- Parse: Reserved 145
nse_nsefo_orderentry_nnf_v9_51.reserved_145.parse = TvbRange.bytes

-- Display: Reserved 145
nse_nsefo_orderentry_nnf_v9_51.reserved_145.display = function(value)
  return "Reserved 145: "..value
end

-- Dissect: Reserved 145
nse_nsefo_orderentry_nnf_v9_51.reserved_145.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_145.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_145.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_145.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_145, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 16
nse_nsefo_orderentry_nnf_v9_51.reserved_16 = {}

-- Size: Reserved 16
nse_nsefo_orderentry_nnf_v9_51.reserved_16.size = 16

-- Parse: Reserved 16
nse_nsefo_orderentry_nnf_v9_51.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
nse_nsefo_orderentry_nnf_v9_51.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
nse_nsefo_orderentry_nnf_v9_51.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_16.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_16.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_16.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 2
nse_nsefo_orderentry_nnf_v9_51.reserved_2 = {}

-- Size: Reserved 2
nse_nsefo_orderentry_nnf_v9_51.reserved_2.size = 2

-- Parse: Reserved 2
nse_nsefo_orderentry_nnf_v9_51.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nse_nsefo_orderentry_nnf_v9_51.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nse_nsefo_orderentry_nnf_v9_51.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_2.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 200
nse_nsefo_orderentry_nnf_v9_51.reserved_200 = {}

-- Size: Reserved 200
nse_nsefo_orderentry_nnf_v9_51.reserved_200.size = 200

-- Parse: Reserved 200
nse_nsefo_orderentry_nnf_v9_51.reserved_200.parse = TvbRange.bytes

-- Display: Reserved 200
nse_nsefo_orderentry_nnf_v9_51.reserved_200.display = function(value)
  return "Reserved 200: "..value
end

-- Dissect: Reserved 200
nse_nsefo_orderentry_nnf_v9_51.reserved_200.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_200.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_200.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_200.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_200, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 24
nse_nsefo_orderentry_nnf_v9_51.reserved_24 = {}

-- Size: Reserved 24
nse_nsefo_orderentry_nnf_v9_51.reserved_24.size = 24

-- Parse: Reserved 24
nse_nsefo_orderentry_nnf_v9_51.reserved_24.parse = TvbRange.bytes

-- Display: Reserved 24
nse_nsefo_orderentry_nnf_v9_51.reserved_24.display = function(value)
  return "Reserved 24: "..value
end

-- Dissect: Reserved 24
nse_nsefo_orderentry_nnf_v9_51.reserved_24.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_24.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_24.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_24.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_24, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 25
nse_nsefo_orderentry_nnf_v9_51.reserved_25 = {}

-- Size: Reserved 25
nse_nsefo_orderentry_nnf_v9_51.reserved_25.size = 25

-- Parse: Reserved 25
nse_nsefo_orderentry_nnf_v9_51.reserved_25.parse = TvbRange.bytes

-- Display: Reserved 25
nse_nsefo_orderentry_nnf_v9_51.reserved_25.display = function(value)
  return "Reserved 25: "..value
end

-- Dissect: Reserved 25
nse_nsefo_orderentry_nnf_v9_51.reserved_25.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_25.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_25.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_25.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_25, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 26
nse_nsefo_orderentry_nnf_v9_51.reserved_26 = {}

-- Size: Reserved 26
nse_nsefo_orderentry_nnf_v9_51.reserved_26.size = 26

-- Parse: Reserved 26
nse_nsefo_orderentry_nnf_v9_51.reserved_26.parse = TvbRange.bytes

-- Display: Reserved 26
nse_nsefo_orderentry_nnf_v9_51.reserved_26.display = function(value)
  return "Reserved 26: "..value
end

-- Dissect: Reserved 26
nse_nsefo_orderentry_nnf_v9_51.reserved_26.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_26.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_26.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_26.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_26, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 32
nse_nsefo_orderentry_nnf_v9_51.reserved_32 = {}

-- Size: Reserved 32
nse_nsefo_orderentry_nnf_v9_51.reserved_32.size = 32

-- Parse: Reserved 32
nse_nsefo_orderentry_nnf_v9_51.reserved_32.parse = TvbRange.bytes

-- Display: Reserved 32
nse_nsefo_orderentry_nnf_v9_51.reserved_32.display = function(value)
  return "Reserved 32: "..value
end

-- Dissect: Reserved 32
nse_nsefo_orderentry_nnf_v9_51.reserved_32.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_32.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_32.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_32.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_32, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 36
nse_nsefo_orderentry_nnf_v9_51.reserved_36 = {}

-- Size: Reserved 36
nse_nsefo_orderentry_nnf_v9_51.reserved_36.size = 36

-- Parse: Reserved 36
nse_nsefo_orderentry_nnf_v9_51.reserved_36.parse = TvbRange.bytes

-- Display: Reserved 36
nse_nsefo_orderentry_nnf_v9_51.reserved_36.display = function(value)
  return "Reserved 36: "..value
end

-- Dissect: Reserved 36
nse_nsefo_orderentry_nnf_v9_51.reserved_36.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_36.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_36.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_36.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_36, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 4
nse_nsefo_orderentry_nnf_v9_51.reserved_4 = {}

-- Size: Reserved 4
nse_nsefo_orderentry_nnf_v9_51.reserved_4.size = 4

-- Parse: Reserved 4
nse_nsefo_orderentry_nnf_v9_51.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nse_nsefo_orderentry_nnf_v9_51.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nse_nsefo_orderentry_nnf_v9_51.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_4.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_4.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_4.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 5
nse_nsefo_orderentry_nnf_v9_51.reserved_5 = {}

-- Size: Reserved 5
nse_nsefo_orderentry_nnf_v9_51.reserved_5.size = 5

-- Parse: Reserved 5
nse_nsefo_orderentry_nnf_v9_51.reserved_5.parse = TvbRange.bytes

-- Display: Reserved 5
nse_nsefo_orderentry_nnf_v9_51.reserved_5.display = function(value)
  return "Reserved 5: "..value
end

-- Dissect: Reserved 5
nse_nsefo_orderentry_nnf_v9_51.reserved_5.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_5.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_5.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_5.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_5, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 52
nse_nsefo_orderentry_nnf_v9_51.reserved_52 = {}

-- Size: Reserved 52
nse_nsefo_orderentry_nnf_v9_51.reserved_52.size = 52

-- Parse: Reserved 52
nse_nsefo_orderentry_nnf_v9_51.reserved_52.parse = TvbRange.bytes

-- Display: Reserved 52
nse_nsefo_orderentry_nnf_v9_51.reserved_52.display = function(value)
  return "Reserved 52: "..value
end

-- Dissect: Reserved 52
nse_nsefo_orderentry_nnf_v9_51.reserved_52.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_52.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_52.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_52.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_52, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 60
nse_nsefo_orderentry_nnf_v9_51.reserved_60 = {}

-- Size: Reserved 60
nse_nsefo_orderentry_nnf_v9_51.reserved_60.size = 60

-- Parse: Reserved 60
nse_nsefo_orderentry_nnf_v9_51.reserved_60.parse = TvbRange.bytes

-- Display: Reserved 60
nse_nsefo_orderentry_nnf_v9_51.reserved_60.display = function(value)
  return "Reserved 60: "..value
end

-- Dissect: Reserved 60
nse_nsefo_orderentry_nnf_v9_51.reserved_60.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_60.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_60.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_60.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_60, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 7
nse_nsefo_orderentry_nnf_v9_51.reserved_7 = {}

-- Size: Reserved 7
nse_nsefo_orderentry_nnf_v9_51.reserved_7.size = 7

-- Parse: Reserved 7
nse_nsefo_orderentry_nnf_v9_51.reserved_7.parse = TvbRange.bytes

-- Display: Reserved 7
nse_nsefo_orderentry_nnf_v9_51.reserved_7.display = function(value)
  return "Reserved 7: "..value
end

-- Dissect: Reserved 7
nse_nsefo_orderentry_nnf_v9_51.reserved_7.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_7.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_7.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_7.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_7, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 70
nse_nsefo_orderentry_nnf_v9_51.reserved_70 = {}

-- Size: Reserved 70
nse_nsefo_orderentry_nnf_v9_51.reserved_70.size = 70

-- Parse: Reserved 70
nse_nsefo_orderentry_nnf_v9_51.reserved_70.parse = TvbRange.bytes

-- Display: Reserved 70
nse_nsefo_orderentry_nnf_v9_51.reserved_70.display = function(value)
  return "Reserved 70: "..value
end

-- Dissect: Reserved 70
nse_nsefo_orderentry_nnf_v9_51.reserved_70.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_70.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_70.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_70.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_70, range, range:raw(), display)

  return offset + length, value
end

-- Reserved 8
nse_nsefo_orderentry_nnf_v9_51.reserved_8 = {}

-- Size: Reserved 8
nse_nsefo_orderentry_nnf_v9_51.reserved_8.size = 8

-- Parse: Reserved 8
nse_nsefo_orderentry_nnf_v9_51.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
nse_nsefo_orderentry_nnf_v9_51.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
nse_nsefo_orderentry_nnf_v9_51.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.reserved_8.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.reserved_8.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.reserved_8.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- Response Order Number
nse_nsefo_orderentry_nnf_v9_51.response_order_number = {}

-- Size: Response Order Number
nse_nsefo_orderentry_nnf_v9_51.response_order_number.size = 8

-- Parse: Response Order Number
nse_nsefo_orderentry_nnf_v9_51.response_order_number.parse = TvbRange.float

-- Display: Response Order Number
nse_nsefo_orderentry_nnf_v9_51.response_order_number.display = function(value)
  return "Response Order Number: "..string.format("%.0f", value)
end

-- Dissect: Response Order Number
nse_nsefo_orderentry_nnf_v9_51.response_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.response_order_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.response_order_number.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.response_order_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.response_order_number, range, value, display)

  return offset + length, value
end

-- Returned Request Payload
nse_nsefo_orderentry_nnf_v9_51.returned_request_payload = {}

-- Display: Returned Request Payload
nse_nsefo_orderentry_nnf_v9_51.returned_request_payload.display = function(value)
  return "Returned Request Payload: "..value
end

-- Dissect runtime sized field: Returned Request Payload
nse_nsefo_orderentry_nnf_v9_51.returned_request_payload.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.returned_request_payload.display(value, packet, parent, size)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.returned_request_payload, range, range:raw(), display)

  return offset + size, value
end

-- Risk Free Interest Rate
nse_nsefo_orderentry_nnf_v9_51.risk_free_interest_rate = {}

-- Size: Risk Free Interest Rate
nse_nsefo_orderentry_nnf_v9_51.risk_free_interest_rate.size = 4

-- Parse: Risk Free Interest Rate
nse_nsefo_orderentry_nnf_v9_51.risk_free_interest_rate.parse = TvbRange.int

-- Display: Risk Free Interest Rate
nse_nsefo_orderentry_nnf_v9_51.risk_free_interest_rate.display = function(value)
  return "Risk Free Interest Rate: "..value
end

-- Dissect: Risk Free Interest Rate
nse_nsefo_orderentry_nnf_v9_51.risk_free_interest_rate.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.risk_free_interest_rate.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.risk_free_interest_rate.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.risk_free_interest_rate.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.risk_free_interest_rate, range, value, display)

  return offset + length, value
end

-- Second Reserved 1
nse_nsefo_orderentry_nnf_v9_51.second_reserved_1 = {}

-- Size: Second Reserved 1
nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.size = 1

-- Parse: Second Reserved 1
nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- Second Reserved 16
nse_nsefo_orderentry_nnf_v9_51.second_reserved_16 = {}

-- Size: Second Reserved 16
nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.size = 16

-- Parse: Second Reserved 16
nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.parse = TvbRange.bytes

-- Display: Second Reserved 16
nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.display = function(value)
  return "Second Reserved 16: "..value
end

-- Dissect: Second Reserved 16
nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.second_reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- Second Reserved 2
nse_nsefo_orderentry_nnf_v9_51.second_reserved_2 = {}

-- Size: Second Reserved 2
nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.size = 2

-- Parse: Second Reserved 2
nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.parse = TvbRange.bytes

-- Display: Second Reserved 2
nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.display = function(value)
  return "Second Reserved 2: "..value
end

-- Dissect: Second Reserved 2
nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.second_reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- Second Reserved 8
nse_nsefo_orderentry_nnf_v9_51.second_reserved_8 = {}

-- Size: Second Reserved 8
nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.size = 8

-- Parse: Second Reserved 8
nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- Sector Name
nse_nsefo_orderentry_nnf_v9_51.sector_name = {}

-- Size: Sector Name
nse_nsefo_orderentry_nnf_v9_51.sector_name.size = 15

-- Display: Sector Name
nse_nsefo_orderentry_nnf_v9_51.sector_name.display = function(value)
  return "Sector Name: "..value
end

-- Dissect: Sector Name
nse_nsefo_orderentry_nnf_v9_51.sector_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.sector_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.sector_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sector_name, range, value, display)

  return offset + length, value
end

-- Security Name
nse_nsefo_orderentry_nnf_v9_51.security_name = {}

-- Size: Security Name
nse_nsefo_orderentry_nnf_v9_51.security_name.size = 25

-- Display: Security Name
nse_nsefo_orderentry_nnf_v9_51.security_name.display = function(value)
  return "Security Name: "..value
end

-- Dissect: Security Name
nse_nsefo_orderentry_nnf_v9_51.security_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.security_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.security_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.security_name, range, value, display)

  return offset + length, value
end

-- Sell Account Number
nse_nsefo_orderentry_nnf_v9_51.sell_account_number = {}

-- Size: Sell Account Number
nse_nsefo_orderentry_nnf_v9_51.sell_account_number.size = 10

-- Display: Sell Account Number
nse_nsefo_orderentry_nnf_v9_51.sell_account_number.display = function(value)
  return "Sell Account Number: "..value
end

-- Dissect: Sell Account Number
nse_nsefo_orderentry_nnf_v9_51.sell_account_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.sell_account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.sell_account_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sell_account_number, range, value, display)

  return offset + length, value
end

-- Sell Broker Id
nse_nsefo_orderentry_nnf_v9_51.sell_broker_id = {}

-- Size: Sell Broker Id
nse_nsefo_orderentry_nnf_v9_51.sell_broker_id.size = 5

-- Display: Sell Broker Id
nse_nsefo_orderentry_nnf_v9_51.sell_broker_id.display = function(value)
  return "Sell Broker Id: "..value
end

-- Dissect: Sell Broker Id
nse_nsefo_orderentry_nnf_v9_51.sell_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.sell_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.sell_broker_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sell_broker_id, range, value, display)

  return offset + length, value
end

-- Sell Open Close
nse_nsefo_orderentry_nnf_v9_51.sell_open_close = {}

-- Size: Sell Open Close
nse_nsefo_orderentry_nnf_v9_51.sell_open_close.size = 1

-- Parse: Sell Open Close
nse_nsefo_orderentry_nnf_v9_51.sell_open_close.parse = TvbRange.string

-- Display: Sell Open Close
nse_nsefo_orderentry_nnf_v9_51.sell_open_close.display = function(value)
  return "Sell Open Close: "..value
end

-- Dissect: Sell Open Close
nse_nsefo_orderentry_nnf_v9_51.sell_open_close.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.sell_open_close.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.sell_open_close.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.sell_open_close.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sell_open_close, range, value, display)

  return offset + length, value
end

-- Sell Pan
nse_nsefo_orderentry_nnf_v9_51.sell_pan = {}

-- Size: Sell Pan
nse_nsefo_orderentry_nnf_v9_51.sell_pan.size = 10

-- Display: Sell Pan
nse_nsefo_orderentry_nnf_v9_51.sell_pan.display = function(value)
  return "Sell Pan: "..value
end

-- Dissect: Sell Pan
nse_nsefo_orderentry_nnf_v9_51.sell_pan.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.sell_pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.sell_pan.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sell_pan, range, value, display)

  return offset + length, value
end

-- Sequence Number
nse_nsefo_orderentry_nnf_v9_51.sequence_number = {}

-- Size: Sequence Number
nse_nsefo_orderentry_nnf_v9_51.sequence_number.size = 8

-- Parse: Sequence Number
nse_nsefo_orderentry_nnf_v9_51.sequence_number.parse = TvbRange.float

-- Display: Sequence Number
nse_nsefo_orderentry_nnf_v9_51.sequence_number.display = function(value)
  return "Sequence Number: "..string.format("%.0f", value)
end

-- Dissect: Sequence Number
nse_nsefo_orderentry_nnf_v9_51.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.sequence_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.sequence_number.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.sequence_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- Series
nse_nsefo_orderentry_nnf_v9_51.series = {}

-- Size: Series
nse_nsefo_orderentry_nnf_v9_51.series.size = 2

-- Display: Series
nse_nsefo_orderentry_nnf_v9_51.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
nse_nsefo_orderentry_nnf_v9_51.series.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.series.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.series.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.series, range, value, display)

  return offset + length, value
end

-- Session Key
nse_nsefo_orderentry_nnf_v9_51.session_key = {}

-- Size: Session Key
nse_nsefo_orderentry_nnf_v9_51.session_key.size = 8

-- Display: Session Key
nse_nsefo_orderentry_nnf_v9_51.session_key.display = function(value)
  return "Session Key: "..value
end

-- Dissect: Session Key
nse_nsefo_orderentry_nnf_v9_51.session_key.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.session_key.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.session_key.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.session_key, range, value, display)

  return offset + length, value
end

-- Settlement Period
nse_nsefo_orderentry_nnf_v9_51.settlement_period = {}

-- Size: Settlement Period
nse_nsefo_orderentry_nnf_v9_51.settlement_period.size = 2

-- Parse: Settlement Period
nse_nsefo_orderentry_nnf_v9_51.settlement_period.parse = TvbRange.int

-- Display: Settlement Period
nse_nsefo_orderentry_nnf_v9_51.settlement_period.display = function(value)
  return "Settlement Period: "..value
end

-- Dissect: Settlement Period
nse_nsefo_orderentry_nnf_v9_51.settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.settlement_period.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.settlement_period.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.settlement_period.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.settlement_period, range, value, display)

  return offset + length, value
end

-- Settlement Period 1
nse_nsefo_orderentry_nnf_v9_51.settlement_period_1 = {}

-- Size: Settlement Period 1
nse_nsefo_orderentry_nnf_v9_51.settlement_period_1.size = 2

-- Parse: Settlement Period 1
nse_nsefo_orderentry_nnf_v9_51.settlement_period_1.parse = TvbRange.int

-- Display: Settlement Period 1
nse_nsefo_orderentry_nnf_v9_51.settlement_period_1.display = function(value)
  return "Settlement Period 1: "..value
end

-- Dissect: Settlement Period 1
nse_nsefo_orderentry_nnf_v9_51.settlement_period_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.settlement_period_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.settlement_period_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.settlement_period_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.settlement_period_1, range, value, display)

  return offset + length, value
end

-- Settlor
nse_nsefo_orderentry_nnf_v9_51.settlor = {}

-- Size: Settlor
nse_nsefo_orderentry_nnf_v9_51.settlor.size = 12

-- Display: Settlor
nse_nsefo_orderentry_nnf_v9_51.settlor.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settlor: No Value"
  end

  return "Settlor: "..value
end

-- Dissect: Settlor
nse_nsefo_orderentry_nnf_v9_51.settlor.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.settlor.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.settlor.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Settlor: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.settlor, range, value, display)

  return offset + length, value
end

-- Settlor 1
nse_nsefo_orderentry_nnf_v9_51.settlor_1 = {}

-- Size: Settlor 1
nse_nsefo_orderentry_nnf_v9_51.settlor_1.size = 12

-- Display: Settlor 1
nse_nsefo_orderentry_nnf_v9_51.settlor_1.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Settlor 1: No Value"
  end

  return "Settlor 1: "..value
end

-- Dissect: Settlor 1
nse_nsefo_orderentry_nnf_v9_51.settlor_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.settlor_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.settlor_1.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Settlor 1: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.settlor_1, range, value, display)

  return offset + length, value
end

-- Show Index
nse_nsefo_orderentry_nnf_v9_51.show_index = {}

-- Size: Show Index
nse_nsefo_orderentry_nnf_v9_51.show_index.size = 1

-- Display: Show Index
nse_nsefo_orderentry_nnf_v9_51.show_index.display = function(value)
  -- Check if field has value
  if value == nil or value == 0 or value == " " then
    return "Show Index: No Value"
  end

  return "Show Index: "..value
end

-- Dissect: Show Index
nse_nsefo_orderentry_nnf_v9_51.show_index.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.show_index.size
  local range = buffer(offset, length)

  -- parse as byte
  local value = range:uint()

  -- check if value is non zero
  if value ~= 0 then
    value = range:string()
  end

  local display = nse_nsefo_orderentry_nnf_v9_51.show_index.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Show Index: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.show_index, range, value, display)

  return offset + length, value
end

-- Sixth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1 = {}

-- Size: Sixth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1.size = 1

-- Parse: Sixth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1.parse = TvbRange.bytes

-- Display: Sixth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1.display = function(value)
  return "Sixth Reserved 1: "..value
end

-- Dissect: Sixth Reserved 1
nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sixth_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- Snap Quote Time
nse_nsefo_orderentry_nnf_v9_51.snap_quote_time = {}

-- Size: Snap Quote Time
nse_nsefo_orderentry_nnf_v9_51.snap_quote_time.size = 2

-- Parse: Snap Quote Time
nse_nsefo_orderentry_nnf_v9_51.snap_quote_time.parse = TvbRange.int

-- Display: Snap Quote Time
nse_nsefo_orderentry_nnf_v9_51.snap_quote_time.display = function(value)
  return "Snap Quote Time: "..value
end

-- Dissect: Snap Quote Time
nse_nsefo_orderentry_nnf_v9_51.snap_quote_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.snap_quote_time.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.snap_quote_time.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.snap_quote_time.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.snap_quote_time, range, value, display)

  return offset + length, value
end

-- Solicitor Period
nse_nsefo_orderentry_nnf_v9_51.solicitor_period = {}

-- Size: Solicitor Period
nse_nsefo_orderentry_nnf_v9_51.solicitor_period.size = 2

-- Parse: Solicitor Period
nse_nsefo_orderentry_nnf_v9_51.solicitor_period.parse = TvbRange.int

-- Display: Solicitor Period
nse_nsefo_orderentry_nnf_v9_51.solicitor_period.display = function(value)
  return "Solicitor Period: "..value
end

-- Dissect: Solicitor Period
nse_nsefo_orderentry_nnf_v9_51.solicitor_period.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.solicitor_period.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.solicitor_period.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.solicitor_period.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.solicitor_period, range, value, display)

  return offset + length, value
end

-- Solicitor Period 1
nse_nsefo_orderentry_nnf_v9_51.solicitor_period_1 = {}

-- Size: Solicitor Period 1
nse_nsefo_orderentry_nnf_v9_51.solicitor_period_1.size = 2

-- Parse: Solicitor Period 1
nse_nsefo_orderentry_nnf_v9_51.solicitor_period_1.parse = TvbRange.int

-- Display: Solicitor Period 1
nse_nsefo_orderentry_nnf_v9_51.solicitor_period_1.display = function(value)
  return "Solicitor Period 1: "..value
end

-- Dissect: Solicitor Period 1
nse_nsefo_orderentry_nnf_v9_51.solicitor_period_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.solicitor_period_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.solicitor_period_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.solicitor_period_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.solicitor_period_1, range, value, display)

  return offset + length, value
end

-- Spd Ord Qty Buff
nse_nsefo_orderentry_nnf_v9_51.spd_ord_qty_buff = {}

-- Size: Spd Ord Qty Buff
nse_nsefo_orderentry_nnf_v9_51.spd_ord_qty_buff.size = 8

-- Parse: Spd Ord Qty Buff
nse_nsefo_orderentry_nnf_v9_51.spd_ord_qty_buff.parse = TvbRange.float

-- Display: Spd Ord Qty Buff
nse_nsefo_orderentry_nnf_v9_51.spd_ord_qty_buff.display = function(value)
  return "Spd Ord Qty Buff: "..string.format("%.0f", value)
end

-- Dissect: Spd Ord Qty Buff
nse_nsefo_orderentry_nnf_v9_51.spd_ord_qty_buff.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.spd_ord_qty_buff.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.spd_ord_qty_buff.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.spd_ord_qty_buff.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spd_ord_qty_buff, range, value, display)

  return offset + length, value
end

-- Spd Ord Val Buff
nse_nsefo_orderentry_nnf_v9_51.spd_ord_val_buff = {}

-- Size: Spd Ord Val Buff
nse_nsefo_orderentry_nnf_v9_51.spd_ord_val_buff.size = 8

-- Parse: Spd Ord Val Buff
nse_nsefo_orderentry_nnf_v9_51.spd_ord_val_buff.parse = TvbRange.float

-- Display: Spd Ord Val Buff
nse_nsefo_orderentry_nnf_v9_51.spd_ord_val_buff.display = function(value)
  return "Spd Ord Val Buff: "..string.format("%.0f", value)
end

-- Dissect: Spd Ord Val Buff
nse_nsefo_orderentry_nnf_v9_51.spd_ord_val_buff.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.spd_ord_val_buff.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.spd_ord_val_buff.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.spd_ord_val_buff.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spd_ord_val_buff, range, value, display)

  return offset + length, value
end

-- Start
nse_nsefo_orderentry_nnf_v9_51.start = {}

-- Size: Start
nse_nsefo_orderentry_nnf_v9_51.start.size = 4

-- Parse: Start
nse_nsefo_orderentry_nnf_v9_51.start.parse = TvbRange.int

-- Display: Start
nse_nsefo_orderentry_nnf_v9_51.start.display = function(value)
  return "Start: "..value
end

-- Dissect: Start
nse_nsefo_orderentry_nnf_v9_51.start.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.start.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.start.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.start.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.start, range, value, display)

  return offset + length, value
end

-- Start Alpha 1
nse_nsefo_orderentry_nnf_v9_51.start_alpha_1 = {}

-- Size: Start Alpha 1
nse_nsefo_orderentry_nnf_v9_51.start_alpha_1.size = 2

-- Display: Start Alpha 1
nse_nsefo_orderentry_nnf_v9_51.start_alpha_1.display = function(value)
  return "Start Alpha 1: "..value
end

-- Dissect: Start Alpha 1
nse_nsefo_orderentry_nnf_v9_51.start_alpha_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.start_alpha_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.start_alpha_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.start_alpha_1, range, value, display)

  return offset + length, value
end

-- Static Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.static_cryptographic_iv = {}

-- Size: Static Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.static_cryptographic_iv.size = 8

-- Display: Static Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.static_cryptographic_iv.display = function(value)
  return "Static Cryptographic Iv: "..value
end

-- Dissect: Static Cryptographic Iv
nse_nsefo_orderentry_nnf_v9_51.static_cryptographic_iv.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.static_cryptographic_iv.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.static_cryptographic_iv.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.static_cryptographic_iv, range, value, display)

  return offset + length, value
end

-- Status
nse_nsefo_orderentry_nnf_v9_51.status = {}

-- Size: Status
nse_nsefo_orderentry_nnf_v9_51.status.size = 2

-- Parse: Status
nse_nsefo_orderentry_nnf_v9_51.status.parse = TvbRange.int

-- Display: Status
nse_nsefo_orderentry_nnf_v9_51.status.labels = {
  [1] = "Status: Pre Open (1)",
  [2] = "Status: Open (2)",
  [3] = "Status: Suspended (3)",
  [4] = "Status: Pre Open Extended (4)",
  [5] = "Status: Stock Open With Market (5)",
  [6] = "Status: Price Discovery (6)",
}

nse_nsefo_orderentry_nnf_v9_51.status.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
nse_nsefo_orderentry_nnf_v9_51.status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.status.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.status.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.status.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.status, range, value, display)

  return offset + length, value
end

-- Stream Number
nse_nsefo_orderentry_nnf_v9_51.stream_number = {}

-- Size: Stream Number
nse_nsefo_orderentry_nnf_v9_51.stream_number.size = 2

-- Parse: Stream Number
nse_nsefo_orderentry_nnf_v9_51.stream_number.parse = TvbRange.int

-- Display: Stream Number
nse_nsefo_orderentry_nnf_v9_51.stream_number.display = function(value)
  return "Stream Number: "..value
end

-- Dissect: Stream Number
nse_nsefo_orderentry_nnf_v9_51.stream_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.stream_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.stream_number.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.stream_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.stream_number, range, value, display)

  return offset + length, value
end

-- Strike Price
nse_nsefo_orderentry_nnf_v9_51.strike_price = {}

-- Size: Strike Price
nse_nsefo_orderentry_nnf_v9_51.strike_price.size = 4

-- Parse: Strike Price
nse_nsefo_orderentry_nnf_v9_51.strike_price.parse = TvbRange.int

-- Display: Strike Price
nse_nsefo_orderentry_nnf_v9_51.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
nse_nsefo_orderentry_nnf_v9_51.strike_price.translate = function(raw)
  return raw/100
end

-- Dissect: Strike Price
nse_nsefo_orderentry_nnf_v9_51.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.strike_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.strike_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.strike_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.strike_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.strike_price, range, value, display)

  return offset + length, value
end

-- Strikeprice 1
nse_nsefo_orderentry_nnf_v9_51.strikeprice_1 = {}

-- Size: Strikeprice 1
nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.size = 4

-- Parse: Strikeprice 1
nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.parse = TvbRange.int

-- Display: Strikeprice 1
nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.display = function(value)
  return "Strikeprice 1: "..value
end

-- Translate: Strikeprice 1
nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.translate = function(raw)
  return raw/100
end

-- Dissect: Strikeprice 1
nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.strikeprice_1, range, value, display)

  return offset + length, value
end

-- Strikeprice 2
nse_nsefo_orderentry_nnf_v9_51.strikeprice_2 = {}

-- Size: Strikeprice 2
nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.size = 4

-- Parse: Strikeprice 2
nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.parse = TvbRange.int

-- Display: Strikeprice 2
nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.display = function(value)
  return "Strikeprice 2: "..value
end

-- Translate: Strikeprice 2
nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.translate = function(raw)
  return raw/100
end

-- Dissect: Strikeprice 2
nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.strikeprice_2, range, value, display)

  return offset + length, value
end

-- Symbol
nse_nsefo_orderentry_nnf_v9_51.symbol = {}

-- Size: Symbol
nse_nsefo_orderentry_nnf_v9_51.symbol.size = 10

-- Display: Symbol
nse_nsefo_orderentry_nnf_v9_51.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nse_nsefo_orderentry_nnf_v9_51.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.symbol.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.symbol, range, value, display)

  return offset + length, value
end

-- Symbol 1
nse_nsefo_orderentry_nnf_v9_51.symbol_1 = {}

-- Size: Symbol 1
nse_nsefo_orderentry_nnf_v9_51.symbol_1.size = 10

-- Display: Symbol 1
nse_nsefo_orderentry_nnf_v9_51.symbol_1.display = function(value)
  return "Symbol 1: "..value
end

-- Dissect: Symbol 1
nse_nsefo_orderentry_nnf_v9_51.symbol_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.symbol_1.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.symbol_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.symbol_1, range, value, display)

  return offset + length, value
end

-- Symbol 2
nse_nsefo_orderentry_nnf_v9_51.symbol_2 = {}

-- Size: Symbol 2
nse_nsefo_orderentry_nnf_v9_51.symbol_2.size = 10

-- Display: Symbol 2
nse_nsefo_orderentry_nnf_v9_51.symbol_2.display = function(value)
  return "Symbol 2: "..value
end

-- Dissect: Symbol 2
nse_nsefo_orderentry_nnf_v9_51.symbol_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.symbol_2.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.symbol_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.symbol_2, range, value, display)

  return offset + length, value
end

-- Third Reserved 1
nse_nsefo_orderentry_nnf_v9_51.third_reserved_1 = {}

-- Size: Third Reserved 1
nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.size = 1

-- Parse: Third Reserved 1
nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.parse = TvbRange.bytes

-- Display: Third Reserved 1
nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.display = function(value)
  return "Third Reserved 1: "..value
end

-- Dissect: Third Reserved 1
nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.third_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- Third Reserved 16
nse_nsefo_orderentry_nnf_v9_51.third_reserved_16 = {}

-- Size: Third Reserved 16
nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.size = 16

-- Parse: Third Reserved 16
nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.parse = TvbRange.bytes

-- Display: Third Reserved 16
nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.display = function(value)
  return "Third Reserved 16: "..value
end

-- Dissect: Third Reserved 16
nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.parse(range):tohex(false, " ")
  local display = nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.third_reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- Tick Size
nse_nsefo_orderentry_nnf_v9_51.tick_size = {}

-- Size: Tick Size
nse_nsefo_orderentry_nnf_v9_51.tick_size.size = 4

-- Parse: Tick Size
nse_nsefo_orderentry_nnf_v9_51.tick_size.parse = TvbRange.int

-- Display: Tick Size
nse_nsefo_orderentry_nnf_v9_51.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
nse_nsefo_orderentry_nnf_v9_51.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.tick_size.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.tick_size.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.tick_size.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.tick_size, range, value, display)

  return offset + length, value
end

-- Time Stamp 1
nse_nsefo_orderentry_nnf_v9_51.time_stamp_1 = {}

-- Size: Time Stamp 1
nse_nsefo_orderentry_nnf_v9_51.time_stamp_1.size = 8

-- Parse: Time Stamp 1
nse_nsefo_orderentry_nnf_v9_51.time_stamp_1.parse = TvbRange.uint64

-- Dissect: Time Stamp 1
nse_nsefo_orderentry_nnf_v9_51.time_stamp_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.time_stamp_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.time_stamp_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.time_stamp_1
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 3 then field = omi_nse_nsefo_orderentry_nnf_v9_51.fields.time_stamp_1_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = parent:add(field, range, NSTime.new(0, 0))
    item:set_text("Time Stamp 1: No Value")
    return offset + length, value
  end

  if value == UInt64(0x30303030, 0x30303030) then
    -- Null: keeps the field's type, reads as its name
    local item = parent:add(field, range, NSTime.new(0, 0))
    item:set_text("Time Stamp 1: Zero Digits")
    return offset + length, value
  end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one;
  -- a jiffy is a 65536th of a second, its remainder scaled to nanoseconds
  local seconds = (value / 65536):tonumber() + 315532800
  local nanos = math.floor((value % 65536):tonumber() * 1000000000 / 65536)

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nsefo_orderentry_nnf_v9_51.timestamp_format == 4 then
    local item = parent:add(field, range, NSTime.new(seconds, nanos))
    item:set_text("Time Stamp 1: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  parent:add(field, range, NSTime.new(seconds - nse_nsefo_orderentry_nnf_v9_51.zone_offset, nanos))

  return offset + length, value
end

-- Time Stamp 2
nse_nsefo_orderentry_nnf_v9_51.time_stamp_2 = {}

-- Size: Time Stamp 2
nse_nsefo_orderentry_nnf_v9_51.time_stamp_2.size = 8

-- Parse: Time Stamp 2
nse_nsefo_orderentry_nnf_v9_51.time_stamp_2.parse = TvbRange.uint64

-- Display: Time Stamp 2
nse_nsefo_orderentry_nnf_v9_51.time_stamp_2.display = function(value)
  -- Check if field has value
  if value == UInt64(0x00000000, 0x00000000) then
    return "Time Stamp 2: No Value"
  end
  if value == UInt64(0x30303030, 0x30303030) then
    return "Time Stamp 2: Zero Digits"
  end

  return "Time Stamp 2: "..value
end

-- Dissect: Time Stamp 2
nse_nsefo_orderentry_nnf_v9_51.time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.time_stamp_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.time_stamp_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.time_stamp_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.time_stamp_2, range, value, display)

  return offset + length, value
end

-- Token
nse_nsefo_orderentry_nnf_v9_51.token = {}

-- Size: Token
nse_nsefo_orderentry_nnf_v9_51.token.size = 4

-- Parse: Token
nse_nsefo_orderentry_nnf_v9_51.token.parse = TvbRange.int

-- Display: Token
nse_nsefo_orderentry_nnf_v9_51.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nse_nsefo_orderentry_nnf_v9_51.token.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.token.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.token.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.token.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.token, range, value, display)

  return offset + length, value
end

-- Token 1
nse_nsefo_orderentry_nnf_v9_51.token_1 = {}

-- Size: Token 1
nse_nsefo_orderentry_nnf_v9_51.token_1.size = 4

-- Parse: Token 1
nse_nsefo_orderentry_nnf_v9_51.token_1.parse = TvbRange.int

-- Display: Token 1
nse_nsefo_orderentry_nnf_v9_51.token_1.display = function(value)
  return "Token 1: "..value
end

-- Dissect: Token 1
nse_nsefo_orderentry_nnf_v9_51.token_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.token_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.token_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.token_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.token_1, range, value, display)

  return offset + length, value
end

-- Token 2
nse_nsefo_orderentry_nnf_v9_51.token_2 = {}

-- Size: Token 2
nse_nsefo_orderentry_nnf_v9_51.token_2.size = 4

-- Parse: Token 2
nse_nsefo_orderentry_nnf_v9_51.token_2.parse = TvbRange.int

-- Display: Token 2
nse_nsefo_orderentry_nnf_v9_51.token_2.display = function(value)
  return "Token 2: "..value
end

-- Dissect: Token 2
nse_nsefo_orderentry_nnf_v9_51.token_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.token_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.token_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.token_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.token_2, range, value, display)

  return offset + length, value
end

-- Token No
nse_nsefo_orderentry_nnf_v9_51.token_no = {}

-- Size: Token No
nse_nsefo_orderentry_nnf_v9_51.token_no.size = 4

-- Parse: Token No
nse_nsefo_orderentry_nnf_v9_51.token_no.parse = TvbRange.int

-- Display: Token No
nse_nsefo_orderentry_nnf_v9_51.token_no.display = function(value)
  return "Token No: "..value
end

-- Dissect: Token No
nse_nsefo_orderentry_nnf_v9_51.token_no.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.token_no.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.token_no.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.token_no.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.token_no, range, value, display)

  return offset + length, value
end

-- Total Quantity Traded Long
nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_long = {}

-- Size: Total Quantity Traded Long
nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_long.size = 8

-- Parse: Total Quantity Traded Long
nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_long.parse = TvbRange.int64

-- Display: Total Quantity Traded Long
nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_long.display = function(value)
  return "Total Quantity Traded Long: "..value
end

-- Dissect: Total Quantity Traded Long
nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_long.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_long.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_long.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_long.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_quantity_traded_long, range, value, display)

  return offset + length, value
end

-- Total Quantity Traded Short
nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_short = {}

-- Size: Total Quantity Traded Short
nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_short.size = 4

-- Parse: Total Quantity Traded Short
nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_short.parse = TvbRange.uint

-- Display: Total Quantity Traded Short
nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_short.display = function(value)
  return "Total Quantity Traded Short: "..value
end

-- Dissect: Total Quantity Traded Short
nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_short.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_short.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_short.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_short.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_quantity_traded_short, range, value, display)

  return offset + length, value
end

-- Total Trades
nse_nsefo_orderentry_nnf_v9_51.total_trades = {}

-- Size: Total Trades
nse_nsefo_orderentry_nnf_v9_51.total_trades.size = 8

-- Parse: Total Trades
nse_nsefo_orderentry_nnf_v9_51.total_trades.parse = TvbRange.float

-- Display: Total Trades
nse_nsefo_orderentry_nnf_v9_51.total_trades.display = function(value)
  return "Total Trades: "..string.format("%.0f", value)
end

-- Dissect: Total Trades
nse_nsefo_orderentry_nnf_v9_51.total_trades.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.total_trades.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.total_trades.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.total_trades.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_trades, range, value, display)

  return offset + length, value
end

-- Total Value Traded
nse_nsefo_orderentry_nnf_v9_51.total_value_traded = {}

-- Size: Total Value Traded
nse_nsefo_orderentry_nnf_v9_51.total_value_traded.size = 8

-- Parse: Total Value Traded
nse_nsefo_orderentry_nnf_v9_51.total_value_traded.parse = TvbRange.float

-- Display: Total Value Traded
nse_nsefo_orderentry_nnf_v9_51.total_value_traded.display = function(value)
  return "Total Value Traded: "..string.format("%.0f", value)
end

-- Dissect: Total Value Traded
nse_nsefo_orderentry_nnf_v9_51.total_value_traded.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.total_value_traded.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.total_value_traded.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.total_value_traded.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_value_traded, range, value, display)

  return offset + length, value
end

-- Total Vol Remaining 1
nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_1 = {}

-- Size: Total Vol Remaining 1
nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_1.size = 4

-- Parse: Total Vol Remaining 1
nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_1.parse = TvbRange.int

-- Display: Total Vol Remaining 1
nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_1.display = function(value)
  return "Total Vol Remaining 1: "..value
end

-- Dissect: Total Vol Remaining 1
nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_vol_remaining_1, range, value, display)

  return offset + length, value
end

-- Total Vol Remaining 2
nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_2 = {}

-- Size: Total Vol Remaining 2
nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_2.size = 4

-- Parse: Total Vol Remaining 2
nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_2.parse = TvbRange.int

-- Display: Total Vol Remaining 2
nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_2.display = function(value)
  return "Total Vol Remaining 2: "..value
end

-- Dissect: Total Vol Remaining 2
nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_vol_remaining_2, range, value, display)

  return offset + length, value
end

-- Total Volume Remaining
nse_nsefo_orderentry_nnf_v9_51.total_volume_remaining = {}

-- Size: Total Volume Remaining
nse_nsefo_orderentry_nnf_v9_51.total_volume_remaining.size = 4

-- Parse: Total Volume Remaining
nse_nsefo_orderentry_nnf_v9_51.total_volume_remaining.parse = TvbRange.int

-- Display: Total Volume Remaining
nse_nsefo_orderentry_nnf_v9_51.total_volume_remaining.display = function(value)
  return "Total Volume Remaining: "..value
end

-- Dissect: Total Volume Remaining
nse_nsefo_orderentry_nnf_v9_51.total_volume_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.total_volume_remaining.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.total_volume_remaining.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.total_volume_remaining.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.total_volume_remaining, range, value, display)

  return offset + length, value
end

-- Trade Book Type
nse_nsefo_orderentry_nnf_v9_51.trade_book_type = {}

-- Size: Trade Book Type
nse_nsefo_orderentry_nnf_v9_51.trade_book_type.size = 1

-- Parse: Trade Book Type
nse_nsefo_orderentry_nnf_v9_51.trade_book_type.parse = TvbRange.string

-- Display: Trade Book Type
nse_nsefo_orderentry_nnf_v9_51.trade_book_type.display = function(value)
  return "Trade Book Type: "..value
end

-- Dissect: Trade Book Type
nse_nsefo_orderentry_nnf_v9_51.trade_book_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.trade_book_type.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.trade_book_type.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.trade_book_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trade_book_type, range, value, display)

  return offset + length, value
end

-- Trader Id
nse_nsefo_orderentry_nnf_v9_51.trader_id = {}

-- Size: Trader Id
nse_nsefo_orderentry_nnf_v9_51.trader_id.size = 4

-- Parse: Trader Id
nse_nsefo_orderentry_nnf_v9_51.trader_id.parse = TvbRange.int

-- Display: Trader Id
nse_nsefo_orderentry_nnf_v9_51.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
nse_nsefo_orderentry_nnf_v9_51.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.trader_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.trader_id.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.trader_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trader_id, range, value, display)

  return offset + length, value
end

-- Trader Id 1
nse_nsefo_orderentry_nnf_v9_51.trader_id_1 = {}

-- Size: Trader Id 1
nse_nsefo_orderentry_nnf_v9_51.trader_id_1.size = 4

-- Parse: Trader Id 1
nse_nsefo_orderentry_nnf_v9_51.trader_id_1.parse = TvbRange.int

-- Display: Trader Id 1
nse_nsefo_orderentry_nnf_v9_51.trader_id_1.display = function(value)
  return "Trader Id 1: "..value
end

-- Dissect: Trader Id 1
nse_nsefo_orderentry_nnf_v9_51.trader_id_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.trader_id_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.trader_id_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.trader_id_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trader_id_1, range, value, display)

  return offset + length, value
end

-- Trader Name
nse_nsefo_orderentry_nnf_v9_51.trader_name = {}

-- Size: Trader Name
nse_nsefo_orderentry_nnf_v9_51.trader_name.size = 26

-- Display: Trader Name
nse_nsefo_orderentry_nnf_v9_51.trader_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trader Name: No Value"
  end

  return "Trader Name: "..value
end

-- Dissect: Trader Name
nse_nsefo_orderentry_nnf_v9_51.trader_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.trader_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.trader_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a space
  if range:range(0, 1):uint() == 32 then
    display = "Trader Name: No Value"
  end

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trader_name, range, value, display)

  return offset + length, value
end

-- Trader Number
nse_nsefo_orderentry_nnf_v9_51.trader_number = {}

-- Size: Trader Number
nse_nsefo_orderentry_nnf_v9_51.trader_number.size = 4

-- Parse: Trader Number
nse_nsefo_orderentry_nnf_v9_51.trader_number.parse = TvbRange.int

-- Display: Trader Number
nse_nsefo_orderentry_nnf_v9_51.trader_number.display = function(value)
  return "Trader Number: "..value
end

-- Dissect: Trader Number
nse_nsefo_orderentry_nnf_v9_51.trader_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.trader_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.trader_number.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.trader_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trader_number, range, value, display)

  return offset + length, value
end

-- Transaction Code
nse_nsefo_orderentry_nnf_v9_51.transaction_code = {}

-- Size: Transaction Code
nse_nsefo_orderentry_nnf_v9_51.transaction_code.size = 2

-- Parse: Transaction Code
nse_nsefo_orderentry_nnf_v9_51.transaction_code.parse = TvbRange.int

-- Display: Transaction Code
nse_nsefo_orderentry_nnf_v9_51.transaction_code.labels = {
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
  [2300] = "Transaction Code: Sign On Request In Message (2300)",
  [5584] = "Transaction Code: Sign On Request In Message (5584)",
  [2301] = "Transaction Code: Sign On Request Out Message (2301)",
  [5585] = "Transaction Code: Sign On Request Out Message (5585)",
  [2321] = "Transaction Code: Sign Off Request Out Message (2321)",
  [1600] = "Transaction Code: System Information In Message (1600)",
  [1601] = "Transaction Code: System Information Out Message (1601)",
  [7321] = "Transaction Code: System Information Out Message (7321)",
  [2400] = "Transaction Code: Gateway Router Request Message (2400)",
  [2401] = "Transaction Code: Gateway Router Response Message (2401)",
  [2320] = "Transaction Code: Sign Off Request In Message (2320)",
  [7300] = "Transaction Code: Update Local Database In Message (7300)",
  [7307] = "Transaction Code: Update Local Database Header Message (7307)",
  [7308] = "Transaction Code: Update Local Database Trailer Message (7308)",
  [7000] = "Transaction Code: Download Request Message (7000)",
  [7304] = "Transaction Code: Update Local Database Data Message (7304)",
  [7011] = "Transaction Code: Header Record Message (7011)",
  [7021] = "Transaction Code: Message Record Message (7021)",
  [7031] = "Transaction Code: Trailer Record Message (7031)",
  [2000] = "Transaction Code: Order Entry Request Message (2000)",
  [2040] = "Transaction Code: Order Modification Request Message (2040)",
  [2070] = "Transaction Code: Order Cancellation Request Message (2070)",
  [2073] = "Transaction Code: Order Confirmation Message (2073)",
  [2074] = "Transaction Code: Order Modification Confirmation Message (2074)",
  [2012] = "Transaction Code: Order Response Message (2012)",
  [2042] = "Transaction Code: Order Response Message (2042)",
  [2072] = "Transaction Code: Order Response Message (2072)",
  [2170] = "Transaction Code: Order Response Message (2170)",
  [2231] = "Transaction Code: Order Response Message (2231)",
  [9002] = "Transaction Code: Order Response Message (9002)",
  [2008] = "Transaction Code: Order Response Message (2008)",
  [2009] = "Transaction Code: Order Response Message (2009)",
  [2076] = "Transaction Code: Order Response Message (2076)",
  [2062] = "Transaction Code: Kill Switch Request Message (2062)",
  [2013] = "Transaction Code: Price Modification Message (2013)",
  [20406] = "Transaction Code: Price Modification Message (20406)",
  [5445] = "Transaction Code: Trade Inquiry Message (5445)",
  [5440] = "Transaction Code: Trade Inquiry Message (5440)",
  [2100] = "Transaction Code: Spread Order Entry Message (2100)",
  [2102] = "Transaction Code: Spread Order Entry Message (2102)",
  [2104] = "Transaction Code: Spread Order Entry Message (2104)",
  [2106] = "Transaction Code: Spread Order Entry Message (2106)",
  [2118] = "Transaction Code: Spread Order Entry Message (2118)",
  [20408] = "Transaction Code: Spread Order Entry Message (20408)",
  [20410] = "Transaction Code: Spread Order Entry Message (20410)",
  [20412] = "Transaction Code: Spread Order Entry Message (20412)",
  [20414] = "Transaction Code: Spread Order Entry Message (20414)",
  [20416] = "Transaction Code: Spread Order Entry Message (20416)",
  [2124] = "Transaction Code: Spread Order Response Message (2124)",
  [2125] = "Transaction Code: Spread Order Response Message (2125)",
  [2126] = "Transaction Code: Spread Order Response Message (2126)",
  [2127] = "Transaction Code: Spread Order Response Message (2127)",
  [2130] = "Transaction Code: Spread Order Response Message (2130)",
  [2131] = "Transaction Code: Spread Order Response Message (2131)",
  [2132] = "Transaction Code: Spread Order Response Message (2132)",
  [2133] = "Transaction Code: Spread Order Response Message (2133)",
  [2136] = "Transaction Code: Spread Order Response Message (2136)",
  [2154] = "Transaction Code: Spread Order Response Message (2154)",
  [2155] = "Transaction Code: Spread Order Response Message (2155)",
  [2156] = "Transaction Code: Spread Order Response Message (2156)",
  [9004] = "Transaction Code: Spread Order Response Message (9004)",
  [2222] = "Transaction Code: Trade Confirmation Message (2222)",
  [2212] = "Transaction Code: Trade Confirmation Message (2212)",
  [2282] = "Transaction Code: Trade Confirmation Message (2282)",
  [2286] = "Transaction Code: Trade Confirmation Message (2286)",
  [2287] = "Transaction Code: Trade Confirmation Message (2287)",
  [2288] = "Transaction Code: Trade Confirmation Message (2288)",
  [5731] = "Transaction Code: User Order Limit Update Message (5731)",
  [5733] = "Transaction Code: Dealer Limit Update Message (5733)",
  [5772] = "Transaction Code: Spread Order Limit Update Message (5772)",
  [5295] = "Transaction Code: Control Message To Trader Message (5295)",
  [1833] = "Transaction Code: Market Statistics Report Message (1833)",
  [11833] = "Transaction Code: Enhanced Market Statistics Report Message (11833)",
  [1836] = "Transaction Code: Market Index Report Message (1836)",
  [1837] = "Transaction Code: Industry Index Report Message (1837)",
  [1838] = "Transaction Code: Sector Index Report Message (1838)",
  [1862] = "Transaction Code: Spread Bhavcopy Message (1862)",
  [7732] = "Transaction Code: Global Indices Message (7732)",
  [7733] = "Transaction Code: Global Contracts Message (7733)",
  [23008] = "Transaction Code: Secure Box Registration Request In Message (23008)",
  [23009] = "Transaction Code: Secure Box Registration Response Out Message (23009)",
  [23000] = "Transaction Code: Box Sign On Request In Message (23000)",
  [23001] = "Transaction Code: Box Sign On Request Out Message (23001)",
  [23506] = "Transaction Code: Heartbeat Message (23506)",
  [20322] = "Transaction Code: Box Sign Off Message (20322)",
  [5294] = "Transaction Code: Contingency Broadcast Message (5294)",
  [5716] = "Transaction Code: Branch Order Value Limit Update Message (5716)",
  [5730] = "Transaction Code: User Order Value Limit Update Message (5730)",
  [5732] = "Transaction Code: Normal Order Limit Update Message (5732)",
  [5771] = "Transaction Code: Normal Order Limit Update Message (5771)",
  [5740] = "Transaction Code: Reset User Password Message (5740)",
  [5744] = "Transaction Code: Collateral User Status Change Request Message (5744)",
  [5745] = "Transaction Code: Collateral User Status Change Response Message (5745)",
  [5738] = "Transaction Code: User Trade Modify Cancel Status Change Request Message (5738)",
  [5739] = "Transaction Code: User Trade Modify Cancel Status Change Response Message (5739)",
  [5427] = "Transaction Code: User Address Unlock Request Message (5427)",
  [5428] = "Transaction Code: User Address Unlock Confirm Message (5428)",
  [5483] = "Transaction Code: User Address Unlock Approve Message (5483)",
  [5484] = "Transaction Code: User Address Unlock Approve Message (5484)",
  [4506] = "Transaction Code: Giveup Confirmation Message (4506)",
  [4507] = "Transaction Code: Giveup Confirmation Message (4507)",
  [2075] = "Transaction Code: Order Cancellation Confirmation Message (2075)",
  [1775] = "Transaction Code: Exchange Portfolio Request Message (1775)",
  [1776] = "Transaction Code: Exchange Portfolio Response Message (1776)",
  [2302] = "Transaction Code: Error Response Message (2302)",
  [5717] = "Transaction Code: Branch Order Value Limit Update Response Message (5717)",
  [5741] = "Transaction Code: Reset User Password Response Message (5741)",
  [2322] = "Transaction Code: Invalid Message Length Response Message (2322)",
}

nse_nsefo_orderentry_nnf_v9_51.transaction_code.display = function(value)
  return nse_nsefo_orderentry_nnf_v9_51.transaction_code.labels[value] or "Transaction Code: Unknown("..value..")"
end

-- Dissect: Transaction Code
nse_nsefo_orderentry_nnf_v9_51.transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.transaction_code.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.transaction_code.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.transaction_code.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.transaction_code, range, value, display)

  return offset + length, value
end

-- Trd Mod Cxl Bit
nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit = {}

-- Size: Trd Mod Cxl Bit
nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.size = 1

-- Parse: Trd Mod Cxl Bit
nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.parse = TvbRange.string

-- Display: Trd Mod Cxl Bit
nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.display = function(value)
  return "Trd Mod Cxl Bit: "..value
end

-- Dissect: Trd Mod Cxl Bit
nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trd_mod_cxl_bit, range, value, display)

  return offset + length, value
end

-- Trigger Price
nse_nsefo_orderentry_nnf_v9_51.trigger_price = {}

-- Size: Trigger Price
nse_nsefo_orderentry_nnf_v9_51.trigger_price.size = 4

-- Parse: Trigger Price
nse_nsefo_orderentry_nnf_v9_51.trigger_price.parse = TvbRange.int

-- Display: Trigger Price
nse_nsefo_orderentry_nnf_v9_51.trigger_price.display = function(value)
  return "Trigger Price: "..value
end

-- Translate: Trigger Price
nse_nsefo_orderentry_nnf_v9_51.trigger_price.translate = function(raw)
  return raw/100
end

-- Dissect: Trigger Price
nse_nsefo_orderentry_nnf_v9_51.trigger_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.trigger_price.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.trigger_price.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.trigger_price.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.trigger_price.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trigger_price, range, value, display)

  return offset + length, value
end

-- Trigger Price 1
nse_nsefo_orderentry_nnf_v9_51.trigger_price_1 = {}

-- Size: Trigger Price 1
nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.size = 4

-- Parse: Trigger Price 1
nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.parse = TvbRange.int

-- Display: Trigger Price 1
nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.display = function(value)
  return "Trigger Price 1: "..value
end

-- Translate: Trigger Price 1
nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.translate = function(raw)
  return raw/100
end

-- Dissect: Trigger Price 1
nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trigger_price_1, range, value, display)

  return offset + length, value
end

-- Trigger Price 2
nse_nsefo_orderentry_nnf_v9_51.trigger_price_2 = {}

-- Size: Trigger Price 2
nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.size = 4

-- Parse: Trigger Price 2
nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.parse = TvbRange.int

-- Display: Trigger Price 2
nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.display = function(value)
  return "Trigger Price 2: "..value
end

-- Translate: Trigger Price 2
nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.translate = function(raw)
  return raw/100
end

-- Dissect: Trigger Price 2
nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.size
  local range = buffer(offset, length)
  local raw = nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.parse(range)
  local value = nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.translate(raw)
  local display = nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trigger_price_2, range, value, display)

  return offset + length, value
end

-- Update Portfolio
nse_nsefo_orderentry_nnf_v9_51.update_portfolio = {}

-- Size: Update Portfolio
nse_nsefo_orderentry_nnf_v9_51.update_portfolio.size = 1

-- Parse: Update Portfolio
nse_nsefo_orderentry_nnf_v9_51.update_portfolio.parse = TvbRange.string

-- Display: Update Portfolio
nse_nsefo_orderentry_nnf_v9_51.update_portfolio.display = function(value)
  return "Update Portfolio: "..value
end

-- Dissect: Update Portfolio
nse_nsefo_orderentry_nnf_v9_51.update_portfolio.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.update_portfolio.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.update_portfolio.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.update_portfolio.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.update_portfolio, range, value, display)

  return offset + length, value
end

-- User Id
nse_nsefo_orderentry_nnf_v9_51.user_id = {}

-- Size: User Id
nse_nsefo_orderentry_nnf_v9_51.user_id.size = 4

-- Parse: User Id
nse_nsefo_orderentry_nnf_v9_51.user_id.parse = TvbRange.int

-- Display: User Id
nse_nsefo_orderentry_nnf_v9_51.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
nse_nsefo_orderentry_nnf_v9_51.user_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.user_id.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.user_id.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.user_id.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_id, range, value, display)

  return offset + length, value
end

-- User Name
nse_nsefo_orderentry_nnf_v9_51.user_name = {}

-- Size: User Name
nse_nsefo_orderentry_nnf_v9_51.user_name.size = 25

-- Display: User Name
nse_nsefo_orderentry_nnf_v9_51.user_name.display = function(value)
  return "User Name: "..value
end

-- Dissect: User Name
nse_nsefo_orderentry_nnf_v9_51.user_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.user_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.user_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_name, range, value, display)

  return offset + length, value
end

-- User Order Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit = {}

-- Size: User Order Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.size = 8

-- Parse: User Order Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.parse = TvbRange.float

-- Display: User Order Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.display = function(value)
  return "User Order Buy Value Limit: "..string.format("%.0f", value)
end

-- Dissect: User Order Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_buy_value_limit, range, value, display)

  return offset + length, value
end

-- User Order Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit = {}

-- Size: User Order Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.size = 8

-- Parse: User Order Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.parse = TvbRange.float

-- Display: User Order Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.display = function(value)
  return "User Order Sell Value Limit: "..string.format("%.0f", value)
end

-- Dissect: User Order Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_sell_value_limit, range, value, display)

  return offset + length, value
end

-- User Order Used Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_used_buy_value_limit = {}

-- Size: User Order Used Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_used_buy_value_limit.size = 8

-- Parse: User Order Used Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_used_buy_value_limit.parse = TvbRange.float

-- Display: User Order Used Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_used_buy_value_limit.display = function(value)
  return "User Order Used Buy Value Limit: "..string.format("%.0f", value)
end

-- Dissect: User Order Used Buy Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_used_buy_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.user_order_used_buy_value_limit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.user_order_used_buy_value_limit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.user_order_used_buy_value_limit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_used_buy_value_limit, range, value, display)

  return offset + length, value
end

-- User Order Used Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_used_sell_value_limit = {}

-- Size: User Order Used Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_used_sell_value_limit.size = 8

-- Parse: User Order Used Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_used_sell_value_limit.parse = TvbRange.float

-- Display: User Order Used Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_used_sell_value_limit.display = function(value)
  return "User Order Used Sell Value Limit: "..string.format("%.0f", value)
end

-- Dissect: User Order Used Sell Value Limit
nse_nsefo_orderentry_nnf_v9_51.user_order_used_sell_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.user_order_used_sell_value_limit.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.user_order_used_sell_value_limit.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.user_order_used_sell_value_limit.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_used_sell_value_limit, range, value, display)

  return offset + length, value
end

-- User Type
nse_nsefo_orderentry_nnf_v9_51.user_type = {}

-- Size: User Type
nse_nsefo_orderentry_nnf_v9_51.user_type.size = 2

-- Parse: User Type
nse_nsefo_orderentry_nnf_v9_51.user_type.parse = TvbRange.int

-- Display: User Type
nse_nsefo_orderentry_nnf_v9_51.user_type.display = function(value)
  return "User Type: "..value
end

-- Dissect: User Type
nse_nsefo_orderentry_nnf_v9_51.user_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.user_type.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.user_type.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.user_type.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_type, range, value, display)

  return offset + length, value
end

-- Version Number
nse_nsefo_orderentry_nnf_v9_51.version_number = {}

-- Size: Version Number
nse_nsefo_orderentry_nnf_v9_51.version_number.size = 4

-- Parse: Version Number
nse_nsefo_orderentry_nnf_v9_51.version_number.parse = TvbRange.int

-- Display: Version Number
nse_nsefo_orderentry_nnf_v9_51.version_number.display = function(value)
  return "Version Number: "..value
end

-- Dissect: Version Number
nse_nsefo_orderentry_nnf_v9_51.version_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.version_number.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.version_number.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.version_number.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.version_number, range, value, display)

  return offset + length, value
end

-- Volume
nse_nsefo_orderentry_nnf_v9_51.volume = {}

-- Size: Volume
nse_nsefo_orderentry_nnf_v9_51.volume.size = 4

-- Parse: Volume
nse_nsefo_orderentry_nnf_v9_51.volume.parse = TvbRange.int

-- Display: Volume
nse_nsefo_orderentry_nnf_v9_51.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nse_nsefo_orderentry_nnf_v9_51.volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.volume.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.volume.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.volume.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume, range, value, display)

  return offset + length, value
end

-- Volume 1
nse_nsefo_orderentry_nnf_v9_51.volume_1 = {}

-- Size: Volume 1
nse_nsefo_orderentry_nnf_v9_51.volume_1.size = 4

-- Parse: Volume 1
nse_nsefo_orderentry_nnf_v9_51.volume_1.parse = TvbRange.int

-- Display: Volume 1
nse_nsefo_orderentry_nnf_v9_51.volume_1.display = function(value)
  return "Volume 1: "..value
end

-- Dissect: Volume 1
nse_nsefo_orderentry_nnf_v9_51.volume_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.volume_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.volume_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.volume_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_1, range, value, display)

  return offset + length, value
end

-- Volume 2
nse_nsefo_orderentry_nnf_v9_51.volume_2 = {}

-- Size: Volume 2
nse_nsefo_orderentry_nnf_v9_51.volume_2.size = 4

-- Parse: Volume 2
nse_nsefo_orderentry_nnf_v9_51.volume_2.parse = TvbRange.int

-- Display: Volume 2
nse_nsefo_orderentry_nnf_v9_51.volume_2.display = function(value)
  return "Volume 2: "..value
end

-- Dissect: Volume 2
nse_nsefo_orderentry_nnf_v9_51.volume_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.volume_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.volume_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.volume_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_2, range, value, display)

  return offset + length, value
end

-- Volume Filled Today
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today = {}

-- Size: Volume Filled Today
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.size = 4

-- Parse: Volume Filled Today
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.parse = TvbRange.int

-- Display: Volume Filled Today
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.display = function(value)
  return "Volume Filled Today: "..value
end

-- Dissect: Volume Filled Today
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_filled_today, range, value, display)

  return offset + length, value
end

-- Volume Filled Today 1
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_1 = {}

-- Size: Volume Filled Today 1
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_1.size = 4

-- Parse: Volume Filled Today 1
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_1.parse = TvbRange.int

-- Display: Volume Filled Today 1
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_1.display = function(value)
  return "Volume Filled Today 1: "..value
end

-- Dissect: Volume Filled Today 1
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_1.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_1.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_1.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_filled_today_1, range, value, display)

  return offset + length, value
end

-- Volume Filled Today 2
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_2 = {}

-- Size: Volume Filled Today 2
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_2.size = 4

-- Parse: Volume Filled Today 2
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_2.parse = TvbRange.int

-- Display: Volume Filled Today 2
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_2.display = function(value)
  return "Volume Filled Today 2: "..value
end

-- Dissect: Volume Filled Today 2
nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_2.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_2.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_2.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_filled_today_2, range, value, display)

  return offset + length, value
end

-- Volume Freeze Percent
nse_nsefo_orderentry_nnf_v9_51.volume_freeze_percent = {}

-- Size: Volume Freeze Percent
nse_nsefo_orderentry_nnf_v9_51.volume_freeze_percent.size = 2

-- Parse: Volume Freeze Percent
nse_nsefo_orderentry_nnf_v9_51.volume_freeze_percent.parse = TvbRange.int

-- Display: Volume Freeze Percent
nse_nsefo_orderentry_nnf_v9_51.volume_freeze_percent.display = function(value)
  return "Volume Freeze Percent: "..value
end

-- Dissect: Volume Freeze Percent
nse_nsefo_orderentry_nnf_v9_51.volume_freeze_percent.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.volume_freeze_percent.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.volume_freeze_percent.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.volume_freeze_percent.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.volume_freeze_percent, range, value, display)

  return offset + length, value
end

-- Warning Percent
nse_nsefo_orderentry_nnf_v9_51.warning_percent = {}

-- Size: Warning Percent
nse_nsefo_orderentry_nnf_v9_51.warning_percent.size = 2

-- Parse: Warning Percent
nse_nsefo_orderentry_nnf_v9_51.warning_percent.parse = TvbRange.int

-- Display: Warning Percent
nse_nsefo_orderentry_nnf_v9_51.warning_percent.display = function(value)
  return "Warning Percent: "..value
end

-- Dissect: Warning Percent
nse_nsefo_orderentry_nnf_v9_51.warning_percent.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.warning_percent.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.warning_percent.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.warning_percent.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.warning_percent, range, value, display)

  return offset + length, value
end

-- Warning Quantity
nse_nsefo_orderentry_nnf_v9_51.warning_quantity = {}

-- Size: Warning Quantity
nse_nsefo_orderentry_nnf_v9_51.warning_quantity.size = 4

-- Parse: Warning Quantity
nse_nsefo_orderentry_nnf_v9_51.warning_quantity.parse = TvbRange.int

-- Display: Warning Quantity
nse_nsefo_orderentry_nnf_v9_51.warning_quantity.display = function(value)
  return "Warning Quantity: "..value
end

-- Dissect: Warning Quantity
nse_nsefo_orderentry_nnf_v9_51.warning_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.warning_quantity.size
  local range = buffer(offset, length)
  local value = nse_nsefo_orderentry_nnf_v9_51.warning_quantity.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.warning_quantity.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.warning_quantity, range, value, display)

  return offset + length, value
end

-- Ws Class Name
nse_nsefo_orderentry_nnf_v9_51.ws_class_name = {}

-- Size: Ws Class Name
nse_nsefo_orderentry_nnf_v9_51.ws_class_name.size = 14

-- Display: Ws Class Name
nse_nsefo_orderentry_nnf_v9_51.ws_class_name.display = function(value)
  return "Ws Class Name: "..value
end

-- Dissect: Ws Class Name
nse_nsefo_orderentry_nnf_v9_51.ws_class_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nsefo_orderentry_nnf_v9_51.ws_class_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nsefo_orderentry_nnf_v9_51.ws_class_name.display(value, buffer, offset, packet, parent)

  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ws_class_name, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nse NseFo OrderEntry Nnf 9.51
-----------------------------------------------------------------------

-- Contract Desc
nse_nsefo_orderentry_nnf_v9_51.contract_desc = {}

-- Size: Contract Desc
nse_nsefo_orderentry_nnf_v9_51.contract_desc.size =
  nse_nsefo_orderentry_nnf_v9_51.instrument_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.symbol.size + 
  nse_nsefo_orderentry_nnf_v9_51.expiry_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.strike_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.option_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.ca_level.size

-- Display: Contract Desc
nse_nsefo_orderentry_nnf_v9_51.contract_desc.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contract Desc
nse_nsefo_orderentry_nnf_v9_51.contract_desc.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Name: CHAR
  index, instrument_name = nse_nsefo_orderentry_nnf_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nse_nsefo_orderentry_nnf_v9_51.symbol.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nse_nsefo_orderentry_nnf_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nse_nsefo_orderentry_nnf_v9_51.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nse_nsefo_orderentry_nnf_v9_51.option_type.dissect(buffer, index, packet, parent)

  -- Ca Level: SHORT
  index, ca_level = nse_nsefo_orderentry_nnf_v9_51.ca_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Contract Desc
nse_nsefo_orderentry_nnf_v9_51.contract_desc.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.contract_desc, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.contract_desc.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.contract_desc.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.contract_desc.fields(buffer, offset, packet, parent)
  end
end

-- Trade Inquiry Message
nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message = {}

-- Size: Trade Inquiry Message
nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.size =
  nse_nsefo_orderentry_nnf_v9_51.token_no.size + 
  nse_nsefo_orderentry_nnf_v9_51.contract_desc.size + 
  nse_nsefo_orderentry_nnf_v9_51.fill_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.fill_quantity.size + 
  nse_nsefo_orderentry_nnf_v9_51.fill_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.mkt_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.buy_open_close.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_4.size + 
  nse_nsefo_orderentry_nnf_v9_51.buy_broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.sell_broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.requested_by.size + 
  nse_nsefo_orderentry_nnf_v9_51.sell_open_close.size + 
  nse_nsefo_orderentry_nnf_v9_51.buy_account_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.sell_account_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_24.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.buy_pan.size + 
  nse_nsefo_orderentry_nnf_v9_51.sell_pan.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_60.size

-- Display: Trade Inquiry Message
nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Inquiry Message
nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token No: LONG
  index, token_no = nse_nsefo_orderentry_nnf_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nse_nsefo_orderentry_nnf_v9_51.contract_desc.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nse_nsefo_orderentry_nnf_v9_51.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Quantity: LONG
  index, fill_quantity = nse_nsefo_orderentry_nnf_v9_51.fill_quantity.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nse_nsefo_orderentry_nnf_v9_51.fill_price.dissect(buffer, index, packet, parent)

  -- Mkt Type: CHAR
  index, mkt_type = nse_nsefo_orderentry_nnf_v9_51.mkt_type.dissect(buffer, index, packet, parent)

  -- Buy Open Close: CHAR
  index, buy_open_close = nse_nsefo_orderentry_nnf_v9_51.buy_open_close.dissect(buffer, index, packet, parent)

  -- Reserved 4: LONG
  if show.padding then
    index, reserved_4 = nse_nsefo_orderentry_nnf_v9_51.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_4.size
  end

  -- Buy Broker Id: CHAR
  index, buy_broker_id = nse_nsefo_orderentry_nnf_v9_51.buy_broker_id.dissect(buffer, index, packet, parent)

  -- Sell Broker Id: CHAR
  index, sell_broker_id = nse_nsefo_orderentry_nnf_v9_51.sell_broker_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nsefo_orderentry_nnf_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Requested By: CHAR
  index, requested_by = nse_nsefo_orderentry_nnf_v9_51.requested_by.dissect(buffer, index, packet, parent)

  -- Sell Open Close: CHAR
  index, sell_open_close = nse_nsefo_orderentry_nnf_v9_51.sell_open_close.dissect(buffer, index, packet, parent)

  -- Buy Account Number: CHAR
  index, buy_account_number = nse_nsefo_orderentry_nnf_v9_51.buy_account_number.dissect(buffer, index, packet, parent)

  -- Sell Account Number: CHAR
  index, sell_account_number = nse_nsefo_orderentry_nnf_v9_51.sell_account_number.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nse_nsefo_orderentry_nnf_v9_51.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_24.size
  end

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnf_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_2.size
  end

  -- Second Reserved 2: CHAR
  if show.padding then
    index, second_reserved_2 = nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.size
  end

  -- Buy Pan: CHAR
  index, buy_pan = nse_nsefo_orderentry_nnf_v9_51.buy_pan.dissect(buffer, index, packet, parent)

  -- Sell Pan: CHAR
  index, sell_pan = nse_nsefo_orderentry_nnf_v9_51.sell_pan.dissect(buffer, index, packet, parent)

  -- Reserved 60: CHAR
  if show.padding then
    index, reserved_60 = nse_nsefo_orderentry_nnf_v9_51.reserved_60.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_60.size
  end

  return index
end

-- Dissect: Trade Inquiry Message
nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trade_inquiry_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.fields(buffer, offset, packet, parent)
  end
end

-- Returned Request
nse_nsefo_orderentry_nnf_v9_51.returned_request = {}

-- Display: Returned Request
nse_nsefo_orderentry_nnf_v9_51.returned_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Returned Request
nse_nsefo_orderentry_nnf_v9_51.returned_request.fields = function(buffer, offset, packet, parent, size_of_returned_request)
  local index = offset

  -- Dependency for Returned Request Payload
  local end_of_payload = offset + size_of_returned_request

  -- Returned Request Payload: 0 Byte
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, returned_request_payload = nse_nsefo_orderentry_nnf_v9_51.returned_request_payload.dissect(buffer, index, packet, parent, end_of_payload - index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Returned Request
nse_nsefo_orderentry_nnf_v9_51.returned_request.dissect = function(buffer, offset, packet, parent, size_of_returned_request)
  local index = offset + size_of_returned_request

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.returned_request, buffer(offset, 0))
    local decoded, failure = pcall(nse_nsefo_orderentry_nnf_v9_51.returned_request.fields, bounded, offset, packet, parent, size_of_returned_request)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded, "Returned Request does not decode within its "..size_of_returned_request.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Returned Request reads "..(failure - offset).." of its "..size_of_returned_request.." bytes")
    end
    parent:set_len(size_of_returned_request)
    local display = nse_nsefo_orderentry_nnf_v9_51.returned_request.display(buffer, packet, parent)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nse_nsefo_orderentry_nnf_v9_51.returned_request.fields, bounded, offset, packet, parent, size_of_returned_request)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded, "Returned Request does not decode within its "..size_of_returned_request.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Returned Request reads "..(failure - offset).." of its "..size_of_returned_request.." bytes")
    end

    return index
  end
end

-- Invalid Message Length Response Message
nse_nsefo_orderentry_nnf_v9_51.invalid_message_length_response_message = {}

-- Calculate size of: Invalid Message Length Response Message
nse_nsefo_orderentry_nnf_v9_51.invalid_message_length_response_message.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Returned Request
  local message_length = buffer(offset + index - 2, 2):int()
  index = index + message_length - 40

  return index
end

-- Display: Invalid Message Length Response Message
nse_nsefo_orderentry_nnf_v9_51.invalid_message_length_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Invalid Message Length Response Message
nse_nsefo_orderentry_nnf_v9_51.invalid_message_length_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):int()

  -- Runtime Size Of: Returned Request
  local size_of_returned_request = message_length - 40

  -- Returned Request: Struct of 1 fields
  index, returned_request = nse_nsefo_orderentry_nnf_v9_51.returned_request.dissect(buffer, index, packet, parent, size_of_returned_request)

  return index
end

-- Dissect: Invalid Message Length Response Message
nse_nsefo_orderentry_nnf_v9_51.invalid_message_length_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.invalid_message_length_response_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.invalid_message_length_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.invalid_message_length_response_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.invalid_message_length_response_message.fields(buffer, offset, packet, parent)
  end
end

-- Reset User Password Response Message
nse_nsefo_orderentry_nnf_v9_51.reset_user_password_response_message = {}

-- Size: Reset User Password Response Message
nse_nsefo_orderentry_nnf_v9_51.reset_user_password_response_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_14.size

-- Display: Reset User Password Response Message
nse_nsefo_orderentry_nnf_v9_51.reset_user_password_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset User Password Response Message
nse_nsefo_orderentry_nnf_v9_51.reset_user_password_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nse_nsefo_orderentry_nnf_v9_51.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_14.size
  end

  return index
end

-- Dissect: Reset User Password Response Message
nse_nsefo_orderentry_nnf_v9_51.reset_user_password_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reset_user_password_response_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.reset_user_password_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.reset_user_password_response_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.reset_user_password_response_message.fields(buffer, offset, packet, parent)
  end
end

-- Branch Limits
nse_nsefo_orderentry_nnf_v9_51.branch_limits = {}

-- Size: Branch Limits
nse_nsefo_orderentry_nnf_v9_51.branch_limits.size =
  nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_16.size

-- Display: Branch Limits
nse_nsefo_orderentry_nnf_v9_51.branch_limits.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Branch Limits
nse_nsefo_orderentry_nnf_v9_51.branch_limits.fields = function(buffer, offset, packet, parent, branch_limits_index)
  local index = offset

  -- Implicit Branch Limits Index
  if branch_limits_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_limits_index, branch_limits_index)
    iteration:set_generated()
  end

  -- Branch Buy Value Limit: DOUBLE
  index, branch_buy_value_limit = nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.dissect(buffer, index, packet, parent)

  -- Branch Sell Value Limit: DOUBLE
  index, branch_sell_value_limit = nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.dissect(buffer, index, packet, parent)

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nse_nsefo_orderentry_nnf_v9_51.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_16.size
  end

  return index
end

-- Dissect: Branch Limits
nse_nsefo_orderentry_nnf_v9_51.branch_limits.dissect = function(buffer, offset, packet, parent, branch_limits_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_limits, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.branch_limits.fields(buffer, offset, packet, parent, branch_limits_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.branch_limits.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.branch_limits.fields(buffer, offset, packet, parent, branch_limits_index)
  end
end

-- Branch Order Value Limit Update Response Message
nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_response_message = {}

-- Size: Branch Order Value Limit Update Response Message
nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_response_message.size =
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_25.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_id.size + 
  2 * nse_nsefo_orderentry_nnf_v9_51.branch_limits.size

-- Display: Branch Order Value Limit Update Response Message
nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Branch Order Value Limit Update Response Message
nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 25: CHAR
  if show.padding then
    index, reserved_25 = nse_nsefo_orderentry_nnf_v9_51.reserved_25.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_25.size
  end

  -- Branch Id: SHORT
  index, branch_id = nse_nsefo_orderentry_nnf_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Array Of: Branch Limits
  for branch_limits_index = 1, 2 do
    index, branch_limits = nse_nsefo_orderentry_nnf_v9_51.branch_limits.dissect(buffer, index, packet, parent, branch_limits_index)
  end

  return index
end

-- Dissect: Branch Order Value Limit Update Response Message
nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_order_value_limit_update_response_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_response_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_response_message.fields(buffer, offset, packet, parent)
  end
end

-- Error Response Message
nse_nsefo_orderentry_nnf_v9_51.error_response_message = {}

-- Size: Error Response Message
nse_nsefo_orderentry_nnf_v9_51.error_response_message.size =
  nse_nsefo_orderentry_nnf_v9_51.key.size + 
  nse_nsefo_orderentry_nnf_v9_51.error_message.size

-- Display: Error Response Message
nse_nsefo_orderentry_nnf_v9_51.error_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Response Message
nse_nsefo_orderentry_nnf_v9_51.error_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Key: CHAR
  index, key = nse_nsefo_orderentry_nnf_v9_51.key.dissect(buffer, index, packet, parent)

  -- Error Message: CHAR
  index, error_message = nse_nsefo_orderentry_nnf_v9_51.error_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Response Message
nse_nsefo_orderentry_nnf_v9_51.error_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.error_response_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.error_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.error_response_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.error_response_message.fields(buffer, offset, packet, parent)
  end
end

-- Portfolio Data
nse_nsefo_orderentry_nnf_v9_51.portfolio_data = {}

-- Size: Portfolio Data
nse_nsefo_orderentry_nnf_v9_51.portfolio_data.size =
  nse_nsefo_orderentry_nnf_v9_51.portfolio.size + 
  nse_nsefo_orderentry_nnf_v9_51.token.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_update_dt_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.delete_flag.size

-- Display: Portfolio Data
nse_nsefo_orderentry_nnf_v9_51.portfolio_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Portfolio Data
nse_nsefo_orderentry_nnf_v9_51.portfolio_data.fields = function(buffer, offset, packet, parent, portfolio_data_index)
  local index = offset

  -- Implicit Portfolio Data Index
  if portfolio_data_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.portfolio_data_index, portfolio_data_index)
    iteration:set_generated()
  end

  -- Portfolio: CHAR
  index, portfolio = nse_nsefo_orderentry_nnf_v9_51.portfolio.dissect(buffer, index, packet, parent)

  -- Token: LONG
  index, token = nse_nsefo_orderentry_nnf_v9_51.token.dissect(buffer, index, packet, parent)

  -- Last Update Dt Time: LONG
  index, last_update_dt_time = nse_nsefo_orderentry_nnf_v9_51.last_update_dt_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nse_nsefo_orderentry_nnf_v9_51.delete_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Portfolio Data
nse_nsefo_orderentry_nnf_v9_51.portfolio_data.dissect = function(buffer, offset, packet, parent, portfolio_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.portfolio_data, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.portfolio_data.fields(buffer, offset, packet, parent, portfolio_data_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.portfolio_data.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.portfolio_data.fields(buffer, offset, packet, parent, portfolio_data_index)
  end
end

-- Exchange Portfolio Response Message
nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_response_message = {}

-- Size: Exchange Portfolio Response Message
nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_response_message.size =
  nse_nsefo_orderentry_nnf_v9_51.no_of_records.size + 
  nse_nsefo_orderentry_nnf_v9_51.more_records.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler.size + 
  15 * nse_nsefo_orderentry_nnf_v9_51.portfolio_data.size

-- Display: Exchange Portfolio Response Message
nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exchange Portfolio Response Message
nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Records: SHORT
  index, no_of_records = nse_nsefo_orderentry_nnf_v9_51.no_of_records.dissect(buffer, index, packet, parent)

  -- More Records: CHAR
  index, more_records = nse_nsefo_orderentry_nnf_v9_51.more_records.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nse_nsefo_orderentry_nnf_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler.size
  end

  -- Array Of: Portfolio Data
  for portfolio_data_index = 1, 15 do
    index, portfolio_data = nse_nsefo_orderentry_nnf_v9_51.portfolio_data.dissect(buffer, index, packet, parent, portfolio_data_index)
  end

  return index
end

-- Dissect: Exchange Portfolio Response Message
nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.exchange_portfolio_response_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_response_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_response_message.fields(buffer, offset, packet, parent)
  end
end

-- Additional Order Flags
nse_nsefo_orderentry_nnf_v9_51.additional_order_flags = {}

-- Size: Additional Order Flags
nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.size = 1

-- Parse: Additional Order Flags
nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.parse = TvbRange.le_uint

-- Display: Additional Order Flags
nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Boc flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Boc"
  end
  -- Is Col flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Col"
  end
  -- Is Stpc flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Stpc"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Additional Order Flags
nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.bits = function(range, value, packet, parent)

  -- Boc: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.boc, range, value)

  -- Col: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.col, range, value)

  -- Reserved 34: 2 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_34, range, value)

  -- Stpc: 1 Bit Enum with 2 values
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.stpc, range, value)

  -- Reserved 68: 3 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_68, range, value)
end

-- Dissect: Additional Order Flags
nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.size
  local range = buffer(offset, size)
  local value = nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.display(range, value, packet, parent)
  local element = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.additional_order_flags, range, display)

  if show.structs then
    nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- St Order Flags
nse_nsefo_orderentry_nnf_v9_51.st_order_flags = {}

-- Size: St Order Flags
nse_nsefo_orderentry_nnf_v9_51.st_order_flags.size = 2

-- Parse: St Order Flags
nse_nsefo_orderentry_nnf_v9_51.st_order_flags.parse = TvbRange.uint

-- Display: St Order Flags
nse_nsefo_orderentry_nnf_v9_51.st_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Order Pre Open flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Order Pre Open"
  end
  -- Is Frozen flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Frozen"
  end
  -- Is Modified flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Modified"
  end
  -- Is Traded flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Traded"
  end
  -- Is Matched Ind flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Matched Ind"
  end
  -- Is Mf flag set?
  if bit.band(value, 0x0080) ~= 0 then
    flags[#flags + 1] = "Mf"
  end
  -- Is Aon flag set?
  if bit.band(value, 0x0100) ~= 0 then
    flags[#flags + 1] = "Aon"
  end
  -- Is Ioc flag set?
  if bit.band(value, 0x0200) ~= 0 then
    flags[#flags + 1] = "Ioc"
  end
  -- Is Gtc flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Gtc"
  end
  -- Is Day flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Day"
  end
  -- Is Mit flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Mit"
  end
  -- Is Sl flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Sl"
  end
  -- Is Market flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Market"
  end
  -- Is Ato flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Ato"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Order Flags
nse_nsefo_orderentry_nnf_v9_51.st_order_flags.bits = function(range, value, packet, parent)

  -- Reserved 12: 2 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_12, range, value)

  -- Order Pre Open: 1 Bit Enum with 2 values
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_pre_open, range, value)

  -- Frozen: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.frozen, range, value)

  -- Modified: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.modified, range, value)

  -- Traded: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.traded, range, value)

  -- Matched Ind: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.matched_ind, range, value)

  -- Mf: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.mf, range, value)

  -- Aon: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.aon, range, value)

  -- Ioc: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ioc, range, value)

  -- Gtc: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.gtc, range, value)

  -- Day: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.day, range, value)

  -- Mit: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.mit, range, value)

  -- Sl: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sl, range, value)

  -- Market: 1 Bit Enum with 2 values
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market, range, value)

  -- Ato: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ato, range, value)
end

-- Dissect: St Order Flags
nse_nsefo_orderentry_nnf_v9_51.st_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nse_nsefo_orderentry_nnf_v9_51.st_order_flags.size
  local range = buffer(offset, size)
  local value = nse_nsefo_orderentry_nnf_v9_51.st_order_flags.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.st_order_flags.display(range, value, packet, parent)
  local element = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_order_flags, range, display)

  if show.structs then
    nse_nsefo_orderentry_nnf_v9_51.st_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- Ms Spd Leg Info
nse_nsefo_orderentry_nnf_v9_51.ms_spd_leg_info = {}

-- Size: Ms Spd Leg Info
nse_nsefo_orderentry_nnf_v9_51.ms_spd_leg_info.size =
  nse_nsefo_orderentry_nnf_v9_51.token_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.contract_desc.size + 
  nse_nsefo_orderentry_nnf_v9_51.op_broker_id_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.fillerx_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.order_type_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.buy_sell_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.volume_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.price_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_order_flags.size + 
  nse_nsefo_orderentry_nnf_v9_51.open_close_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_y.size

-- Display: Ms Spd Leg Info
nse_nsefo_orderentry_nnf_v9_51.ms_spd_leg_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Ms Spd Leg Info
nse_nsefo_orderentry_nnf_v9_51.ms_spd_leg_info.fields = function(buffer, offset, packet, parent, ms_spd_leg_info_index)
  local index = offset

  -- Implicit Ms Spd Leg Info Index
  if ms_spd_leg_info_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ms_spd_leg_info_index, ms_spd_leg_info_index)
    iteration:set_generated()
  end

  -- Token 2: LONG
  index, token_2 = nse_nsefo_orderentry_nnf_v9_51.token_2.dissect(buffer, index, packet, parent)

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nse_nsefo_orderentry_nnf_v9_51.contract_desc.dissect(buffer, index, packet, parent)

  -- Op Broker Id 2: CHAR
  index, op_broker_id_2 = nse_nsefo_orderentry_nnf_v9_51.op_broker_id_2.dissect(buffer, index, packet, parent)

  -- Fillerx 2: CHAR
  if show.padding then
    index, fillerx_2 = nse_nsefo_orderentry_nnf_v9_51.fillerx_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.fillerx_2.size
  end

  -- Order Type 2: SHORT
  index, order_type_2 = nse_nsefo_orderentry_nnf_v9_51.order_type_2.dissect(buffer, index, packet, parent)

  -- Buy Sell 2: SHORT
  index, buy_sell_2 = nse_nsefo_orderentry_nnf_v9_51.buy_sell_2.dissect(buffer, index, packet, parent)

  -- Disclosed Vol 2: LONG
  index, disclosed_vol_2 = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_2.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining 2: LONG
  index, disclosed_vol_remaining_2 = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_2.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining 2: LONG
  index, total_vol_remaining_2 = nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_2.dissect(buffer, index, packet, parent)

  -- Volume 2: LONG
  index, volume_2 = nse_nsefo_orderentry_nnf_v9_51.volume_2.dissect(buffer, index, packet, parent)

  -- Volume Filled Today 2: LONG
  index, volume_filled_today_2 = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_2.dissect(buffer, index, packet, parent)

  -- Price 2: LONG
  index, price_2 = nse_nsefo_orderentry_nnf_v9_51.price_2.dissect(buffer, index, packet, parent)

  -- Trigger Price 2: LONG
  index, trigger_price_2 = nse_nsefo_orderentry_nnf_v9_51.trigger_price_2.dissect(buffer, index, packet, parent)

  -- Min Fill Aon 2: LONG
  index, min_fill_aon_2 = nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_2.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nse_nsefo_orderentry_nnf_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Open Close 2: CHAR
  index, open_close_2 = nse_nsefo_orderentry_nnf_v9_51.open_close_2.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Filler Y: CHAR
  if show.padding then
    index, filler_y = nse_nsefo_orderentry_nnf_v9_51.filler_y.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_y.size
  end

  return index
end

-- Dissect: Ms Spd Leg Info
nse_nsefo_orderentry_nnf_v9_51.ms_spd_leg_info.dissect = function(buffer, offset, packet, parent, ms_spd_leg_info_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ms_spd_leg_info, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.ms_spd_leg_info.fields(buffer, offset, packet, parent, ms_spd_leg_info_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.ms_spd_leg_info.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.ms_spd_leg_info.fields(buffer, offset, packet, parent, ms_spd_leg_info_index)
  end
end

-- Spread Order Body
nse_nsefo_orderentry_nnf_v9_51.spread_order_body = {}

-- Size: Spread Order Body
nse_nsefo_orderentry_nnf_v9_51.spread_order_body.size =
  nse_nsefo_orderentry_nnf_v9_51.participant_type_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.competitor_period_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.solicitor_period_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.mod_cxl_by_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_9.size + 
  nse_nsefo_orderentry_nnf_v9_51.reason_code_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.start_alpha_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.end_alpha_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.token_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.contract_desc.size + 
  nse_nsefo_orderentry_nnf_v9_51.op_broker_id_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.fillerx_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_options_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.fillery_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.order_type_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.order_number_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.account_number_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.book_type_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.buy_sell_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.volume_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.price_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.good_till_date_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.entry_date_time_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_modified_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_order_flags.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_id_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_id_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_id_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.c_ord_filler.size + 
  nse_nsefo_orderentry_nnf_v9_51.open_close_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.settlor_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.pro_client_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.settlement_period_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_116.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_17.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_18.size + 
  nse_nsefo_orderentry_nnf_v9_51.nnf_field.size + 
  nse_nsefo_orderentry_nnf_v9_51.mkt_replay.size + 
  nse_nsefo_orderentry_nnf_v9_51.pan.size + 
  nse_nsefo_orderentry_nnf_v9_51.algo_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_52.size + 
  nse_nsefo_orderentry_nnf_v9_51.price_diff.size + 
  2 * nse_nsefo_orderentry_nnf_v9_51.ms_spd_leg_info.size

-- Display: Spread Order Body
nse_nsefo_orderentry_nnf_v9_51.spread_order_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Order Body
nse_nsefo_orderentry_nnf_v9_51.spread_order_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Type 1: CHAR
  index, participant_type_1 = nse_nsefo_orderentry_nnf_v9_51.participant_type_1.dissect(buffer, index, packet, parent)

  -- Filler 1: CHAR
  if show.padding then
    index, filler_1 = nse_nsefo_orderentry_nnf_v9_51.filler_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_1.size
  end

  -- Competitor Period 1: SHORT
  index, competitor_period_1 = nse_nsefo_orderentry_nnf_v9_51.competitor_period_1.dissect(buffer, index, packet, parent)

  -- Solicitor Period 1: SHORT
  index, solicitor_period_1 = nse_nsefo_orderentry_nnf_v9_51.solicitor_period_1.dissect(buffer, index, packet, parent)

  -- Mod Cxl By 1: CHAR
  index, mod_cxl_by_1 = nse_nsefo_orderentry_nnf_v9_51.mod_cxl_by_1.dissect(buffer, index, packet, parent)

  -- Filler 9: CHAR
  if show.padding then
    index, filler_9 = nse_nsefo_orderentry_nnf_v9_51.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_9.size
  end

  -- Reason Code 1: SHORT
  index, reason_code_1 = nse_nsefo_orderentry_nnf_v9_51.reason_code_1.dissect(buffer, index, packet, parent)

  -- Start Alpha 1: CHAR
  index, start_alpha_1 = nse_nsefo_orderentry_nnf_v9_51.start_alpha_1.dissect(buffer, index, packet, parent)

  -- End Alpha 1: CHAR
  index, end_alpha_1 = nse_nsefo_orderentry_nnf_v9_51.end_alpha_1.dissect(buffer, index, packet, parent)

  -- Token 1: LONG
  index, token_1 = nse_nsefo_orderentry_nnf_v9_51.token_1.dissect(buffer, index, packet, parent)

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nse_nsefo_orderentry_nnf_v9_51.contract_desc.dissect(buffer, index, packet, parent)

  -- Op Broker Id 1: CHAR
  index, op_broker_id_1 = nse_nsefo_orderentry_nnf_v9_51.op_broker_id_1.dissect(buffer, index, packet, parent)

  -- Fillerx 1: CHAR
  if show.padding then
    index, fillerx_1 = nse_nsefo_orderentry_nnf_v9_51.fillerx_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.fillerx_1.size
  end

  -- Filler Options 1: CHAR
  if show.padding then
    index, filler_options_1 = nse_nsefo_orderentry_nnf_v9_51.filler_options_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_options_1.size
  end

  -- Fillery 1: CHAR
  if show.padding then
    index, fillery_1 = nse_nsefo_orderentry_nnf_v9_51.fillery_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.fillery_1.size
  end

  -- Order Type 1: SHORT
  index, order_type_1 = nse_nsefo_orderentry_nnf_v9_51.order_type_1.dissect(buffer, index, packet, parent)

  -- Order Number 1: DOUBLE
  index, order_number_1 = nse_nsefo_orderentry_nnf_v9_51.order_number_1.dissect(buffer, index, packet, parent)

  -- Account Number 1: CHAR
  index, account_number_1 = nse_nsefo_orderentry_nnf_v9_51.account_number_1.dissect(buffer, index, packet, parent)

  -- Book Type 1: SHORT
  index, book_type_1 = nse_nsefo_orderentry_nnf_v9_51.book_type_1.dissect(buffer, index, packet, parent)

  -- Buy Sell 1: SHORT
  index, buy_sell_1 = nse_nsefo_orderentry_nnf_v9_51.buy_sell_1.dissect(buffer, index, packet, parent)

  -- Disclosed Vol 1: LONG
  index, disclosed_vol_1 = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_1.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining 1: LONG
  index, disclosed_vol_remaining_1 = nse_nsefo_orderentry_nnf_v9_51.disclosed_vol_remaining_1.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining 1: LONG
  index, total_vol_remaining_1 = nse_nsefo_orderentry_nnf_v9_51.total_vol_remaining_1.dissect(buffer, index, packet, parent)

  -- Volume 1: LONG
  index, volume_1 = nse_nsefo_orderentry_nnf_v9_51.volume_1.dissect(buffer, index, packet, parent)

  -- Volume Filled Today 1: LONG
  index, volume_filled_today_1 = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today_1.dissect(buffer, index, packet, parent)

  -- Price 1: LONG
  index, price_1 = nse_nsefo_orderentry_nnf_v9_51.price_1.dissect(buffer, index, packet, parent)

  -- Trigger Price 1: LONG
  index, trigger_price_1 = nse_nsefo_orderentry_nnf_v9_51.trigger_price_1.dissect(buffer, index, packet, parent)

  -- Good Till Date 1: LONG
  index, good_till_date_1 = nse_nsefo_orderentry_nnf_v9_51.good_till_date_1.dissect(buffer, index, packet, parent)

  -- Entry Date Time 1: LONG
  index, entry_date_time_1 = nse_nsefo_orderentry_nnf_v9_51.entry_date_time_1.dissect(buffer, index, packet, parent)

  -- Min Fill Aon 1: LONG
  index, min_fill_aon_1 = nse_nsefo_orderentry_nnf_v9_51.min_fill_aon_1.dissect(buffer, index, packet, parent)

  -- Last Modified 1: LONG
  index, last_modified_1 = nse_nsefo_orderentry_nnf_v9_51.last_modified_1.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nse_nsefo_orderentry_nnf_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id 1: SHORT
  index, branch_id_1 = nse_nsefo_orderentry_nnf_v9_51.branch_id_1.dissect(buffer, index, packet, parent)

  -- Trader Id 1: LONG
  index, trader_id_1 = nse_nsefo_orderentry_nnf_v9_51.trader_id_1.dissect(buffer, index, packet, parent)

  -- Broker Id 1: CHAR
  index, broker_id_1 = nse_nsefo_orderentry_nnf_v9_51.broker_id_1.dissect(buffer, index, packet, parent)

  -- C Ord Filler: CHAR
  index, c_ord_filler = nse_nsefo_orderentry_nnf_v9_51.c_ord_filler.dissect(buffer, index, packet, parent)

  -- Open Close 1: CHAR
  index, open_close_1 = nse_nsefo_orderentry_nnf_v9_51.open_close_1.dissect(buffer, index, packet, parent)

  -- Settlor 1: CHAR
  index, settlor_1 = nse_nsefo_orderentry_nnf_v9_51.settlor_1.dissect(buffer, index, packet, parent)

  -- Pro Client 1: SHORT
  index, pro_client_1 = nse_nsefo_orderentry_nnf_v9_51.pro_client_1.dissect(buffer, index, packet, parent)

  -- Settlement Period 1: SHORT
  index, settlement_period_1 = nse_nsefo_orderentry_nnf_v9_51.settlement_period_1.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Filler 116: CHAR
  if show.padding then
    index, filler_116 = nse_nsefo_orderentry_nnf_v9_51.filler_116.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_116.size
  end

  -- Filler 17: CHAR
  if show.padding then
    index, filler_17 = nse_nsefo_orderentry_nnf_v9_51.filler_17.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_17.size
  end

  -- Filler 18: CHAR
  if show.padding then
    index, filler_18 = nse_nsefo_orderentry_nnf_v9_51.filler_18.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_18.size
  end

  -- Nnf Field: DOUBLE
  index, nnf_field = nse_nsefo_orderentry_nnf_v9_51.nnf_field.dissect(buffer, index, packet, parent)

  -- Mkt Replay: LONG LONG
  index, mkt_replay = nse_nsefo_orderentry_nnf_v9_51.mkt_replay.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nse_nsefo_orderentry_nnf_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nse_nsefo_orderentry_nnf_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnf_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nse_nsefo_orderentry_nnf_v9_51.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_52.size
  end

  -- Price Diff: LONG
  index, price_diff = nse_nsefo_orderentry_nnf_v9_51.price_diff.dissect(buffer, index, packet, parent)

  -- Array Of: Ms Spd Leg Info
  for ms_spd_leg_info_index = 1, 2 do
    index, ms_spd_leg_info = nse_nsefo_orderentry_nnf_v9_51.ms_spd_leg_info.dissect(buffer, index, packet, parent, ms_spd_leg_info_index)
  end

  return index
end

-- Dissect: Spread Order Body
nse_nsefo_orderentry_nnf_v9_51.spread_order_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_order_body, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.spread_order_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.spread_order_body.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.spread_order_body.fields(buffer, offset, packet, parent)
  end
end

-- Order Entry Body
nse_nsefo_orderentry_nnf_v9_51.order_entry_body = {}

-- Size: Order Entry Body
nse_nsefo_orderentry_nnf_v9_51.order_entry_body.size =
  nse_nsefo_orderentry_nnf_v9_51.participant_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.competitor_period.size + 
  nse_nsefo_orderentry_nnf_v9_51.solicitor_period.size + 
  nse_nsefo_orderentry_nnf_v9_51.modified_cancelled_by.size + 
  nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.reason_code.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_4.size + 
  nse_nsefo_orderentry_nnf_v9_51.token_no.size + 
  nse_nsefo_orderentry_nnf_v9_51.contract_desc.size + 
  nse_nsefo_orderentry_nnf_v9_51.counter_party_broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.closeout_flag.size + 
  nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.order_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.order_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.account_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.book_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.size + 
  nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.size + 
  nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.size + 
  nse_nsefo_orderentry_nnf_v9_51.total_volume_remaining.size + 
  nse_nsefo_orderentry_nnf_v9_51.volume.size + 
  nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.size + 
  nse_nsefo_orderentry_nnf_v9_51.price.size + 
  nse_nsefo_orderentry_nnf_v9_51.trigger_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.good_till_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.entry_date_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.minimum_fill_aon_volume.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_modified.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_order_flags.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.c_ord_filler.size + 
  nse_nsefo_orderentry_nnf_v9_51.open_close.size + 
  nse_nsefo_orderentry_nnf_v9_51.settlor.size + 
  nse_nsefo_orderentry_nnf_v9_51.pro_client_indicator.size + 
  nse_nsefo_orderentry_nnf_v9_51.settlement_period.size + 
  nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.size + 
  nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_116.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_17.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_18.size + 
  nse_nsefo_orderentry_nnf_v9_51.nnf_field.size + 
  nse_nsefo_orderentry_nnf_v9_51.mkt_replay.size + 
  nse_nsefo_orderentry_nnf_v9_51.pan.size + 
  nse_nsefo_orderentry_nnf_v9_51.algo_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_52.size

-- Display: Order Entry Body
nse_nsefo_orderentry_nnf_v9_51.order_entry_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry Body
nse_nsefo_orderentry_nnf_v9_51.order_entry_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Type: CHAR
  index, participant_type = nse_nsefo_orderentry_nnf_v9_51.participant_type.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Competitor Period: SHORT
  index, competitor_period = nse_nsefo_orderentry_nnf_v9_51.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nse_nsefo_orderentry_nnf_v9_51.solicitor_period.dissect(buffer, index, packet, parent)

  -- Modified Cancelled By: CHAR
  index, modified_cancelled_by = nse_nsefo_orderentry_nnf_v9_51.modified_cancelled_by.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.size
  end

  -- Reason Code: SHORT
  index, reason_code = nse_nsefo_orderentry_nnf_v9_51.reason_code.dissect(buffer, index, packet, parent)

  -- Reserved 4: LONG
  if show.padding then
    index, reserved_4 = nse_nsefo_orderentry_nnf_v9_51.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_4.size
  end

  -- Token No: LONG
  index, token_no = nse_nsefo_orderentry_nnf_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nse_nsefo_orderentry_nnf_v9_51.contract_desc.dissect(buffer, index, packet, parent)

  -- Counter Party Broker Id: CHAR
  index, counter_party_broker_id = nse_nsefo_orderentry_nnf_v9_51.counter_party_broker_id.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: CHAR
  if show.padding then
    index, third_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.size
  end

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnf_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_2.size
  end

  -- Closeout Flag: CHAR
  index, closeout_flag = nse_nsefo_orderentry_nnf_v9_51.closeout_flag.dissect(buffer, index, packet, parent)

  -- Fourth Reserved 1: CHAR
  if show.padding then
    index, fourth_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.size
  end

  -- Order Type: SHORT
  index, order_type = nse_nsefo_orderentry_nnf_v9_51.order_type.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nse_nsefo_orderentry_nnf_v9_51.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nse_nsefo_orderentry_nnf_v9_51.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nse_nsefo_orderentry_nnf_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: SHORT
  index, buy_sell_indicator = nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Disclosed Volume: LONG
  index, disclosed_volume = nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume Remaining: LONG
  index, disclosed_volume_remaining = nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.dissect(buffer, index, packet, parent)

  -- Total Volume Remaining: LONG
  index, total_volume_remaining = nse_nsefo_orderentry_nnf_v9_51.total_volume_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nse_nsefo_orderentry_nnf_v9_51.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nsefo_orderentry_nnf_v9_51.price.dissect(buffer, index, packet, parent)

  -- Trigger Price: LONG
  index, trigger_price = nse_nsefo_orderentry_nnf_v9_51.trigger_price.dissect(buffer, index, packet, parent)

  -- Good Till Date: LONG
  index, good_till_date = nse_nsefo_orderentry_nnf_v9_51.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nse_nsefo_orderentry_nnf_v9_51.entry_date_time.dissect(buffer, index, packet, parent)

  -- Minimum Fill Aon Volume: LONG
  index, minimum_fill_aon_volume = nse_nsefo_orderentry_nnf_v9_51.minimum_fill_aon_volume.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nse_nsefo_orderentry_nnf_v9_51.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nse_nsefo_orderentry_nnf_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nse_nsefo_orderentry_nnf_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nsefo_orderentry_nnf_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- C Ord Filler: CHAR
  index, c_ord_filler = nse_nsefo_orderentry_nnf_v9_51.c_ord_filler.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nse_nsefo_orderentry_nnf_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nse_nsefo_orderentry_nnf_v9_51.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client Indicator: SHORT
  index, pro_client_indicator = nse_nsefo_orderentry_nnf_v9_51.pro_client_indicator.dissect(buffer, index, packet, parent)

  -- Settlement Period: SHORT
  index, settlement_period = nse_nsefo_orderentry_nnf_v9_51.settlement_period.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Fifth Reserved 1: CHAR
  if show.padding then
    index, fifth_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.size
  end

  -- Filler 116: CHAR
  if show.padding then
    index, filler_116 = nse_nsefo_orderentry_nnf_v9_51.filler_116.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_116.size
  end

  -- Filler 17: CHAR
  if show.padding then
    index, filler_17 = nse_nsefo_orderentry_nnf_v9_51.filler_17.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_17.size
  end

  -- Filler 18: CHAR
  if show.padding then
    index, filler_18 = nse_nsefo_orderentry_nnf_v9_51.filler_18.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_18.size
  end

  -- Nnf Field: DOUBLE
  index, nnf_field = nse_nsefo_orderentry_nnf_v9_51.nnf_field.dissect(buffer, index, packet, parent)

  -- Mkt Replay: LONG LONG
  index, mkt_replay = nse_nsefo_orderentry_nnf_v9_51.mkt_replay.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nse_nsefo_orderentry_nnf_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nse_nsefo_orderentry_nnf_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Second Reserved 2: CHAR
  if show.padding then
    index, second_reserved_2 = nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.second_reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nse_nsefo_orderentry_nnf_v9_51.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_52.size
  end

  return index
end

-- Dissect: Order Entry Body
nse_nsefo_orderentry_nnf_v9_51.order_entry_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_entry_body, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.order_entry_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.order_entry_body.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.order_entry_body.fields(buffer, offset, packet, parent)
  end
end

-- Cancellation Confirmation Body
nse_nsefo_orderentry_nnf_v9_51.cancellation_confirmation_body = {}

-- Dispatch: Cancellation Confirmation Body
nse_nsefo_orderentry_nnf_v9_51.cancellation_confirmation_body.dispatch = {
  [316] = nse_nsefo_orderentry_nnf_v9_51.order_entry_body.dissect,
  [480] = nse_nsefo_orderentry_nnf_v9_51.spread_order_body.dissect,
}

-- Dissect: Cancellation Confirmation Body
nse_nsefo_orderentry_nnf_v9_51.cancellation_confirmation_body.dissect = function(buffer, offset, packet, parent, message_length)
  local dissect = nse_nsefo_orderentry_nnf_v9_51.cancellation_confirmation_body.dispatch[message_length]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- Order Cancellation Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_cancellation_confirmation_message = {}

-- Calculate size of: Order Cancellation Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_cancellation_confirmation_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Cancellation Confirmation Body field
  local cancellation_confirmation_body_offset = offset + index
  local cancellation_confirmation_body_type = buffer(cancellation_confirmation_body_offset - 2, 2):int()
  index = index + nse_nsefo_orderentry_nnf_v9_51.cancellation_confirmation_body.size(buffer, cancellation_confirmation_body_offset, cancellation_confirmation_body_type)

  return index
end

-- Display: Order Cancellation Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_cancellation_confirmation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancellation Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_cancellation_confirmation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):int()

  -- Cancellation Confirmation Body: Runtime Type with 2 branches
  index = nse_nsefo_orderentry_nnf_v9_51.cancellation_confirmation_body.dissect(buffer, index, packet, parent, message_length)

  return index
end

-- Dissect: Order Cancellation Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_cancellation_confirmation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_cancellation_confirmation_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.order_cancellation_confirmation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = nse_nsefo_orderentry_nnf_v9_51.order_cancellation_confirmation_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.order_cancellation_confirmation_message.fields(buffer, offset, packet, parent)
  end
end

-- Giveup
nse_nsefo_orderentry_nnf_v9_51.giveup = {}

-- Size: Giveup
nse_nsefo_orderentry_nnf_v9_51.giveup.size =
  nse_nsefo_orderentry_nnf_v9_51.order_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.fill_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.instrument_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.symbol.size + 
  nse_nsefo_orderentry_nnf_v9_51.expiry_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.strike_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.option_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.ca_level.size + 
  nse_nsefo_orderentry_nnf_v9_51.fill_volume.size + 
  nse_nsefo_orderentry_nnf_v9_51.fill_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler.size + 
  nse_nsefo_orderentry_nnf_v9_51.buy_sell.size + 
  nse_nsefo_orderentry_nnf_v9_51.book_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_modified_date_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.initiated_by_control.size + 
  nse_nsefo_orderentry_nnf_v9_51.open_close.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.participant.size + 
  nse_nsefo_orderentry_nnf_v9_51.giveup_flag.size + 
  nse_nsefo_orderentry_nnf_v9_51.deleted.size

-- Display: Giveup
nse_nsefo_orderentry_nnf_v9_51.giveup.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Giveup
nse_nsefo_orderentry_nnf_v9_51.giveup.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Number: DOUBLE
  index, order_number = nse_nsefo_orderentry_nnf_v9_51.order_number.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nse_nsefo_orderentry_nnf_v9_51.fill_number.dissect(buffer, index, packet, parent)

  -- Instrument Name: CHAR
  index, instrument_name = nse_nsefo_orderentry_nnf_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nse_nsefo_orderentry_nnf_v9_51.symbol.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nse_nsefo_orderentry_nnf_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nse_nsefo_orderentry_nnf_v9_51.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nse_nsefo_orderentry_nnf_v9_51.option_type.dissect(buffer, index, packet, parent)

  -- Ca Level: SHORT
  index, ca_level = nse_nsefo_orderentry_nnf_v9_51.ca_level.dissect(buffer, index, packet, parent)

  -- Fill Volume: LONG
  index, fill_volume = nse_nsefo_orderentry_nnf_v9_51.fill_volume.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nse_nsefo_orderentry_nnf_v9_51.fill_price.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nse_nsefo_orderentry_nnf_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler.size
  end

  -- Buy Sell: SHORT
  index, buy_sell = nse_nsefo_orderentry_nnf_v9_51.buy_sell.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nse_nsefo_orderentry_nnf_v9_51.book_type.dissect(buffer, index, packet, parent)

  -- Last Modified Date Time: LONG
  index, last_modified_date_time = nse_nsefo_orderentry_nnf_v9_51.last_modified_date_time.dissect(buffer, index, packet, parent)

  -- Initiated By Control: CHAR
  index, initiated_by_control = nse_nsefo_orderentry_nnf_v9_51.initiated_by_control.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nse_nsefo_orderentry_nnf_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Participant: CHAR
  index, participant = nse_nsefo_orderentry_nnf_v9_51.participant.dissect(buffer, index, packet, parent)

  -- Giveup Flag: CHAR
  index, giveup_flag = nse_nsefo_orderentry_nnf_v9_51.giveup_flag.dissect(buffer, index, packet, parent)

  -- Deleted: CHAR
  index, deleted = nse_nsefo_orderentry_nnf_v9_51.deleted.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Giveup
nse_nsefo_orderentry_nnf_v9_51.giveup.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.giveup, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.giveup.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.giveup.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.giveup.fields(buffer, offset, packet, parent)
  end
end

-- Giveup Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.giveup_confirmation_message = {}

-- Size: Giveup Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.giveup_confirmation_message.size =
  nse_nsefo_orderentry_nnf_v9_51.reason_code.size + 
  nse_nsefo_orderentry_nnf_v9_51.giveup.size

-- Display: Giveup Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.giveup_confirmation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Giveup Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.giveup_confirmation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason Code: SHORT
  index, reason_code = nse_nsefo_orderentry_nnf_v9_51.reason_code.dissect(buffer, index, packet, parent)

  -- Giveup: Struct of 21 fields
  index, giveup = nse_nsefo_orderentry_nnf_v9_51.giveup.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Giveup Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.giveup_confirmation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.giveup_confirmation_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.giveup_confirmation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.giveup_confirmation_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.giveup_confirmation_message.fields(buffer, offset, packet, parent)
  end
end

-- User Address Unlock Approve Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_approve_message = {}

-- Size: User Address Unlock Approve Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_approve_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_36.size

-- Display: User Address Unlock Approve Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_approve_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Address Unlock Approve Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_approve_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 36: CHAR
  if show.padding then
    index, reserved_36 = nse_nsefo_orderentry_nnf_v9_51.reserved_36.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_36.size
  end

  return index
end

-- Dissect: User Address Unlock Approve Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_approve_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_address_unlock_approve_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_approve_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_approve_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_approve_message.fields(buffer, offset, packet, parent)
  end
end

-- User Address Unlock Confirm Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_confirm_message = {}

-- Size: User Address Unlock Confirm Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_confirm_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_36.size

-- Display: User Address Unlock Confirm Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_confirm_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Address Unlock Confirm Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_confirm_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 36: CHAR
  if show.padding then
    index, reserved_36 = nse_nsefo_orderentry_nnf_v9_51.reserved_36.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_36.size
  end

  return index
end

-- Dissect: User Address Unlock Confirm Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_confirm_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_address_unlock_confirm_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_confirm_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_confirm_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_confirm_message.fields(buffer, offset, packet, parent)
  end
end

-- User Trade Modify Cancel Status Change Response Message
nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_response_message = {}

-- Size: User Trade Modify Cancel Status Change Response Message
nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_response_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size

-- Display: User Trade Modify Cancel Status Change Response Message
nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Trade Modify Cancel Status Change Response Message
nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Trd Mod Cxl Bit: CHAR
  index, trd_mod_cxl_bit = nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  return index
end

-- Dissect: User Trade Modify Cancel Status Change Response Message
nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_trade_modify_cancel_status_change_response_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_response_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_response_message.fields(buffer, offset, packet, parent)
  end
end

-- Collateral User Status Change Response Message
nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_response_message = {}

-- Size: Collateral User Status Change Response Message
nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_response_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.col_user_bit.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size

-- Display: Collateral User Status Change Response Message
nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Collateral User Status Change Response Message
nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Col User Bit: CHAR
  index, col_user_bit = nse_nsefo_orderentry_nnf_v9_51.col_user_bit.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  return index
end

-- Dissect: Collateral User Status Change Response Message
nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.collateral_user_status_change_response_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_response_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_response_message.fields(buffer, offset, packet, parent)
  end
end

-- Contingency Broadcast Message
nse_nsefo_orderentry_nnf_v9_51.contingency_broadcast_message = {}

-- Size: Contingency Broadcast Message
nse_nsefo_orderentry_nnf_v9_51.contingency_broadcast_message.size =
  nse_nsefo_orderentry_nnf_v9_51.stream_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.outage_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_200.size

-- Display: Contingency Broadcast Message
nse_nsefo_orderentry_nnf_v9_51.contingency_broadcast_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contingency Broadcast Message
nse_nsefo_orderentry_nnf_v9_51.contingency_broadcast_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Stream Number: SHORT
  index, stream_number = nse_nsefo_orderentry_nnf_v9_51.stream_number.dissect(buffer, index, packet, parent)

  -- Outage Status: SHORT
  index, outage_status = nse_nsefo_orderentry_nnf_v9_51.outage_status.dissect(buffer, index, packet, parent)

  -- Reserved 200: CHAR
  if show.padding then
    index, reserved_200 = nse_nsefo_orderentry_nnf_v9_51.reserved_200.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_200.size
  end

  return index
end

-- Dissect: Contingency Broadcast Message
nse_nsefo_orderentry_nnf_v9_51.contingency_broadcast_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.contingency_broadcast_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.contingency_broadcast_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.contingency_broadcast_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.contingency_broadcast_message.fields(buffer, offset, packet, parent)
  end
end

-- Box Sign On Request Out Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_out_message = {}

-- Size: Box Sign On Request Out Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_out_message.size =
  nse_nsefo_orderentry_nnf_v9_51.box_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_10.size

-- Display: Box Sign On Request Out Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Box Sign On Request Out Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nsefo_orderentry_nnf_v9_51.box_id.dissect(buffer, index, packet, parent)

  -- Reserved 10: CHAR
  if show.padding then
    index, reserved_10 = nse_nsefo_orderentry_nnf_v9_51.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_10.size
  end

  return index
end

-- Dissect: Box Sign On Request Out Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.box_sign_on_request_out_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_out_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_out_message.fields(buffer, offset, packet, parent)
  end
end

-- Secure Box Registration Response Out Message
nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_response_out_message = {}

-- Display: Secure Box Registration Response Out Message
nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_response_out_message.display = function(packet, parent, length)
  return "Secure Box Registration Response Out Message"
end


-- Dissect: Secure Box Registration Response Out Message
nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_response_out_message.dissect = function(buffer, offset, packet, parent)
  local display = nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_response_out_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- Contracts Details
nse_nsefo_orderentry_nnf_v9_51.contracts_details = {}

-- Size: Contracts Details
nse_nsefo_orderentry_nnf_v9_51.contracts_details.size =
  nse_nsefo_orderentry_nnf_v9_51.token.size + 
  nse_nsefo_orderentry_nnf_v9_51.nse_symbol.size + 
  nse_nsefo_orderentry_nnf_v9_51.instrument_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.exp_day.size + 
  nse_nsefo_orderentry_nnf_v9_51.exp_month.size + 
  nse_nsefo_orderentry_nnf_v9_51.exp_year.size + 
  nse_nsefo_orderentry_nnf_v9_51.option_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.strike_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.bid_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.ask_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.bid_size.size + 
  nse_nsefo_orderentry_nnf_v9_51.ask_size.size + 
  nse_nsefo_orderentry_nnf_v9_51.open.size + 
  nse_nsefo_orderentry_nnf_v9_51.high.size + 
  nse_nsefo_orderentry_nnf_v9_51.low.size + 
  nse_nsefo_orderentry_nnf_v9_51.last.size + 
  nse_nsefo_orderentry_nnf_v9_51.close.size + 
  nse_nsefo_orderentry_nnf_v9_51.prev_close.size + 
  nse_nsefo_orderentry_nnf_v9_51.limit_high.size + 
  nse_nsefo_orderentry_nnf_v9_51.limit_low.size + 
  nse_nsefo_orderentry_nnf_v9_51.total_trades.size + 
  nse_nsefo_orderentry_nnf_v9_51.open_interest_double.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_4.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_3.size

-- Display: Contracts Details
nse_nsefo_orderentry_nnf_v9_51.contracts_details.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Contracts Details
nse_nsefo_orderentry_nnf_v9_51.contracts_details.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nse_nsefo_orderentry_nnf_v9_51.token.dissect(buffer, index, packet, parent)

  -- Nse Symbol: CHAR
  index, nse_symbol = nse_nsefo_orderentry_nnf_v9_51.nse_symbol.dissect(buffer, index, packet, parent)

  -- Instrument Name: CHAR
  index, instrument_name = nse_nsefo_orderentry_nnf_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Exp Day: SHORT
  index, exp_day = nse_nsefo_orderentry_nnf_v9_51.exp_day.dissect(buffer, index, packet, parent)

  -- Exp Month: SHORT
  index, exp_month = nse_nsefo_orderentry_nnf_v9_51.exp_month.dissect(buffer, index, packet, parent)

  -- Exp Year: SHORT
  index, exp_year = nse_nsefo_orderentry_nnf_v9_51.exp_year.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nse_nsefo_orderentry_nnf_v9_51.option_type.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nse_nsefo_orderentry_nnf_v9_51.strike_price.dissect(buffer, index, packet, parent)

  -- Bid Price: LONG
  index, bid_price = nse_nsefo_orderentry_nnf_v9_51.bid_price.dissect(buffer, index, packet, parent)

  -- Ask Price: LONG
  index, ask_price = nse_nsefo_orderentry_nnf_v9_51.ask_price.dissect(buffer, index, packet, parent)

  -- Bid Size: DOUBLE
  index, bid_size = nse_nsefo_orderentry_nnf_v9_51.bid_size.dissect(buffer, index, packet, parent)

  -- Ask Size: DOUBLE
  index, ask_size = nse_nsefo_orderentry_nnf_v9_51.ask_size.dissect(buffer, index, packet, parent)

  -- Open: LONG
  index, open = nse_nsefo_orderentry_nnf_v9_51.open.dissect(buffer, index, packet, parent)

  -- High: LONG
  index, high = nse_nsefo_orderentry_nnf_v9_51.high.dissect(buffer, index, packet, parent)

  -- Low: LONG
  index, low = nse_nsefo_orderentry_nnf_v9_51.low.dissect(buffer, index, packet, parent)

  -- Last: LONG
  index, last = nse_nsefo_orderentry_nnf_v9_51.last.dissect(buffer, index, packet, parent)

  -- Close: LONG
  index, close = nse_nsefo_orderentry_nnf_v9_51.close.dissect(buffer, index, packet, parent)

  -- Prev Close: LONG
  index, prev_close = nse_nsefo_orderentry_nnf_v9_51.prev_close.dissect(buffer, index, packet, parent)

  -- Limit High: LONG
  index, limit_high = nse_nsefo_orderentry_nnf_v9_51.limit_high.dissect(buffer, index, packet, parent)

  -- Limit Low: LONG
  index, limit_low = nse_nsefo_orderentry_nnf_v9_51.limit_low.dissect(buffer, index, packet, parent)

  -- Total Trades: DOUBLE
  index, total_trades = nse_nsefo_orderentry_nnf_v9_51.total_trades.dissect(buffer, index, packet, parent)

  -- Open Interest Double: DOUBLE
  index, open_interest_double = nse_nsefo_orderentry_nnf_v9_51.open_interest_double.dissect(buffer, index, packet, parent)

  -- Filler 4: LONG
  if show.padding then
    index, filler_4 = nse_nsefo_orderentry_nnf_v9_51.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_4.size
  end

  -- Filler 2: LONG
  if show.padding then
    index, filler_2 = nse_nsefo_orderentry_nnf_v9_51.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_2.size
  end

  -- Filler 3: LONG
  if show.padding then
    index, filler_3 = nse_nsefo_orderentry_nnf_v9_51.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_3.size
  end

  return index
end

-- Dissect: Contracts Details
nse_nsefo_orderentry_nnf_v9_51.contracts_details.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.contracts_details, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.contracts_details.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.contracts_details.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.contracts_details.fields(buffer, offset, packet, parent)
  end
end

-- Global Contracts Message
nse_nsefo_orderentry_nnf_v9_51.global_contracts_message = {}

-- Size: Global Contracts Message
nse_nsefo_orderentry_nnf_v9_51.global_contracts_message.size =
  nse_nsefo_orderentry_nnf_v9_51.contracts_details.size

-- Display: Global Contracts Message
nse_nsefo_orderentry_nnf_v9_51.global_contracts_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Global Contracts Message
nse_nsefo_orderentry_nnf_v9_51.global_contracts_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Contracts Details: Struct of 25 fields
  index, contracts_details = nse_nsefo_orderentry_nnf_v9_51.contracts_details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Global Contracts Message
nse_nsefo_orderentry_nnf_v9_51.global_contracts_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.global_contracts_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.global_contracts_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.global_contracts_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.global_contracts_message.fields(buffer, offset, packet, parent)
  end
end

-- Index Details
nse_nsefo_orderentry_nnf_v9_51.index_details = {}

-- Size: Index Details
nse_nsefo_orderentry_nnf_v9_51.index_details.size =
  nse_nsefo_orderentry_nnf_v9_51.token.size + 
  nse_nsefo_orderentry_nnf_v9_51.name.size + 
  nse_nsefo_orderentry_nnf_v9_51.open.size + 
  nse_nsefo_orderentry_nnf_v9_51.high.size + 
  nse_nsefo_orderentry_nnf_v9_51.low.size + 
  nse_nsefo_orderentry_nnf_v9_51.last.size + 
  nse_nsefo_orderentry_nnf_v9_51.close.size + 
  nse_nsefo_orderentry_nnf_v9_51.prev_close.size + 
  nse_nsefo_orderentry_nnf_v9_51.life_high.size + 
  nse_nsefo_orderentry_nnf_v9_51.life_low.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_4.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler_3.size

-- Display: Index Details
nse_nsefo_orderentry_nnf_v9_51.index_details.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Details
nse_nsefo_orderentry_nnf_v9_51.index_details.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nse_nsefo_orderentry_nnf_v9_51.token.dissect(buffer, index, packet, parent)

  -- Name: CHAR
  index, name = nse_nsefo_orderentry_nnf_v9_51.name.dissect(buffer, index, packet, parent)

  -- Open: LONG
  index, open = nse_nsefo_orderentry_nnf_v9_51.open.dissect(buffer, index, packet, parent)

  -- High: LONG
  index, high = nse_nsefo_orderentry_nnf_v9_51.high.dissect(buffer, index, packet, parent)

  -- Low: LONG
  index, low = nse_nsefo_orderentry_nnf_v9_51.low.dissect(buffer, index, packet, parent)

  -- Last: LONG
  index, last = nse_nsefo_orderentry_nnf_v9_51.last.dissect(buffer, index, packet, parent)

  -- Close: LONG
  index, close = nse_nsefo_orderentry_nnf_v9_51.close.dissect(buffer, index, packet, parent)

  -- Prev Close: LONG
  index, prev_close = nse_nsefo_orderentry_nnf_v9_51.prev_close.dissect(buffer, index, packet, parent)

  -- Life High: LONG
  index, life_high = nse_nsefo_orderentry_nnf_v9_51.life_high.dissect(buffer, index, packet, parent)

  -- Life Low: LONG
  index, life_low = nse_nsefo_orderentry_nnf_v9_51.life_low.dissect(buffer, index, packet, parent)

  -- Filler 4: LONG
  if show.padding then
    index, filler_4 = nse_nsefo_orderentry_nnf_v9_51.filler_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_4.size
  end

  -- Filler 2: LONG
  if show.padding then
    index, filler_2 = nse_nsefo_orderentry_nnf_v9_51.filler_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_2.size
  end

  -- Filler 3: LONG
  if show.padding then
    index, filler_3 = nse_nsefo_orderentry_nnf_v9_51.filler_3.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler_3.size
  end

  return index
end

-- Dissect: Index Details
nse_nsefo_orderentry_nnf_v9_51.index_details.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.index_details, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.index_details.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.index_details.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.index_details.fields(buffer, offset, packet, parent)
  end
end

-- Global Indices Message
nse_nsefo_orderentry_nnf_v9_51.global_indices_message = {}

-- Size: Global Indices Message
nse_nsefo_orderentry_nnf_v9_51.global_indices_message.size =
  nse_nsefo_orderentry_nnf_v9_51.index_details.size

-- Display: Global Indices Message
nse_nsefo_orderentry_nnf_v9_51.global_indices_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Global Indices Message
nse_nsefo_orderentry_nnf_v9_51.global_indices_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Index Details: Struct of 13 fields
  index, index_details = nse_nsefo_orderentry_nnf_v9_51.index_details.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Global Indices Message
nse_nsefo_orderentry_nnf_v9_51.global_indices_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.global_indices_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.global_indices_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.global_indices_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.global_indices_message.fields(buffer, offset, packet, parent)
  end
end

-- Report Trailer Body
nse_nsefo_orderentry_nnf_v9_51.report_trailer_body = {}

-- Size: Report Trailer Body
nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.size =
  nse_nsefo_orderentry_nnf_v9_51.number_of_packets.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size

-- Display: Report Trailer Body
nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Report Trailer Body
nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Packets: LONG
  index, number_of_packets = nse_nsefo_orderentry_nnf_v9_51.number_of_packets.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  return index
end

-- Dissect: Report Trailer Body
nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.report_trailer_body, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.fields(buffer, offset, packet, parent)
  end
end

-- Spd Stats Data
nse_nsefo_orderentry_nnf_v9_51.spd_stats_data = {}

-- Size: Spd Stats Data
nse_nsefo_orderentry_nnf_v9_51.spd_stats_data.size =
  nse_nsefo_orderentry_nnf_v9_51.market_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.instrumentname_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.symbol_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.expirydate_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.optiontype_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.calevel_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.instrumentname_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.symbol_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.expirydate_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.optiontype_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.calevel_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.openpd.size + 
  nse_nsefo_orderentry_nnf_v9_51.hipd.size + 
  nse_nsefo_orderentry_nnf_v9_51.lowpd.size + 
  nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.size + 
  nse_nsefo_orderentry_nnf_v9_51.noofcontractstraded.size

-- Display: Spd Stats Data
nse_nsefo_orderentry_nnf_v9_51.spd_stats_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spd Stats Data
nse_nsefo_orderentry_nnf_v9_51.spd_stats_data.fields = function(buffer, offset, packet, parent, spd_stats_data_index)
  local index = offset

  -- Implicit Spd Stats Data Index
  if spd_stats_data_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spd_stats_data_index, spd_stats_data_index)
    iteration:set_generated()
  end

  -- Market Type: SHORT
  index, market_type = nse_nsefo_orderentry_nnf_v9_51.market_type.dissect(buffer, index, packet, parent)

  -- Instrumentname 1: CHAR
  index, instrumentname_1 = nse_nsefo_orderentry_nnf_v9_51.instrumentname_1.dissect(buffer, index, packet, parent)

  -- Symbol 1: CHAR
  index, symbol_1 = nse_nsefo_orderentry_nnf_v9_51.symbol_1.dissect(buffer, index, packet, parent)

  -- Expirydate 1: LONG
  index, expirydate_1 = nse_nsefo_orderentry_nnf_v9_51.expirydate_1.dissect(buffer, index, packet, parent)

  -- Strikeprice 1: LONG
  index, strikeprice_1 = nse_nsefo_orderentry_nnf_v9_51.strikeprice_1.dissect(buffer, index, packet, parent)

  -- Optiontype 1: CHAR
  index, optiontype_1 = nse_nsefo_orderentry_nnf_v9_51.optiontype_1.dissect(buffer, index, packet, parent)

  -- Calevel 1: SHORT
  index, calevel_1 = nse_nsefo_orderentry_nnf_v9_51.calevel_1.dissect(buffer, index, packet, parent)

  -- Instrumentname 2: CHAR
  index, instrumentname_2 = nse_nsefo_orderentry_nnf_v9_51.instrumentname_2.dissect(buffer, index, packet, parent)

  -- Symbol 2: CHAR
  index, symbol_2 = nse_nsefo_orderentry_nnf_v9_51.symbol_2.dissect(buffer, index, packet, parent)

  -- Expirydate 2: LONG
  index, expirydate_2 = nse_nsefo_orderentry_nnf_v9_51.expirydate_2.dissect(buffer, index, packet, parent)

  -- Strikeprice 2: LONG
  index, strikeprice_2 = nse_nsefo_orderentry_nnf_v9_51.strikeprice_2.dissect(buffer, index, packet, parent)

  -- Optiontype 2: CHAR
  index, optiontype_2 = nse_nsefo_orderentry_nnf_v9_51.optiontype_2.dissect(buffer, index, packet, parent)

  -- Calevel 2: SHORT
  index, calevel_2 = nse_nsefo_orderentry_nnf_v9_51.calevel_2.dissect(buffer, index, packet, parent)

  -- Openpd: LONG
  index, openpd = nse_nsefo_orderentry_nnf_v9_51.openpd.dissect(buffer, index, packet, parent)

  -- Hipd: LONG
  index, hipd = nse_nsefo_orderentry_nnf_v9_51.hipd.dissect(buffer, index, packet, parent)

  -- Lowpd: LONG
  index, lowpd = nse_nsefo_orderentry_nnf_v9_51.lowpd.dissect(buffer, index, packet, parent)

  -- Lasttradedpd: LONG
  index, lasttradedpd = nse_nsefo_orderentry_nnf_v9_51.lasttradedpd.dissect(buffer, index, packet, parent)

  -- Noofcontractstraded: LONG
  index, noofcontractstraded = nse_nsefo_orderentry_nnf_v9_51.noofcontractstraded.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spd Stats Data
nse_nsefo_orderentry_nnf_v9_51.spd_stats_data.dissect = function(buffer, offset, packet, parent, spd_stats_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spd_stats_data, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.spd_stats_data.fields(buffer, offset, packet, parent, spd_stats_data_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.spd_stats_data.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.spd_stats_data.fields(buffer, offset, packet, parent, spd_stats_data_index)
  end
end

-- Spread Report Statistics Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body = {}

-- Size: Spread Report Statistics Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body.size =
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.no_of_records.size + 
  3 * nse_nsefo_orderentry_nnf_v9_51.spd_stats_data.size

-- Display: Spread Report Statistics Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Report Statistics Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- No Of Records: SHORT
  index, no_of_records = nse_nsefo_orderentry_nnf_v9_51.no_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Spd Stats Data
  for spd_stats_data_index = 1, 3 do
    index, spd_stats_data = nse_nsefo_orderentry_nnf_v9_51.spd_stats_data.dissect(buffer, index, packet, parent, spd_stats_data_index)
  end

  return index
end

-- Dissect: Spread Report Statistics Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_report_statistics_body, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body.fields(buffer, offset, packet, parent)
  end
end

-- Spread Report Header Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body = {}

-- Size: Spread Report Header Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body.size =
  nse_nsefo_orderentry_nnf_v9_51.org_scope.size + 
  nse_nsefo_orderentry_nnf_v9_51.report_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_name.size

-- Display: Spread Report Header Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Report Header Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Org Scope: CHAR
  index, org_scope = nse_nsefo_orderentry_nnf_v9_51.org_scope.dissect(buffer, index, packet, parent)

  -- Report Date: LONG
  index, report_date = nse_nsefo_orderentry_nnf_v9_51.report_date.dissect(buffer, index, packet, parent)

  -- User Type: SHORT
  index, user_type = nse_nsefo_orderentry_nnf_v9_51.user_type.dissect(buffer, index, packet, parent)

  -- Broker Number: CHAR
  index, broker_number = nse_nsefo_orderentry_nnf_v9_51.broker_number.dissect(buffer, index, packet, parent)

  -- Broker Name: CHAR
  index, broker_name = nse_nsefo_orderentry_nnf_v9_51.broker_name.dissect(buffer, index, packet, parent)

  -- Trader Number: LONG
  index, trader_number = nse_nsefo_orderentry_nnf_v9_51.trader_number.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nse_nsefo_orderentry_nnf_v9_51.trader_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Report Header Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_report_header_body, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body.fields(buffer, offset, packet, parent)
  end
end

-- Spread Report Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_body = {}

-- Dispatch: Spread Report Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_body.dispatch = {
  ["H"] = nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body.dissect,
  ["X"] = nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body.dissect,
  ["L"] = nse_nsefo_orderentry_nnf_v9_51.spread_report_header_body.dissect,
  ["R"] = nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body.dissect,
  ["Y"] = nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body.dissect,
  ["M"] = nse_nsefo_orderentry_nnf_v9_51.spread_report_statistics_body.dissect,
  ["T"] = nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.dissect,
  ["Z"] = nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.dissect,
  ["N"] = nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.dissect,
}

-- Dissect: Spread Report Body
nse_nsefo_orderentry_nnf_v9_51.spread_report_body.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nse_nsefo_orderentry_nnf_v9_51.spread_report_body.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- Spread Bhavcopy Message
nse_nsefo_orderentry_nnf_v9_51.spread_bhavcopy_message = {}

-- Calculate size of: Spread Bhavcopy Message
nse_nsefo_orderentry_nnf_v9_51.spread_bhavcopy_message.size = function(buffer, offset)
  local index = 0

  index = index + nse_nsefo_orderentry_nnf_v9_51.message_type.size

  -- Calculate runtime size of Spread Report Body field
  local spread_report_body_offset = offset + index
  local spread_report_body_type = buffer(spread_report_body_offset - 1, 1):string()
  index = index + nse_nsefo_orderentry_nnf_v9_51.spread_report_body.size(buffer, spread_report_body_offset, spread_report_body_type)

  return index
end

-- Display: Spread Bhavcopy Message
nse_nsefo_orderentry_nnf_v9_51.spread_bhavcopy_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Bhavcopy Message
nse_nsefo_orderentry_nnf_v9_51.spread_bhavcopy_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: CHAR
  index, message_type = nse_nsefo_orderentry_nnf_v9_51.message_type.dissect(buffer, index, packet, parent)

  -- Spread Report Body: Runtime Type with 3 branches
  index = nse_nsefo_orderentry_nnf_v9_51.spread_report_body.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Spread Bhavcopy Message
nse_nsefo_orderentry_nnf_v9_51.spread_bhavcopy_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_bhavcopy_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.spread_bhavcopy_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.spread_bhavcopy_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.spread_bhavcopy_message.fields(buffer, offset, packet, parent)
  end
end

-- Index Data
nse_nsefo_orderentry_nnf_v9_51.index_data = {}

-- Size: Index Data
nse_nsefo_orderentry_nnf_v9_51.index_data.size =
  nse_nsefo_orderentry_nnf_v9_51.sector_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.index_value.size

-- Display: Index Data
nse_nsefo_orderentry_nnf_v9_51.index_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Data
nse_nsefo_orderentry_nnf_v9_51.index_data.fields = function(buffer, offset, packet, parent, index_data_index)
  local index = offset

  -- Implicit Index Data Index
  if index_data_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.index_data_index, index_data_index)
    iteration:set_generated()
  end

  -- Sector Name: CHAR
  index, sector_name = nse_nsefo_orderentry_nnf_v9_51.sector_name.dissect(buffer, index, packet, parent)

  -- Index Value: LONG
  index, index_value = nse_nsefo_orderentry_nnf_v9_51.index_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Data
nse_nsefo_orderentry_nnf_v9_51.index_data.dissect = function(buffer, offset, packet, parent, index_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.index_data, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.index_data.fields(buffer, offset, packet, parent, index_data_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.index_data.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.index_data.fields(buffer, offset, packet, parent, index_data_index)
  end
end

-- Sector Index Report Message
nse_nsefo_orderentry_nnf_v9_51.sector_index_report_message = {}

-- Size: Sector Index Report Message
nse_nsefo_orderentry_nnf_v9_51.sector_index_report_message.size =
  nse_nsefo_orderentry_nnf_v9_51.message_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.industry_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.size + 
  10 * nse_nsefo_orderentry_nnf_v9_51.index_data.size

-- Display: Sector Index Report Message
nse_nsefo_orderentry_nnf_v9_51.sector_index_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sector Index Report Message
nse_nsefo_orderentry_nnf_v9_51.sector_index_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: CHAR
  index, message_type = nse_nsefo_orderentry_nnf_v9_51.message_type.dissect(buffer, index, packet, parent)

  -- Industry Name: CHAR
  index, industry_name = nse_nsefo_orderentry_nnf_v9_51.industry_name.dissect(buffer, index, packet, parent)

  -- Number Of Industry Records: SHORT
  index, number_of_industry_records = nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.dissect(buffer, index, packet, parent)

  -- Array Of: Index Data
  for index_data_index = 1, 10 do
    index, index_data = nse_nsefo_orderentry_nnf_v9_51.index_data.dissect(buffer, index, packet, parent, index_data_index)
  end

  return index
end

-- Dissect: Sector Index Report Message
nse_nsefo_orderentry_nnf_v9_51.sector_index_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sector_index_report_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.sector_index_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.sector_index_report_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.sector_index_report_message.fields(buffer, offset, packet, parent)
  end
end

-- Industry Index
nse_nsefo_orderentry_nnf_v9_51.industry_index = {}

-- Size: Industry Index
nse_nsefo_orderentry_nnf_v9_51.industry_index.size =
  nse_nsefo_orderentry_nnf_v9_51.industry_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.opening.size + 
  nse_nsefo_orderentry_nnf_v9_51.high.size + 
  nse_nsefo_orderentry_nnf_v9_51.low.size + 
  nse_nsefo_orderentry_nnf_v9_51.closing.size + 
  nse_nsefo_orderentry_nnf_v9_51.start.size

-- Display: Industry Index
nse_nsefo_orderentry_nnf_v9_51.industry_index.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Industry Index
nse_nsefo_orderentry_nnf_v9_51.industry_index.fields = function(buffer, offset, packet, parent, industry_index_index)
  local index = offset

  -- Implicit Industry Index Index
  if industry_index_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.industry_index_index, industry_index_index)
    iteration:set_generated()
  end

  -- Industry Name: CHAR
  index, industry_name = nse_nsefo_orderentry_nnf_v9_51.industry_name.dissect(buffer, index, packet, parent)

  -- Opening: LONG
  index, opening = nse_nsefo_orderentry_nnf_v9_51.opening.dissect(buffer, index, packet, parent)

  -- High: LONG
  index, high = nse_nsefo_orderentry_nnf_v9_51.high.dissect(buffer, index, packet, parent)

  -- Low: LONG
  index, low = nse_nsefo_orderentry_nnf_v9_51.low.dissect(buffer, index, packet, parent)

  -- Closing: LONG
  index, closing = nse_nsefo_orderentry_nnf_v9_51.closing.dissect(buffer, index, packet, parent)

  -- Start: LONG
  index, start = nse_nsefo_orderentry_nnf_v9_51.start.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Industry Index
nse_nsefo_orderentry_nnf_v9_51.industry_index.dissect = function(buffer, offset, packet, parent, industry_index_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.industry_index, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.industry_index.fields(buffer, offset, packet, parent, industry_index_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.industry_index.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.industry_index.fields(buffer, offset, packet, parent, industry_index_index)
  end
end

-- Industry Index Report Message
nse_nsefo_orderentry_nnf_v9_51.industry_index_report_message = {}

-- Size: Industry Index Report Message
nse_nsefo_orderentry_nnf_v9_51.industry_index_report_message.size =
  nse_nsefo_orderentry_nnf_v9_51.message_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.size + 
  10 * nse_nsefo_orderentry_nnf_v9_51.industry_index.size

-- Display: Industry Index Report Message
nse_nsefo_orderentry_nnf_v9_51.industry_index_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Industry Index Report Message
nse_nsefo_orderentry_nnf_v9_51.industry_index_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: CHAR
  index, message_type = nse_nsefo_orderentry_nnf_v9_51.message_type.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Number Of Industry Records: SHORT
  index, number_of_industry_records = nse_nsefo_orderentry_nnf_v9_51.number_of_industry_records.dissect(buffer, index, packet, parent)

  -- Array Of: Industry Index
  for industry_index_index = 1, 10 do
    index, industry_index = nse_nsefo_orderentry_nnf_v9_51.industry_index.dissect(buffer, index, packet, parent, industry_index_index)
  end

  return index
end

-- Dissect: Industry Index Report Message
nse_nsefo_orderentry_nnf_v9_51.industry_index_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.industry_index_report_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.industry_index_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.industry_index_report_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.industry_index_report_message.fields(buffer, offset, packet, parent)
  end
end

-- Mkt Index
nse_nsefo_orderentry_nnf_v9_51.mkt_index = {}

-- Size: Mkt Index
nse_nsefo_orderentry_nnf_v9_51.mkt_index.size =
  nse_nsefo_orderentry_nnf_v9_51.market_opening_index.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_high_index.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_low_index.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_closing_index.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_start_index.size

-- Display: Mkt Index
nse_nsefo_orderentry_nnf_v9_51.mkt_index.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mkt Index
nse_nsefo_orderentry_nnf_v9_51.mkt_index.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Opening Index: SHORT
  index, market_opening_index = nse_nsefo_orderentry_nnf_v9_51.market_opening_index.dissect(buffer, index, packet, parent)

  -- Market High Index: SHORT
  index, market_high_index = nse_nsefo_orderentry_nnf_v9_51.market_high_index.dissect(buffer, index, packet, parent)

  -- Market Low Index: SHORT
  index, market_low_index = nse_nsefo_orderentry_nnf_v9_51.market_low_index.dissect(buffer, index, packet, parent)

  -- Market Closing Index: SHORT
  index, market_closing_index = nse_nsefo_orderentry_nnf_v9_51.market_closing_index.dissect(buffer, index, packet, parent)

  -- Market Start Index: SHORT
  index, market_start_index = nse_nsefo_orderentry_nnf_v9_51.market_start_index.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mkt Index
nse_nsefo_orderentry_nnf_v9_51.mkt_index.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.mkt_index, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.mkt_index.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.mkt_index.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.mkt_index.fields(buffer, offset, packet, parent)
  end
end

-- Market Index Report Message
nse_nsefo_orderentry_nnf_v9_51.market_index_report_message = {}

-- Size: Market Index Report Message
nse_nsefo_orderentry_nnf_v9_51.market_index_report_message.size =
  nse_nsefo_orderentry_nnf_v9_51.message_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.index_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.mkt_index.size

-- Display: Market Index Report Message
nse_nsefo_orderentry_nnf_v9_51.market_index_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Index Report Message
nse_nsefo_orderentry_nnf_v9_51.market_index_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: CHAR
  index, message_type = nse_nsefo_orderentry_nnf_v9_51.message_type.dissect(buffer, index, packet, parent)

  -- Index Name: CHAR
  index, index_name = nse_nsefo_orderentry_nnf_v9_51.index_name.dissect(buffer, index, packet, parent)

  -- Mkt Index: Struct of 5 fields
  index, mkt_index = nse_nsefo_orderentry_nnf_v9_51.mkt_index.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Index Report Message
nse_nsefo_orderentry_nnf_v9_51.market_index_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_index_report_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.market_index_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.market_index_report_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.market_index_report_message.fields(buffer, offset, packet, parent)
  end
end

-- Enhncd Mkt Stats Data
nse_nsefo_orderentry_nnf_v9_51.enhncd_mkt_stats_data = {}

-- Size: Enhncd Mkt Stats Data
nse_nsefo_orderentry_nnf_v9_51.enhncd_mkt_stats_data.size =
  nse_nsefo_orderentry_nnf_v9_51.contract_desc.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.open_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.high_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.low_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.closing_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_short.size + 
  nse_nsefo_orderentry_nnf_v9_51.total_value_traded.size + 
  nse_nsefo_orderentry_nnf_v9_51.previous_close_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.open_interest_long.size + 
  nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.size + 
  nse_nsefo_orderentry_nnf_v9_51.indicator.size

-- Display: Enhncd Mkt Stats Data
nse_nsefo_orderentry_nnf_v9_51.enhncd_mkt_stats_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhncd Mkt Stats Data
nse_nsefo_orderentry_nnf_v9_51.enhncd_mkt_stats_data.fields = function(buffer, offset, packet, parent, enhncd_mkt_stats_data_index)
  local index = offset

  -- Implicit Enhncd Mkt Stats Data Index
  if enhncd_mkt_stats_data_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.enhncd_mkt_stats_data_index, enhncd_mkt_stats_data_index)
    iteration:set_generated()
  end

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nse_nsefo_orderentry_nnf_v9_51.contract_desc.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nse_nsefo_orderentry_nnf_v9_51.market_type.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nse_nsefo_orderentry_nnf_v9_51.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nse_nsefo_orderentry_nnf_v9_51.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nse_nsefo_orderentry_nnf_v9_51.low_price.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nse_nsefo_orderentry_nnf_v9_51.closing_price.dissect(buffer, index, packet, parent)

  -- Total Quantity Traded Short: UNSIGNED LONG
  index, total_quantity_traded_short = nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_short.dissect(buffer, index, packet, parent)

  -- Total Value Traded: DOUBLE
  index, total_value_traded = nse_nsefo_orderentry_nnf_v9_51.total_value_traded.dissect(buffer, index, packet, parent)

  -- Previous Close Price: LONG
  index, previous_close_price = nse_nsefo_orderentry_nnf_v9_51.previous_close_price.dissect(buffer, index, packet, parent)

  -- Open Interest Long: LONG LONG
  index, open_interest_long = nse_nsefo_orderentry_nnf_v9_51.open_interest_long.dissect(buffer, index, packet, parent)

  -- Chg Open Interest: LONG LONG
  index, chg_open_interest = nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.dissect(buffer, index, packet, parent)

  -- Indicator: CHAR
  index, indicator = nse_nsefo_orderentry_nnf_v9_51.indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Enhncd Mkt Stats Data
nse_nsefo_orderentry_nnf_v9_51.enhncd_mkt_stats_data.dissect = function(buffer, offset, packet, parent, enhncd_mkt_stats_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.enhncd_mkt_stats_data, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.enhncd_mkt_stats_data.fields(buffer, offset, packet, parent, enhncd_mkt_stats_data_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.enhncd_mkt_stats_data.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.enhncd_mkt_stats_data.fields(buffer, offset, packet, parent, enhncd_mkt_stats_data_index)
  end
end

-- Enhanced Market Statistics Report Message
nse_nsefo_orderentry_nnf_v9_51.enhanced_market_statistics_report_message = {}

-- Size: Enhanced Market Statistics Report Message
nse_nsefo_orderentry_nnf_v9_51.enhanced_market_statistics_report_message.size =
  nse_nsefo_orderentry_nnf_v9_51.message_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.number_of_records.size + 
  4 * nse_nsefo_orderentry_nnf_v9_51.enhncd_mkt_stats_data.size

-- Display: Enhanced Market Statistics Report Message
nse_nsefo_orderentry_nnf_v9_51.enhanced_market_statistics_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Enhanced Market Statistics Report Message
nse_nsefo_orderentry_nnf_v9_51.enhanced_market_statistics_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: CHAR
  index, message_type = nse_nsefo_orderentry_nnf_v9_51.message_type.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Number Of Records: SHORT
  index, number_of_records = nse_nsefo_orderentry_nnf_v9_51.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Enhncd Mkt Stats Data
  for enhncd_mkt_stats_data_index = 1, 4 do
    index, enhncd_mkt_stats_data = nse_nsefo_orderentry_nnf_v9_51.enhncd_mkt_stats_data.dissect(buffer, index, packet, parent, enhncd_mkt_stats_data_index)
  end

  return index
end

-- Dissect: Enhanced Market Statistics Report Message
nse_nsefo_orderentry_nnf_v9_51.enhanced_market_statistics_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.enhanced_market_statistics_report_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.enhanced_market_statistics_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.enhanced_market_statistics_report_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.enhanced_market_statistics_report_message.fields(buffer, offset, packet, parent)
  end
end

-- Mkt Stats Data
nse_nsefo_orderentry_nnf_v9_51.mkt_stats_data = {}

-- Size: Mkt Stats Data
nse_nsefo_orderentry_nnf_v9_51.mkt_stats_data.size =
  nse_nsefo_orderentry_nnf_v9_51.contract_desc.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.open_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.high_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.low_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.closing_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_long.size + 
  nse_nsefo_orderentry_nnf_v9_51.total_value_traded.size + 
  nse_nsefo_orderentry_nnf_v9_51.previous_close_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.open_interest_long.size + 
  nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.size + 
  nse_nsefo_orderentry_nnf_v9_51.indicator.size

-- Display: Mkt Stats Data
nse_nsefo_orderentry_nnf_v9_51.mkt_stats_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mkt Stats Data
nse_nsefo_orderentry_nnf_v9_51.mkt_stats_data.fields = function(buffer, offset, packet, parent, mkt_stats_data_index)
  local index = offset

  -- Implicit Mkt Stats Data Index
  if mkt_stats_data_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.mkt_stats_data_index, mkt_stats_data_index)
    iteration:set_generated()
  end

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nse_nsefo_orderentry_nnf_v9_51.contract_desc.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nse_nsefo_orderentry_nnf_v9_51.market_type.dissect(buffer, index, packet, parent)

  -- Open Price: LONG
  index, open_price = nse_nsefo_orderentry_nnf_v9_51.open_price.dissect(buffer, index, packet, parent)

  -- High Price: LONG
  index, high_price = nse_nsefo_orderentry_nnf_v9_51.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: LONG
  index, low_price = nse_nsefo_orderentry_nnf_v9_51.low_price.dissect(buffer, index, packet, parent)

  -- Closing Price: LONG
  index, closing_price = nse_nsefo_orderentry_nnf_v9_51.closing_price.dissect(buffer, index, packet, parent)

  -- Total Quantity Traded Long: LONG LONG
  index, total_quantity_traded_long = nse_nsefo_orderentry_nnf_v9_51.total_quantity_traded_long.dissect(buffer, index, packet, parent)

  -- Total Value Traded: DOUBLE
  index, total_value_traded = nse_nsefo_orderentry_nnf_v9_51.total_value_traded.dissect(buffer, index, packet, parent)

  -- Previous Close Price: LONG
  index, previous_close_price = nse_nsefo_orderentry_nnf_v9_51.previous_close_price.dissect(buffer, index, packet, parent)

  -- Open Interest Long: LONG LONG
  index, open_interest_long = nse_nsefo_orderentry_nnf_v9_51.open_interest_long.dissect(buffer, index, packet, parent)

  -- Chg Open Interest: LONG LONG
  index, chg_open_interest = nse_nsefo_orderentry_nnf_v9_51.chg_open_interest.dissect(buffer, index, packet, parent)

  -- Indicator: CHAR
  index, indicator = nse_nsefo_orderentry_nnf_v9_51.indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mkt Stats Data
nse_nsefo_orderentry_nnf_v9_51.mkt_stats_data.dissect = function(buffer, offset, packet, parent, mkt_stats_data_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.mkt_stats_data, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.mkt_stats_data.fields(buffer, offset, packet, parent, mkt_stats_data_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.mkt_stats_data.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.mkt_stats_data.fields(buffer, offset, packet, parent, mkt_stats_data_index)
  end
end

-- Report Statistics Body
nse_nsefo_orderentry_nnf_v9_51.report_statistics_body = {}

-- Size: Report Statistics Body
nse_nsefo_orderentry_nnf_v9_51.report_statistics_body.size =
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.number_of_records.size + 
  4 * nse_nsefo_orderentry_nnf_v9_51.mkt_stats_data.size

-- Display: Report Statistics Body
nse_nsefo_orderentry_nnf_v9_51.report_statistics_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Report Statistics Body
nse_nsefo_orderentry_nnf_v9_51.report_statistics_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Number Of Records: SHORT
  index, number_of_records = nse_nsefo_orderentry_nnf_v9_51.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Mkt Stats Data
  for mkt_stats_data_index = 1, 4 do
    index, mkt_stats_data = nse_nsefo_orderentry_nnf_v9_51.mkt_stats_data.dissect(buffer, index, packet, parent, mkt_stats_data_index)
  end

  return index
end

-- Dissect: Report Statistics Body
nse_nsefo_orderentry_nnf_v9_51.report_statistics_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.report_statistics_body, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.report_statistics_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.report_statistics_body.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.report_statistics_body.fields(buffer, offset, packet, parent)
  end
end

-- Report Header Body
nse_nsefo_orderentry_nnf_v9_51.report_header_body = {}

-- Size: Report Header Body
nse_nsefo_orderentry_nnf_v9_51.report_header_body.size =
  nse_nsefo_orderentry_nnf_v9_51.org_scope.size + 
  nse_nsefo_orderentry_nnf_v9_51.report_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.firm_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_name.size

-- Display: Report Header Body
nse_nsefo_orderentry_nnf_v9_51.report_header_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Report Header Body
nse_nsefo_orderentry_nnf_v9_51.report_header_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Org Scope: CHAR
  index, org_scope = nse_nsefo_orderentry_nnf_v9_51.org_scope.dissect(buffer, index, packet, parent)

  -- Report Date: LONG
  index, report_date = nse_nsefo_orderentry_nnf_v9_51.report_date.dissect(buffer, index, packet, parent)

  -- User Type: SHORT
  index, user_type = nse_nsefo_orderentry_nnf_v9_51.user_type.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Firm Name: CHAR
  index, firm_name = nse_nsefo_orderentry_nnf_v9_51.firm_name.dissect(buffer, index, packet, parent)

  -- Trader Number: LONG
  index, trader_number = nse_nsefo_orderentry_nnf_v9_51.trader_number.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nse_nsefo_orderentry_nnf_v9_51.trader_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Report Header Body
nse_nsefo_orderentry_nnf_v9_51.report_header_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.report_header_body, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.report_header_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.report_header_body.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.report_header_body.fields(buffer, offset, packet, parent)
  end
end

-- Report Body
nse_nsefo_orderentry_nnf_v9_51.report_body = {}

-- Dispatch: Report Body
nse_nsefo_orderentry_nnf_v9_51.report_body.dispatch = {
  ["H"] = nse_nsefo_orderentry_nnf_v9_51.report_header_body.dissect,
  ["X"] = nse_nsefo_orderentry_nnf_v9_51.report_header_body.dissect,
  ["L"] = nse_nsefo_orderentry_nnf_v9_51.report_header_body.dissect,
  ["R"] = nse_nsefo_orderentry_nnf_v9_51.report_statistics_body.dissect,
  ["Y"] = nse_nsefo_orderentry_nnf_v9_51.report_statistics_body.dissect,
  ["M"] = nse_nsefo_orderentry_nnf_v9_51.report_statistics_body.dissect,
  ["T"] = nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.dissect,
  ["Z"] = nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.dissect,
  ["N"] = nse_nsefo_orderentry_nnf_v9_51.report_trailer_body.dissect,
}

-- Dissect: Report Body
nse_nsefo_orderentry_nnf_v9_51.report_body.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nse_nsefo_orderentry_nnf_v9_51.report_body.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- Market Statistics Report Message
nse_nsefo_orderentry_nnf_v9_51.market_statistics_report_message = {}

-- Calculate size of: Market Statistics Report Message
nse_nsefo_orderentry_nnf_v9_51.market_statistics_report_message.size = function(buffer, offset)
  local index = 0

  index = index + nse_nsefo_orderentry_nnf_v9_51.message_type.size

  -- Calculate runtime size of Report Body field
  local report_body_offset = offset + index
  local report_body_type = buffer(report_body_offset - 1, 1):string()
  index = index + nse_nsefo_orderentry_nnf_v9_51.report_body.size(buffer, report_body_offset, report_body_type)

  return index
end

-- Display: Market Statistics Report Message
nse_nsefo_orderentry_nnf_v9_51.market_statistics_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Statistics Report Message
nse_nsefo_orderentry_nnf_v9_51.market_statistics_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Type: CHAR
  index, message_type = nse_nsefo_orderentry_nnf_v9_51.message_type.dissect(buffer, index, packet, parent)

  -- Report Body: Runtime Type with 3 branches
  index = nse_nsefo_orderentry_nnf_v9_51.report_body.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Market Statistics Report Message
nse_nsefo_orderentry_nnf_v9_51.market_statistics_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_statistics_report_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.market_statistics_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.market_statistics_report_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.market_statistics_report_message.fields(buffer, offset, packet, parent)
  end
end

-- Control Message To Trader Message
nse_nsefo_orderentry_nnf_v9_51.control_message_to_trader_message = {}

-- Size: Control Message To Trader Message
nse_nsefo_orderentry_nnf_v9_51.control_message_to_trader_message.size =
  nse_nsefo_orderentry_nnf_v9_51.trader_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.action_code.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.size + 
  nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.size

-- Display: Control Message To Trader Message
nse_nsefo_orderentry_nnf_v9_51.control_message_to_trader_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message To Trader Message
nse_nsefo_orderentry_nnf_v9_51.control_message_to_trader_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trader Id: LONG
  index, trader_id = nse_nsefo_orderentry_nnf_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Action Code: CHAR
  index, action_code = nse_nsefo_orderentry_nnf_v9_51.action_code.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Broad Cast Message Length: SHORT
  index, broad_cast_message_length = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.dissect(buffer, index, packet, parent)

  -- Broad Cast Message: CHAR
  index, broad_cast_message = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Control Message To Trader Message
nse_nsefo_orderentry_nnf_v9_51.control_message_to_trader_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.control_message_to_trader_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.control_message_to_trader_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.control_message_to_trader_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.control_message_to_trader_message.fields(buffer, offset, packet, parent)
  end
end

-- Spread Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_limit_update_message = {}

-- Size: Spread Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_limit_update_message.size =
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.spd_ord_qty_buff.size + 
  nse_nsefo_orderentry_nnf_v9_51.spd_ord_val_buff.size

-- Display: Spread Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_limit_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_limit_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Spd Ord Qty Buff: DOUBLE
  index, spd_ord_qty_buff = nse_nsefo_orderentry_nnf_v9_51.spd_ord_qty_buff.dissect(buffer, index, packet, parent)

  -- Spd Ord Val Buff: DOUBLE
  index, spd_ord_val_buff = nse_nsefo_orderentry_nnf_v9_51.spd_ord_val_buff.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_limit_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_order_limit_update_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.spread_order_limit_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.spread_order_limit_update_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.spread_order_limit_update_message.fields(buffer, offset, packet, parent)
  end
end

-- Dealer Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.dealer_limit_update_message = {}

-- Size: Dealer Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.dealer_limit_update_message.size =
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.ord_qty_buff.size + 
  nse_nsefo_orderentry_nnf_v9_51.ord_val_buff.size

-- Display: Dealer Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.dealer_limit_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Dealer Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.dealer_limit_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Ord Qty Buff: DOUBLE
  index, ord_qty_buff = nse_nsefo_orderentry_nnf_v9_51.ord_qty_buff.dissect(buffer, index, packet, parent)

  -- Ord Val Buff: DOUBLE
  index, ord_val_buff = nse_nsefo_orderentry_nnf_v9_51.ord_val_buff.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Dealer Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.dealer_limit_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.dealer_limit_update_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.dealer_limit_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.dealer_limit_update_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.dealer_limit_update_message.fields(buffer, offset, packet, parent)
  end
end

-- Instrument User
nse_nsefo_orderentry_nnf_v9_51.instrument_user = {}

-- Size: Instrument User
nse_nsefo_orderentry_nnf_v9_51.instrument_user.size =
  nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_used_buy_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_used_sell_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_order_used_buy_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_order_used_sell_value_limit.size

-- Display: Instrument User
nse_nsefo_orderentry_nnf_v9_51.instrument_user.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument User
nse_nsefo_orderentry_nnf_v9_51.instrument_user.fields = function(buffer, offset, packet, parent, instrument_user_index)
  local index = offset

  -- Implicit Instrument User Index
  if instrument_user_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_user_index, instrument_user_index)
    iteration:set_generated()
  end

  -- Branch Buy Value Limit: DOUBLE
  index, branch_buy_value_limit = nse_nsefo_orderentry_nnf_v9_51.branch_buy_value_limit.dissect(buffer, index, packet, parent)

  -- Branch Sell Value Limit: DOUBLE
  index, branch_sell_value_limit = nse_nsefo_orderentry_nnf_v9_51.branch_sell_value_limit.dissect(buffer, index, packet, parent)

  -- Branch Used Buy Value Limit: DOUBLE
  index, branch_used_buy_value_limit = nse_nsefo_orderentry_nnf_v9_51.branch_used_buy_value_limit.dissect(buffer, index, packet, parent)

  -- Branch Used Sell Value Limit: DOUBLE
  index, branch_used_sell_value_limit = nse_nsefo_orderentry_nnf_v9_51.branch_used_sell_value_limit.dissect(buffer, index, packet, parent)

  -- User Order Buy Value Limit: DOUBLE
  index, user_order_buy_value_limit = nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.dissect(buffer, index, packet, parent)

  -- User Order Sell Value Limit: DOUBLE
  index, user_order_sell_value_limit = nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.dissect(buffer, index, packet, parent)

  -- User Order Used Buy Value Limit: DOUBLE
  index, user_order_used_buy_value_limit = nse_nsefo_orderentry_nnf_v9_51.user_order_used_buy_value_limit.dissect(buffer, index, packet, parent)

  -- User Order Used Sell Value Limit: DOUBLE
  index, user_order_used_sell_value_limit = nse_nsefo_orderentry_nnf_v9_51.user_order_used_sell_value_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument User
nse_nsefo_orderentry_nnf_v9_51.instrument_user.dissect = function(buffer, offset, packet, parent, instrument_user_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_user, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.instrument_user.fields(buffer, offset, packet, parent, instrument_user_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.instrument_user.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.instrument_user.fields(buffer, offset, packet, parent, instrument_user_index)
  end
end

-- User Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.user_order_limit_update_message = {}

-- Size: User Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.user_order_limit_update_message.size =
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_type.size + 
  2 * nse_nsefo_orderentry_nnf_v9_51.instrument_user.size

-- Display: User Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.user_order_limit_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.user_order_limit_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nse_nsefo_orderentry_nnf_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- User Name: CHAR
  index, user_name = nse_nsefo_orderentry_nnf_v9_51.user_name.dissect(buffer, index, packet, parent)

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- User Type: SHORT
  index, user_type = nse_nsefo_orderentry_nnf_v9_51.user_type.dissect(buffer, index, packet, parent)

  -- Array Of: Instrument User
  for instrument_user_index = 1, 2 do
    index, instrument_user = nse_nsefo_orderentry_nnf_v9_51.instrument_user.dissect(buffer, index, packet, parent, instrument_user_index)
  end

  return index
end

-- Dissect: User Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.user_order_limit_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_limit_update_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.user_order_limit_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.user_order_limit_update_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.user_order_limit_update_message.fields(buffer, offset, packet, parent)
  end
end

-- Trade Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message = {}

-- Size: Trade Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.size =
  nse_nsefo_orderentry_nnf_v9_51.response_order_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.account_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.size + 
  nse_nsefo_orderentry_nnf_v9_51.original_volume.size + 
  nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.size + 
  nse_nsefo_orderentry_nnf_v9_51.remaining_volume.size + 
  nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.size + 
  nse_nsefo_orderentry_nnf_v9_51.price.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_order_flags.size + 
  nse_nsefo_orderentry_nnf_v9_51.good_till_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.fill_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.fill_quantity.size + 
  nse_nsefo_orderentry_nnf_v9_51.fill_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.size + 
  nse_nsefo_orderentry_nnf_v9_51.activity_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.activity_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.counter_trader_order_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.counter_broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.token.size + 
  nse_nsefo_orderentry_nnf_v9_51.contract_desc.size + 
  nse_nsefo_orderentry_nnf_v9_51.open_close.size + 
  nse_nsefo_orderentry_nnf_v9_51.old_open_close.size + 
  nse_nsefo_orderentry_nnf_v9_51.trade_book_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_4.size + 
  nse_nsefo_orderentry_nnf_v9_51.old_account_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.participant.size + 
  nse_nsefo_orderentry_nnf_v9_51.old_participant.size + 
  nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.size + 
  nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.pan.size + 
  nse_nsefo_orderentry_nnf_v9_51.old_pan.size + 
  nse_nsefo_orderentry_nnf_v9_51.algo_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_52.size

-- Display: Trade Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Response Order Number: DOUBLE
  index, response_order_number = nse_nsefo_orderentry_nnf_v9_51.response_order_number.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Trader Number: LONG
  index, trader_number = nse_nsefo_orderentry_nnf_v9_51.trader_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nse_nsefo_orderentry_nnf_v9_51.account_number.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: SHORT
  index, buy_sell_indicator = nse_nsefo_orderentry_nnf_v9_51.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Original Volume: LONG
  index, original_volume = nse_nsefo_orderentry_nnf_v9_51.original_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume: LONG
  index, disclosed_volume = nse_nsefo_orderentry_nnf_v9_51.disclosed_volume.dissect(buffer, index, packet, parent)

  -- Remaining Volume: LONG
  index, remaining_volume = nse_nsefo_orderentry_nnf_v9_51.remaining_volume.dissect(buffer, index, packet, parent)

  -- Disclosed Volume Remaining: LONG
  index, disclosed_volume_remaining = nse_nsefo_orderentry_nnf_v9_51.disclosed_volume_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nsefo_orderentry_nnf_v9_51.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 15 fields
  index, st_order_flags = nse_nsefo_orderentry_nnf_v9_51.st_order_flags.dissect(buffer, index, packet, parent)

  -- Good Till Date: LONG
  index, good_till_date = nse_nsefo_orderentry_nnf_v9_51.good_till_date.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nse_nsefo_orderentry_nnf_v9_51.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Quantity: LONG
  index, fill_quantity = nse_nsefo_orderentry_nnf_v9_51.fill_quantity.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nse_nsefo_orderentry_nnf_v9_51.fill_price.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nse_nsefo_orderentry_nnf_v9_51.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nse_nsefo_orderentry_nnf_v9_51.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nse_nsefo_orderentry_nnf_v9_51.activity_time.dissect(buffer, index, packet, parent)

  -- Counter Trader Order Number: DOUBLE
  index, counter_trader_order_number = nse_nsefo_orderentry_nnf_v9_51.counter_trader_order_number.dissect(buffer, index, packet, parent)

  -- Counter Broker Id: CHAR
  index, counter_broker_id = nse_nsefo_orderentry_nnf_v9_51.counter_broker_id.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.size
  end

  -- Token: LONG
  index, token = nse_nsefo_orderentry_nnf_v9_51.token.dissect(buffer, index, packet, parent)

  -- Contract Desc: Struct of 6 fields
  index, contract_desc = nse_nsefo_orderentry_nnf_v9_51.contract_desc.dissect(buffer, index, packet, parent)

  -- Open Close: CHAR
  index, open_close = nse_nsefo_orderentry_nnf_v9_51.open_close.dissect(buffer, index, packet, parent)

  -- Old Open Close: CHAR
  index, old_open_close = nse_nsefo_orderentry_nnf_v9_51.old_open_close.dissect(buffer, index, packet, parent)

  -- Trade Book Type: CHAR
  index, trade_book_type = nse_nsefo_orderentry_nnf_v9_51.trade_book_type.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: CHAR
  if show.padding then
    index, third_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.size
  end

  -- Reserved 4: LONG
  if show.padding then
    index, reserved_4 = nse_nsefo_orderentry_nnf_v9_51.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_4.size
  end

  -- Old Account Number: CHAR
  index, old_account_number = nse_nsefo_orderentry_nnf_v9_51.old_account_number.dissect(buffer, index, packet, parent)

  -- Participant: CHAR
  index, participant = nse_nsefo_orderentry_nnf_v9_51.participant.dissect(buffer, index, packet, parent)

  -- Old Participant: CHAR
  index, old_participant = nse_nsefo_orderentry_nnf_v9_51.old_participant.dissect(buffer, index, packet, parent)

  -- Additional Order Flags: Struct of 5 fields
  index, additional_order_flags = nse_nsefo_orderentry_nnf_v9_51.additional_order_flags.dissect(buffer, index, packet, parent)

  -- Fourth Reserved 1: CHAR
  if show.padding then
    index, fourth_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.fourth_reserved_1.size
  end

  -- Fifth Reserved 1: CHAR
  if show.padding then
    index, fifth_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.fifth_reserved_1.size
  end

  -- Sixth Reserved 1: CHAR
  if show.padding then
    index, sixth_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.sixth_reserved_1.size
  end

  -- Pan: CHAR
  index, pan = nse_nsefo_orderentry_nnf_v9_51.pan.dissect(buffer, index, packet, parent)

  -- Old Pan: CHAR
  index, old_pan = nse_nsefo_orderentry_nnf_v9_51.old_pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nse_nsefo_orderentry_nnf_v9_51.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnf_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nse_nsefo_orderentry_nnf_v9_51.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_52.size
  end

  return index
end

-- Dissect: Trade Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trade_confirmation_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.fields(buffer, offset, packet, parent)
  end
end

-- Spread Order Response Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message = {}

-- Size: Spread Order Response Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.size =
  nse_nsefo_orderentry_nnf_v9_51.spread_order_body.size

-- Display: Spread Order Response Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Order Response Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Spread Order Body: Struct of 54 fields
  index, spread_order_body = nse_nsefo_orderentry_nnf_v9_51.spread_order_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Order Response Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_order_response_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.fields(buffer, offset, packet, parent)
  end
end

-- Order Response Message
nse_nsefo_orderentry_nnf_v9_51.order_response_message = {}

-- Size: Order Response Message
nse_nsefo_orderentry_nnf_v9_51.order_response_message.size =
  nse_nsefo_orderentry_nnf_v9_51.order_entry_body.size

-- Display: Order Response Message
nse_nsefo_orderentry_nnf_v9_51.order_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Response Message
nse_nsefo_orderentry_nnf_v9_51.order_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Entry Body: Struct of 52 fields
  index, order_entry_body = nse_nsefo_orderentry_nnf_v9_51.order_entry_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Response Message
nse_nsefo_orderentry_nnf_v9_51.order_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_response_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.order_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.order_response_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.order_response_message.fields(buffer, offset, packet, parent)
  end
end

-- Order Modification Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_modification_confirmation_message = {}

-- Size: Order Modification Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_modification_confirmation_message.size =
  nse_nsefo_orderentry_nnf_v9_51.order_entry_body.size

-- Display: Order Modification Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_modification_confirmation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modification Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_modification_confirmation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Entry Body: Struct of 52 fields
  index, order_entry_body = nse_nsefo_orderentry_nnf_v9_51.order_entry_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modification Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_modification_confirmation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_modification_confirmation_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.order_modification_confirmation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.order_modification_confirmation_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.order_modification_confirmation_message.fields(buffer, offset, packet, parent)
  end
end

-- Order Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_confirmation_message = {}

-- Size: Order Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_confirmation_message.size =
  nse_nsefo_orderentry_nnf_v9_51.order_entry_body.size

-- Display: Order Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_confirmation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_confirmation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Entry Body: Struct of 52 fields
  index, order_entry_body = nse_nsefo_orderentry_nnf_v9_51.order_entry_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Confirmation Message
nse_nsefo_orderentry_nnf_v9_51.order_confirmation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_confirmation_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.order_confirmation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.order_confirmation_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.order_confirmation_message.fields(buffer, offset, packet, parent)
  end
end

-- Trailer Record Message
nse_nsefo_orderentry_nnf_v9_51.trailer_record_message = {}

-- Display: Trailer Record Message
nse_nsefo_orderentry_nnf_v9_51.trailer_record_message.display = function(packet, parent, length)
  return "Trailer Record Message"
end


-- Dissect: Trailer Record Message
nse_nsefo_orderentry_nnf_v9_51.trailer_record_message.dissect = function(buffer, offset, packet, parent)
  local display = nse_nsefo_orderentry_nnf_v9_51.trailer_record_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- Download Record Bytes
nse_nsefo_orderentry_nnf_v9_51.download_record_bytes = {}

-- Size: Download Record Bytes
nse_nsefo_orderentry_nnf_v9_51.download_record_bytes.size = function(buffer, offset)
  return buffer:len() - offset
end

-- Display: Download Record Bytes
nse_nsefo_orderentry_nnf_v9_51.download_record_bytes.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Download Record Bytes
nse_nsefo_orderentry_nnf_v9_51.download_record_bytes.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency for Download Payload
  local end_of_payload = buffer:len()

  -- Download Payload: 0 Byte
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, download_payload = nse_nsefo_orderentry_nnf_v9_51.download_payload.dissect(buffer, index, packet, parent, end_of_payload - index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Download Record Bytes
nse_nsefo_orderentry_nnf_v9_51.download_record_bytes.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_record_bytes, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.download_record_bytes.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.download_record_bytes.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.download_record_bytes.fields(buffer, offset, packet, parent)
  end
end

-- Download Logon Record
nse_nsefo_orderentry_nnf_v9_51.download_logon_record = {}

-- Size: Download Logon Record
nse_nsefo_orderentry_nnf_v9_51.download_logon_record.size = function(buffer, offset)
  local index = 0

  return buffer:len() - (offset + index)
end

-- Display: Download Logon Record
nse_nsefo_orderentry_nnf_v9_51.download_logon_record.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Download Logon Record
nse_nsefo_orderentry_nnf_v9_51.download_logon_record.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Download User Id: LONG
  index, download_user_id = nse_nsefo_orderentry_nnf_v9_51.download_user_id.dissect(buffer, index, packet, parent)

  -- Dependency for Download Logon Payload
  local end_of_payload = buffer:len()

  -- Download Logon Payload: 0 Byte
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, download_logon_payload = nse_nsefo_orderentry_nnf_v9_51.download_logon_payload.dissect(buffer, index, packet, parent, end_of_payload - index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Download Logon Record
nse_nsefo_orderentry_nnf_v9_51.download_logon_record.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_logon_record, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.download_logon_record.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.download_logon_record.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.download_logon_record.fields(buffer, offset, packet, parent)
  end
end

-- Reference Price Contract
nse_nsefo_orderentry_nnf_v9_51.reference_price_contract = {}

-- Size: Reference Price Contract
nse_nsefo_orderentry_nnf_v9_51.reference_price_contract.size =
  nse_nsefo_orderentry_nnf_v9_51.reference_price_instrument_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.reference_price_symbol.size + 
  nse_nsefo_orderentry_nnf_v9_51.reference_price_series.size + 
  nse_nsefo_orderentry_nnf_v9_51.reference_price_expiry_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.reference_price_option_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.reference_price_ca_level.size

-- Display: Reference Price Contract
nse_nsefo_orderentry_nnf_v9_51.reference_price_contract.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reference Price Contract
nse_nsefo_orderentry_nnf_v9_51.reference_price_contract.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reference Price Instrument Name: CHAR
  index, reference_price_instrument_name = nse_nsefo_orderentry_nnf_v9_51.reference_price_instrument_name.dissect(buffer, index, packet, parent)

  -- Reference Price Symbol: CHAR
  index, reference_price_symbol = nse_nsefo_orderentry_nnf_v9_51.reference_price_symbol.dissect(buffer, index, packet, parent)

  -- Reference Price Series: CHAR
  index, reference_price_series = nse_nsefo_orderentry_nnf_v9_51.reference_price_series.dissect(buffer, index, packet, parent)

  -- Reference Price Expiry Date: LONG
  index, reference_price_expiry_date = nse_nsefo_orderentry_nnf_v9_51.reference_price_expiry_date.dissect(buffer, index, packet, parent)

  -- Reference Price Strike Price: LONG
  index, reference_price_strike_price = nse_nsefo_orderentry_nnf_v9_51.reference_price_strike_price.dissect(buffer, index, packet, parent)

  -- Reference Price Option Type: CHAR
  index, reference_price_option_type = nse_nsefo_orderentry_nnf_v9_51.reference_price_option_type.dissect(buffer, index, packet, parent)

  -- Reference Price Ca Level: SHORT
  index, reference_price_ca_level = nse_nsefo_orderentry_nnf_v9_51.reference_price_ca_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reference Price Contract
nse_nsefo_orderentry_nnf_v9_51.reference_price_contract.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_contract, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.reference_price_contract.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_contract.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.reference_price_contract.fields(buffer, offset, packet, parent)
  end
end

-- Reference Price Record
nse_nsefo_orderentry_nnf_v9_51.reference_price_record = {}

-- Size: Reference Price Record
nse_nsefo_orderentry_nnf_v9_51.reference_price_record.size =
  nse_nsefo_orderentry_nnf_v9_51.reference_price_contract.size + 
  nse_nsefo_orderentry_nnf_v9_51.reference_price_token.size + 
  nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.size

-- Display: Reference Price Record
nse_nsefo_orderentry_nnf_v9_51.reference_price_record.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reference Price Record
nse_nsefo_orderentry_nnf_v9_51.reference_price_record.fields = function(buffer, offset, packet, parent, reference_price_record_index)
  local index = offset

  -- Implicit Reference Price Record Index
  if reference_price_record_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_record_index, reference_price_record_index)
    iteration:set_generated()
  end

  -- Reference Price Contract: Struct of 7 fields
  index, reference_price_contract = nse_nsefo_orderentry_nnf_v9_51.reference_price_contract.dissect(buffer, index, packet, parent)

  -- Reference Price Token: LONG
  index, reference_price_token = nse_nsefo_orderentry_nnf_v9_51.reference_price_token.dissect(buffer, index, packet, parent)

  -- Reference Price Amount: LONG
  index, reference_price_amount = nse_nsefo_orderentry_nnf_v9_51.reference_price_amount.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reference Price Record
nse_nsefo_orderentry_nnf_v9_51.reference_price_record.dissect = function(buffer, offset, packet, parent, reference_price_record_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reference_price_record, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.reference_price_record.fields(buffer, offset, packet, parent, reference_price_record_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.reference_price_record.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.reference_price_record.fields(buffer, offset, packet, parent, reference_price_record_index)
  end
end

-- Download Reference Price
nse_nsefo_orderentry_nnf_v9_51.download_reference_price = {}

-- Calculate size of: Download Reference Price
nse_nsefo_orderentry_nnf_v9_51.download_reference_price.size = function(buffer, offset)
  local index = 0

  index = index + nse_nsefo_orderentry_nnf_v9_51.reference_price_records.size

  -- Calculate field size from count
  local reference_price_record_count = buffer(offset + index - 2, 2):le_int()
  index = index + reference_price_record_count * 38

  return index
end

-- Display: Download Reference Price
nse_nsefo_orderentry_nnf_v9_51.download_reference_price.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Download Reference Price
nse_nsefo_orderentry_nnf_v9_51.download_reference_price.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reference Price Records: SHORT
  index, reference_price_records = nse_nsefo_orderentry_nnf_v9_51.reference_price_records.dissect(buffer, index, packet, parent)

  -- Repeating: Reference Price Record
  for reference_price_record_index = 1, reference_price_records do
    index, reference_price_record = nse_nsefo_orderentry_nnf_v9_51.reference_price_record.dissect(buffer, index, packet, parent, reference_price_record_index)
  end

  return index
end

-- Dissect: Download Reference Price
nse_nsefo_orderentry_nnf_v9_51.download_reference_price.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_reference_price, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.download_reference_price.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.download_reference_price.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.download_reference_price.fields(buffer, offset, packet, parent)
  end
end

-- St Bcast Destination
nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination = {}

-- Size: St Bcast Destination
nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.size = 2

-- Parse: St Bcast Destination
nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.parse = TvbRange.uint

-- Display: St Bcast Destination
nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.display = function(range, value, packet, parent)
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
nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.bits = function(range, value, packet, parent)

  -- Reserved 112: 12 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_112, range, value)

  -- Journalling Required: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.journalling_required, range, value)

  -- Tandem: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.tandem, range, value)

  -- Control Work Station: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.control_work_station, range, value)

  -- Trader Work Station: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.trader_work_station, range, value)
end

-- Dissect: St Bcast Destination
nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.dissect = function(buffer, offset, packet, parent)
  local size = nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.size
  local range = buffer(offset, size)
  local value = nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.display(range, value, packet, parent)
  local element = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_bcast_destination, range, display)

  if show.structs then
    nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- Sec Info
nse_nsefo_orderentry_nnf_v9_51.sec_info = {}

-- Size: Sec Info
nse_nsefo_orderentry_nnf_v9_51.sec_info.size =
  nse_nsefo_orderentry_nnf_v9_51.instrument_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.symbol.size + 
  nse_nsefo_orderentry_nnf_v9_51.series.size + 
  nse_nsefo_orderentry_nnf_v9_51.expiry_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.strike_price.size + 
  nse_nsefo_orderentry_nnf_v9_51.option_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.ca_level.size

-- Display: Sec Info
nse_nsefo_orderentry_nnf_v9_51.sec_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sec Info
nse_nsefo_orderentry_nnf_v9_51.sec_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Name: CHAR
  index, instrument_name = nse_nsefo_orderentry_nnf_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Symbol: CHAR
  index, symbol = nse_nsefo_orderentry_nnf_v9_51.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nse_nsefo_orderentry_nnf_v9_51.series.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nse_nsefo_orderentry_nnf_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- Strike Price: LONG
  index, strike_price = nse_nsefo_orderentry_nnf_v9_51.strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: CHAR
  index, option_type = nse_nsefo_orderentry_nnf_v9_51.option_type.dissect(buffer, index, packet, parent)

  -- Ca Level: SHORT
  index, ca_level = nse_nsefo_orderentry_nnf_v9_51.ca_level.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sec Info
nse_nsefo_orderentry_nnf_v9_51.sec_info.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sec_info, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.sec_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.sec_info.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.sec_info.fields(buffer, offset, packet, parent)
  end
end

-- Market Status Body
nse_nsefo_orderentry_nnf_v9_51.market_status_body = {}

-- Size: Market Status Body
nse_nsefo_orderentry_nnf_v9_51.market_status_body.size =
  nse_nsefo_orderentry_nnf_v9_51.token.size + 
  nse_nsefo_orderentry_nnf_v9_51.sec_info.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.size + 
  nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.size + 
  nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.size

-- Display: Market Status Body
nse_nsefo_orderentry_nnf_v9_51.market_status_body.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Market Status Body
nse_nsefo_orderentry_nnf_v9_51.market_status_body.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nse_nsefo_orderentry_nnf_v9_51.token.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 7 fields
  index, sec_info = nse_nsefo_orderentry_nnf_v9_51.sec_info.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nse_nsefo_orderentry_nnf_v9_51.market_type.dissect(buffer, index, packet, parent)

  -- St Bcast Destination: Struct of 5 fields
  index, st_bcast_destination = nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.dissect(buffer, index, packet, parent)

  -- Broad Cast Message Length: SHORT
  index, broad_cast_message_length = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.dissect(buffer, index, packet, parent)

  -- Broad Cast Message: CHAR
  index, broad_cast_message = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Market Status Body
nse_nsefo_orderentry_nnf_v9_51.market_status_body.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.market_status_body, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.market_status_body.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.market_status_body.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.market_status_body.fields(buffer, offset, packet, parent)
  end
end

-- Broadcast Journal Vct Message
nse_nsefo_orderentry_nnf_v9_51.broadcast_journal_vct_message = {}

-- Size: Broadcast Journal Vct Message
nse_nsefo_orderentry_nnf_v9_51.broadcast_journal_vct_message.size =
  nse_nsefo_orderentry_nnf_v9_51.branch_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.action_code.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_26.size + 
  nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.size + 
  nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.size

-- Display: Broadcast Journal Vct Message
nse_nsefo_orderentry_nnf_v9_51.broadcast_journal_vct_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broadcast Journal Vct Message
nse_nsefo_orderentry_nnf_v9_51.broadcast_journal_vct_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Branch Number: SHORT
  index, branch_number = nse_nsefo_orderentry_nnf_v9_51.branch_number.dissect(buffer, index, packet, parent)

  -- Broker Number: CHAR
  index, broker_number = nse_nsefo_orderentry_nnf_v9_51.broker_number.dissect(buffer, index, packet, parent)

  -- Action Code: CHAR
  index, action_code = nse_nsefo_orderentry_nnf_v9_51.action_code.dissect(buffer, index, packet, parent)

  -- St Bcast Destination: Struct of 5 fields
  index, st_bcast_destination = nse_nsefo_orderentry_nnf_v9_51.st_bcast_destination.dissect(buffer, index, packet, parent)

  -- Reserved 26: CHAR
  if show.padding then
    index, reserved_26 = nse_nsefo_orderentry_nnf_v9_51.reserved_26.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_26.size
  end

  -- Broad Cast Message Length: SHORT
  index, broad_cast_message_length = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message_length.dissect(buffer, index, packet, parent)

  -- Broad Cast Message: CHAR
  index, broad_cast_message = nse_nsefo_orderentry_nnf_v9_51.broad_cast_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broadcast Journal Vct Message
nse_nsefo_orderentry_nnf_v9_51.broadcast_journal_vct_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.broadcast_journal_vct_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.broadcast_journal_vct_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.broadcast_journal_vct_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.broadcast_journal_vct_message.fields(buffer, offset, packet, parent)
  end
end

-- Download Record
nse_nsefo_orderentry_nnf_v9_51.download_record = {}

-- Dispatch: Download Record
nse_nsefo_orderentry_nnf_v9_51.download_record.dispatch = {
  [6501] = nse_nsefo_orderentry_nnf_v9_51.broadcast_journal_vct_message.dissect,
  [6511] = nse_nsefo_orderentry_nnf_v9_51.market_status_body.dissect,
  [6521] = nse_nsefo_orderentry_nnf_v9_51.market_status_body.dissect,
  [6531] = nse_nsefo_orderentry_nnf_v9_51.market_status_body.dissect,
  [6571] = nse_nsefo_orderentry_nnf_v9_51.market_status_body.dissect,
  [7338] = nse_nsefo_orderentry_nnf_v9_51.download_reference_price.dissect,
  [2301] = nse_nsefo_orderentry_nnf_v9_51.download_logon_record.dissect,
  [2321] = nse_nsefo_orderentry_nnf_v9_51.download_logon_record.dissect,
}

-- Dissect: Download Record
nse_nsefo_orderentry_nnf_v9_51.download_record.dissect = function(buffer, offset, packet, parent, inner_transaction_code)
  local dissect = nse_nsefo_orderentry_nnf_v9_51.download_record.dispatch[inner_transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Download Record Bytes
  return nse_nsefo_orderentry_nnf_v9_51.download_record_bytes.dissect(buffer, offset, packet, parent)
end

-- Message Download Data
nse_nsefo_orderentry_nnf_v9_51.message_download_data = {}

-- Display: Message Download Data
nse_nsefo_orderentry_nnf_v9_51.message_download_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Download Data
nse_nsefo_orderentry_nnf_v9_51.message_download_data.fields = function(buffer, offset, packet, parent, size_of_message_download_data)
  local index = offset

  -- Dependency element: Inner Transaction Code
  local inner_transaction_code = buffer(offset - 40, 2):int()

  -- Download Record: Runtime Type with 5 branches
  index = nse_nsefo_orderentry_nnf_v9_51.download_record.dissect(buffer, index, packet, parent, inner_transaction_code)

  -- Dependency for Download Filler
  local end_of_payload = offset + size_of_message_download_data

  -- Download Filler: 0 Byte
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, download_filler = nse_nsefo_orderentry_nnf_v9_51.download_filler.dissect(buffer, index, packet, parent, end_of_payload - index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Message Download Data
nse_nsefo_orderentry_nnf_v9_51.message_download_data.dissect = function(buffer, offset, packet, parent, size_of_message_download_data)
  local index = offset + size_of_message_download_data

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.message_download_data, buffer(offset, 0))
    local decoded, failure = pcall(nse_nsefo_orderentry_nnf_v9_51.message_download_data.fields, bounded, offset, packet, parent, size_of_message_download_data)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded, "Message Download Data does not decode within its "..size_of_message_download_data.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message Download Data reads "..(failure - offset).." of its "..size_of_message_download_data.." bytes")
    end
    parent:set_len(size_of_message_download_data)
    local display = nse_nsefo_orderentry_nnf_v9_51.message_download_data.display(buffer, packet, parent)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nse_nsefo_orderentry_nnf_v9_51.message_download_data.fields, bounded, offset, packet, parent, size_of_message_download_data)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded, "Message Download Data does not decode within its "..size_of_message_download_data.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message Download Data reads "..(failure - offset).." of its "..size_of_message_download_data.." bytes")
    end

    return index
  end
end

-- Download Header
nse_nsefo_orderentry_nnf_v9_51.download_header = {}

-- Size: Download Header
nse_nsefo_orderentry_nnf_v9_51.download_header.size =
  nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_log_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_alpha_char.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_error_code.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_message_length.size

-- Display: Download Header
nse_nsefo_orderentry_nnf_v9_51.download_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Download Header
nse_nsefo_orderentry_nnf_v9_51.download_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inner Transaction Code: SHORT
  index, inner_transaction_code = nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.dissect(buffer, index, packet, parent)

  -- Inner Log Time: LONG
  index, inner_log_time = nse_nsefo_orderentry_nnf_v9_51.inner_log_time.dissect(buffer, index, packet, parent)

  -- Inner Alpha Char: CHAR
  index, inner_alpha_char = nse_nsefo_orderentry_nnf_v9_51.inner_alpha_char.dissect(buffer, index, packet, parent)

  -- Inner Trader Id: LONG
  index, inner_trader_id = nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.dissect(buffer, index, packet, parent)

  -- Inner Error Code: SHORT
  index, inner_error_code = nse_nsefo_orderentry_nnf_v9_51.inner_error_code.dissect(buffer, index, packet, parent)

  -- Inner Timestamp: LONG LONG
  index, inner_timestamp = nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.dissect(buffer, index, packet, parent)

  -- Inner Time Stamp 1: CHAR
  index, inner_time_stamp_1 = nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_1.dissect(buffer, index, packet, parent)

  -- Inner Time Stamp 2: CHAR
  index, inner_time_stamp_2 = nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.dissect(buffer, index, packet, parent)

  -- Inner Message Length: SHORT
  index, inner_message_length = nse_nsefo_orderentry_nnf_v9_51.inner_message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Download Header
nse_nsefo_orderentry_nnf_v9_51.download_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_header, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.download_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.download_header.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.download_header.fields(buffer, offset, packet, parent)
  end
end

-- Message Record Message
nse_nsefo_orderentry_nnf_v9_51.message_record_message = {}

-- Calculate size of: Message Record Message
nse_nsefo_orderentry_nnf_v9_51.message_record_message.size = function(buffer, offset)
  local index = 0

  index = index + nse_nsefo_orderentry_nnf_v9_51.download_header.size

  -- Parse runtime size of: Message Download Data
  local message_length = buffer(offset + index - 42, 2):int()
  index = index + message_length - 80

  return index
end

-- Display: Message Record Message
nse_nsefo_orderentry_nnf_v9_51.message_record_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Record Message
nse_nsefo_orderentry_nnf_v9_51.message_record_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Download Header: Struct of 9 fields
  index, download_header = nse_nsefo_orderentry_nnf_v9_51.download_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):int()

  -- Runtime Size Of: Message Download Data
  local size_of_message_download_data = message_length - 80

  -- Message Download Data: Struct of 2 fields
  index, message_download_data = nse_nsefo_orderentry_nnf_v9_51.message_download_data.dissect(buffer, index, packet, parent, size_of_message_download_data)

  return index
end

-- Dissect: Message Record Message
nse_nsefo_orderentry_nnf_v9_51.message_record_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.message_record_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.message_record_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.message_record_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.message_record_message.fields(buffer, offset, packet, parent)
  end
end

-- Header Record Message
nse_nsefo_orderentry_nnf_v9_51.header_record_message = {}

-- Display: Header Record Message
nse_nsefo_orderentry_nnf_v9_51.header_record_message.display = function(packet, parent, length)
  return "Header Record Message"
end


-- Dissect: Header Record Message
nse_nsefo_orderentry_nnf_v9_51.header_record_message.dissect = function(buffer, offset, packet, parent)
  local display = nse_nsefo_orderentry_nnf_v9_51.header_record_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- Local Database Record Bytes
nse_nsefo_orderentry_nnf_v9_51.local_database_record_bytes = {}

-- Size: Local Database Record Bytes
nse_nsefo_orderentry_nnf_v9_51.local_database_record_bytes.size = function(buffer, offset)
  return buffer:len() - offset
end

-- Display: Local Database Record Bytes
nse_nsefo_orderentry_nnf_v9_51.local_database_record_bytes.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Local Database Record Bytes
nse_nsefo_orderentry_nnf_v9_51.local_database_record_bytes.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency for Data Payload
  local end_of_payload = buffer:len()

  -- Data Payload: 0 Byte
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, data_payload = nse_nsefo_orderentry_nnf_v9_51.data_payload.dissect(buffer, index, packet, parent, end_of_payload - index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Local Database Record Bytes
nse_nsefo_orderentry_nnf_v9_51.local_database_record_bytes.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.local_database_record_bytes, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.local_database_record_bytes.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.local_database_record_bytes.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.local_database_record_bytes.fields(buffer, offset, packet, parent)
  end
end

-- Bcast Index Map Details
nse_nsefo_orderentry_nnf_v9_51.bcast_index_map_details = {}

-- Size: Bcast Index Map Details
nse_nsefo_orderentry_nnf_v9_51.bcast_index_map_details.size =
  nse_nsefo_orderentry_nnf_v9_51.bcast_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.changed_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.delete_flag.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_update_date_time.size

-- Display: Bcast Index Map Details
nse_nsefo_orderentry_nnf_v9_51.bcast_index_map_details.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Bcast Index Map Details
nse_nsefo_orderentry_nnf_v9_51.bcast_index_map_details.fields = function(buffer, offset, packet, parent, bcast_index_map_details_index)
  local index = offset

  -- Implicit Bcast Index Map Details Index
  if bcast_index_map_details_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.bcast_index_map_details_index, bcast_index_map_details_index)
    iteration:set_generated()
  end

  -- Bcast Name: CHAR
  index, bcast_name = nse_nsefo_orderentry_nnf_v9_51.bcast_name.dissect(buffer, index, packet, parent)

  -- Changed Name: CHAR
  index, changed_name = nse_nsefo_orderentry_nnf_v9_51.changed_name.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nse_nsefo_orderentry_nnf_v9_51.delete_flag.dissect(buffer, index, packet, parent)

  -- Last Update Date Time: LONG
  index, last_update_date_time = nse_nsefo_orderentry_nnf_v9_51.last_update_date_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Bcast Index Map Details
nse_nsefo_orderentry_nnf_v9_51.bcast_index_map_details.dissect = function(buffer, offset, packet, parent, bcast_index_map_details_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.bcast_index_map_details, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.bcast_index_map_details.fields(buffer, offset, packet, parent, bcast_index_map_details_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.bcast_index_map_details.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.bcast_index_map_details.fields(buffer, offset, packet, parent, bcast_index_map_details_index)
  end
end

-- Download Index Map
nse_nsefo_orderentry_nnf_v9_51.download_index_map = {}

-- Size: Download Index Map
nse_nsefo_orderentry_nnf_v9_51.download_index_map.size =
  nse_nsefo_orderentry_nnf_v9_51.no_of_records.size + 
  10 * nse_nsefo_orderentry_nnf_v9_51.bcast_index_map_details.size

-- Display: Download Index Map
nse_nsefo_orderentry_nnf_v9_51.download_index_map.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Download Index Map
nse_nsefo_orderentry_nnf_v9_51.download_index_map.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Records: SHORT
  index, no_of_records = nse_nsefo_orderentry_nnf_v9_51.no_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Bcast Index Map Details
  for bcast_index_map_details_index = 1, 10 do
    index, bcast_index_map_details = nse_nsefo_orderentry_nnf_v9_51.bcast_index_map_details.dissect(buffer, index, packet, parent, bcast_index_map_details_index)
  end

  return index
end

-- Dissect: Download Index Map
nse_nsefo_orderentry_nnf_v9_51.download_index_map.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_index_map, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.download_index_map.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.download_index_map.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.download_index_map.fields(buffer, offset, packet, parent)
  end
end

-- Download Index Details
nse_nsefo_orderentry_nnf_v9_51.download_index_details = {}

-- Size: Download Index Details
nse_nsefo_orderentry_nnf_v9_51.download_index_details.size =
  nse_nsefo_orderentry_nnf_v9_51.index_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.token.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_update_date_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size

-- Display: Download Index Details
nse_nsefo_orderentry_nnf_v9_51.download_index_details.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Download Index Details
nse_nsefo_orderentry_nnf_v9_51.download_index_details.fields = function(buffer, offset, packet, parent, download_index_details_index)
  local index = offset

  -- Implicit Download Index Details Index
  if download_index_details_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_index_details_index, download_index_details_index)
    iteration:set_generated()
  end

  -- Index Name: CHAR
  index, index_name = nse_nsefo_orderentry_nnf_v9_51.index_name.dissect(buffer, index, packet, parent)

  -- Token: LONG
  index, token = nse_nsefo_orderentry_nnf_v9_51.token.dissect(buffer, index, packet, parent)

  -- Last Update Date Time: LONG
  index, last_update_date_time = nse_nsefo_orderentry_nnf_v9_51.last_update_date_time.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  return index
end

-- Dissect: Download Index Details
nse_nsefo_orderentry_nnf_v9_51.download_index_details.dissect = function(buffer, offset, packet, parent, download_index_details_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_index_details, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.download_index_details.fields(buffer, offset, packet, parent, download_index_details_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.download_index_details.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.download_index_details.fields(buffer, offset, packet, parent, download_index_details_index)
  end
end

-- Download Index
nse_nsefo_orderentry_nnf_v9_51.download_index = {}

-- Size: Download Index
nse_nsefo_orderentry_nnf_v9_51.download_index.size =
  nse_nsefo_orderentry_nnf_v9_51.no_of_records.size + 
  17 * nse_nsefo_orderentry_nnf_v9_51.download_index_details.size

-- Display: Download Index
nse_nsefo_orderentry_nnf_v9_51.download_index.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Download Index
nse_nsefo_orderentry_nnf_v9_51.download_index.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- No Of Records: SHORT
  index, no_of_records = nse_nsefo_orderentry_nnf_v9_51.no_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Download Index Details
  for download_index_details_index = 1, 17 do
    index, download_index_details = nse_nsefo_orderentry_nnf_v9_51.download_index_details.dissect(buffer, index, packet, parent, download_index_details_index)
  end

  return index
end

-- Dissect: Download Index
nse_nsefo_orderentry_nnf_v9_51.download_index.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_index, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.download_index.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.download_index.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.download_index.fields(buffer, offset, packet, parent)
  end
end

-- Instrument Master Change Message
nse_nsefo_orderentry_nnf_v9_51.instrument_master_change_message = {}

-- Size: Instrument Master Change Message
nse_nsefo_orderentry_nnf_v9_51.instrument_master_change_message.size =
  nse_nsefo_orderentry_nnf_v9_51.instrument_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.instrument_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.instrument_description.size + 
  nse_nsefo_orderentry_nnf_v9_51.instrument_update_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.delete_flag.size

-- Display: Instrument Master Change Message
nse_nsefo_orderentry_nnf_v9_51.instrument_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Instrument Master Change Message
nse_nsefo_orderentry_nnf_v9_51.instrument_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Instrument Id: SHORT
  index, instrument_id = nse_nsefo_orderentry_nnf_v9_51.instrument_id.dissect(buffer, index, packet, parent)

  -- Instrument Name: CHAR
  index, instrument_name = nse_nsefo_orderentry_nnf_v9_51.instrument_name.dissect(buffer, index, packet, parent)

  -- Instrument Description: CHAR
  index, instrument_description = nse_nsefo_orderentry_nnf_v9_51.instrument_description.dissect(buffer, index, packet, parent)

  -- Instrument Update Time: LONG
  index, instrument_update_time = nse_nsefo_orderentry_nnf_v9_51.instrument_update_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nse_nsefo_orderentry_nnf_v9_51.delete_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Instrument Master Change Message
nse_nsefo_orderentry_nnf_v9_51.instrument_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.instrument_master_change_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.instrument_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.instrument_master_change_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.instrument_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-- St Sec Status Per Market
nse_nsefo_orderentry_nnf_v9_51.st_sec_status_per_market = {}

-- Size: St Sec Status Per Market
nse_nsefo_orderentry_nnf_v9_51.st_sec_status_per_market.size =
  nse_nsefo_orderentry_nnf_v9_51.status.size

-- Display: St Sec Status Per Market
nse_nsefo_orderentry_nnf_v9_51.st_sec_status_per_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Sec Status Per Market
nse_nsefo_orderentry_nnf_v9_51.st_sec_status_per_market.fields = function(buffer, offset, packet, parent, st_sec_status_per_market_index)
  local index = offset

  -- Implicit St Sec Status Per Market Index
  if st_sec_status_per_market_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_sec_status_per_market_index, st_sec_status_per_market_index)
    iteration:set_generated()
  end

  -- Status: SHORT
  index, status = nse_nsefo_orderentry_nnf_v9_51.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Sec Status Per Market
nse_nsefo_orderentry_nnf_v9_51.st_sec_status_per_market.dissect = function(buffer, offset, packet, parent, st_sec_status_per_market_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_sec_status_per_market, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.st_sec_status_per_market.fields(buffer, offset, packet, parent, st_sec_status_per_market_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.st_sec_status_per_market.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.st_sec_status_per_market.fields(buffer, offset, packet, parent, st_sec_status_per_market_index)
  end
end

-- Token And Eligibility
nse_nsefo_orderentry_nnf_v9_51.token_and_eligibility = {}

-- Size: Token And Eligibility
nse_nsefo_orderentry_nnf_v9_51.token_and_eligibility.size =
  nse_nsefo_orderentry_nnf_v9_51.token.size + 
  4 * nse_nsefo_orderentry_nnf_v9_51.st_sec_status_per_market.size

-- Display: Token And Eligibility
nse_nsefo_orderentry_nnf_v9_51.token_and_eligibility.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Token And Eligibility
nse_nsefo_orderentry_nnf_v9_51.token_and_eligibility.fields = function(buffer, offset, packet, parent, token_and_eligibility_index)
  local index = offset

  -- Implicit Token And Eligibility Index
  if token_and_eligibility_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.token_and_eligibility_index, token_and_eligibility_index)
    iteration:set_generated()
  end

  -- Token: LONG
  index, token = nse_nsefo_orderentry_nnf_v9_51.token.dissect(buffer, index, packet, parent)

  -- Array Of: St Sec Status Per Market
  for st_sec_status_per_market_index = 1, 4 do
    index, st_sec_status_per_market = nse_nsefo_orderentry_nnf_v9_51.st_sec_status_per_market.dissect(buffer, index, packet, parent, st_sec_status_per_market_index)
  end

  return index
end

-- Dissect: Token And Eligibility
nse_nsefo_orderentry_nnf_v9_51.token_and_eligibility.dissect = function(buffer, offset, packet, parent, token_and_eligibility_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.token_and_eligibility, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.token_and_eligibility.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
  end
end

-- Security Status Change Message
nse_nsefo_orderentry_nnf_v9_51.security_status_change_message = {}

-- Size: Security Status Change Message
nse_nsefo_orderentry_nnf_v9_51.security_status_change_message.size =
  nse_nsefo_orderentry_nnf_v9_51.number_of_records.size + 
  35 * nse_nsefo_orderentry_nnf_v9_51.token_and_eligibility.size

-- Display: Security Status Change Message
nse_nsefo_orderentry_nnf_v9_51.security_status_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Change Message
nse_nsefo_orderentry_nnf_v9_51.security_status_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nse_nsefo_orderentry_nnf_v9_51.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Token And Eligibility
  for token_and_eligibility_index = 1, 35 do
    index, token_and_eligibility = nse_nsefo_orderentry_nnf_v9_51.token_and_eligibility.dissect(buffer, index, packet, parent, token_and_eligibility_index)
  end

  return index
end

-- Dissect: Security Status Change Message
nse_nsefo_orderentry_nnf_v9_51.security_status_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.security_status_change_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.security_status_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.security_status_change_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.security_status_change_message.fields(buffer, offset, packet, parent)
  end
end

-- Participant Master Change Message
nse_nsefo_orderentry_nnf_v9_51.participant_master_change_message = {}

-- Size: Participant Master Change Message
nse_nsefo_orderentry_nnf_v9_51.participant_master_change_message.size =
  nse_nsefo_orderentry_nnf_v9_51.participant_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.participant_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.participant_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.participant_update_date_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.delete_flag.size

-- Display: Participant Master Change Message
nse_nsefo_orderentry_nnf_v9_51.participant_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Participant Master Change Message
nse_nsefo_orderentry_nnf_v9_51.participant_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Id: CHAR
  index, participant_id = nse_nsefo_orderentry_nnf_v9_51.participant_id.dissect(buffer, index, packet, parent)

  -- Participant Name: CHAR
  index, participant_name = nse_nsefo_orderentry_nnf_v9_51.participant_name.dissect(buffer, index, packet, parent)

  -- Participant Status: CHAR
  index, participant_status = nse_nsefo_orderentry_nnf_v9_51.participant_status.dissect(buffer, index, packet, parent)

  -- Participant Update Date Time: LONG
  index, participant_update_date_time = nse_nsefo_orderentry_nnf_v9_51.participant_update_date_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nse_nsefo_orderentry_nnf_v9_51.delete_flag.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Participant Master Change Message
nse_nsefo_orderentry_nnf_v9_51.participant_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.participant_master_change_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.participant_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.participant_master_change_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.participant_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-- St Purpose
nse_nsefo_orderentry_nnf_v9_51.st_purpose = {}

-- Size: St Purpose
nse_nsefo_orderentry_nnf_v9_51.st_purpose.size = 2

-- Parse: St Purpose
nse_nsefo_orderentry_nnf_v9_51.st_purpose.parse = TvbRange.uint

-- Display: St Purpose
nse_nsefo_orderentry_nnf_v9_51.st_purpose.display = function(range, value, packet, parent)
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
nse_nsefo_orderentry_nnf_v9_51.st_purpose.bits = function(range, value, packet, parent)

  -- Reserved 13: 3 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_13, range, value)

  -- Is Corporate Adjusted: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.is_corporate_adjusted, range, value)

  -- Is This Asset: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.is_this_asset, range, value)

  -- Pl Allowed: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.pl_allowed, range, value)

  -- Ex Rejection Allowed: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_rejection_allowed, range, value)

  -- Ex Allowed: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.ex_allowed, range, value)

  -- Exercise Style: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.exercise_style, range, value)

  -- Purpose Reserved 10: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.purpose_reserved_10, range, value)

  -- Egm: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.egm, range, value)

  -- Agm: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.agm, range, value)

  -- Interest: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.interest, range, value)

  -- Bonus: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.bonus, range, value)

  -- Rights: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.rights, range, value)

  -- Dividend: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.dividend, range, value)
end

-- Dissect: St Purpose
nse_nsefo_orderentry_nnf_v9_51.st_purpose.dissect = function(buffer, offset, packet, parent)
  local size = nse_nsefo_orderentry_nnf_v9_51.st_purpose.size
  local range = buffer(offset, size)
  local value = nse_nsefo_orderentry_nnf_v9_51.st_purpose.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.st_purpose.display(range, value, packet, parent)
  local element = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_purpose, range, display)

  if show.structs then
    nse_nsefo_orderentry_nnf_v9_51.st_purpose.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- St Eligibility Indicators
nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators = {}

-- Size: St Eligibility Indicators
nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.size = 2

-- Parse: St Eligibility Indicators
nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.parse = TvbRange.uint

-- Display: St Eligibility Indicators
nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.display = function(range, value, packet, parent)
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
nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.bits = function(range, value, packet, parent)

  -- Reserved 113: 13 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_113, range, value)

  -- Minimum Fill: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.minimum_fill, range, value)

  -- Aon: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.aon, range, value)

  -- Participate In Market Index: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.participate_in_market_index, range, value)
end

-- Dissect: St Eligibility Indicators
nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.dissect = function(buffer, offset, packet, parent)
  local size = nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.size
  local range = buffer(offset, size)
  local value = nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.display(range, value, packet, parent)
  local element = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_eligibility_indicators, range, display)

  if show.structs then
    nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- Security Eligibility Flags
nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags = {}

-- Size: Security Eligibility Flags
nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.size = 1

-- Parse: Security Eligibility Flags
nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.parse = TvbRange.le_uint

-- Display: Security Eligibility Flags
nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Eligibility flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Eligibility"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Eligibility Flags
nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.bits = function(range, value, packet, parent)

  -- Reserved 17: 7 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_17, range, value)

  -- Eligibility: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.eligibility, range, value)
end

-- Dissect: Security Eligibility Flags
nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.dissect = function(buffer, offset, packet, parent)
  local size = nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.size
  local range = buffer(offset, size)
  local value = nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.display(range, value, packet, parent)
  local element = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.security_eligibility_flags, range, display)

  if show.structs then
    nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- St Sec Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_sec_eligibility_per_mkt = {}

-- Size: St Sec Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_sec_eligibility_per_mkt.size =
  nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler.size + 
  nse_nsefo_orderentry_nnf_v9_51.status.size

-- Display: St Sec Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_sec_eligibility_per_mkt.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Sec Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_sec_eligibility_per_mkt.fields = function(buffer, offset, packet, parent, st_sec_eligibility_per_mkt_index)
  local index = offset

  -- Implicit St Sec Eligibility Per Mkt Index
  if st_sec_eligibility_per_mkt_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_sec_eligibility_per_mkt_index, st_sec_eligibility_per_mkt_index)
    iteration:set_generated()
  end

  -- Security Eligibility Flags: Struct of 2 fields
  index, security_eligibility_flags = nse_nsefo_orderentry_nnf_v9_51.security_eligibility_flags.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nse_nsefo_orderentry_nnf_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler.size
  end

  -- Status: SHORT
  index, status = nse_nsefo_orderentry_nnf_v9_51.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Sec Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_sec_eligibility_per_mkt.dissect = function(buffer, offset, packet, parent, st_sec_eligibility_per_mkt_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_sec_eligibility_per_mkt, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.st_sec_eligibility_per_mkt.fields(buffer, offset, packet, parent, st_sec_eligibility_per_mkt_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.st_sec_eligibility_per_mkt.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.st_sec_eligibility_per_mkt.fields(buffer, offset, packet, parent, st_sec_eligibility_per_mkt_index)
  end
end

-- Security Master Change Message
nse_nsefo_orderentry_nnf_v9_51.security_master_change_message = {}

-- Size: Security Master Change Message
nse_nsefo_orderentry_nnf_v9_51.security_master_change_message.size =
  nse_nsefo_orderentry_nnf_v9_51.token.size + 
  nse_nsefo_orderentry_nnf_v9_51.sec_info.size + 
  nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.size + 
  nse_nsefo_orderentry_nnf_v9_51.issued_capital.size + 
  nse_nsefo_orderentry_nnf_v9_51.warning_quantity.size + 
  nse_nsefo_orderentry_nnf_v9_51.freeze_quantity.size + 
  nse_nsefo_orderentry_nnf_v9_51.credit_rating.size + 
  4 * nse_nsefo_orderentry_nnf_v9_51.st_sec_eligibility_per_mkt.size + 
  nse_nsefo_orderentry_nnf_v9_51.issue_rate.size + 
  nse_nsefo_orderentry_nnf_v9_51.issue_start_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.interest_payment_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.issue_maturity_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.margin_percentage.size + 
  nse_nsefo_orderentry_nnf_v9_51.minimum_lot_quantity.size + 
  nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.size + 
  nse_nsefo_orderentry_nnf_v9_51.tick_size.size + 
  nse_nsefo_orderentry_nnf_v9_51.security_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.listing_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.expulsion_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.re_admission_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.record_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.low_price_range.size + 
  nse_nsefo_orderentry_nnf_v9_51.high_price_range.size + 
  nse_nsefo_orderentry_nnf_v9_51.expiry_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.no_delivery_start_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.no_delivery_end_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.size + 
  nse_nsefo_orderentry_nnf_v9_51.book_closure_start_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.book_closure_end_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.exercise_start_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.exercise_end_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.old_token.size + 
  nse_nsefo_orderentry_nnf_v9_51.asset_instrument.size + 
  nse_nsefo_orderentry_nnf_v9_51.asset_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.asset_token.size + 
  nse_nsefo_orderentry_nnf_v9_51.intrinsic_value.size + 
  nse_nsefo_orderentry_nnf_v9_51.extrinsic_value.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_purpose.size + 
  nse_nsefo_orderentry_nnf_v9_51.local_update_date_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.delete_flag.size + 
  nse_nsefo_orderentry_nnf_v9_51.remark.size + 
  nse_nsefo_orderentry_nnf_v9_51.base_price.size

-- Display: Security Master Change Message
nse_nsefo_orderentry_nnf_v9_51.security_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Master Change Message
nse_nsefo_orderentry_nnf_v9_51.security_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nse_nsefo_orderentry_nnf_v9_51.token.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 7 fields
  index, sec_info = nse_nsefo_orderentry_nnf_v9_51.sec_info.dissect(buffer, index, packet, parent)

  -- Permitted To Trade: SHORT
  index, permitted_to_trade = nse_nsefo_orderentry_nnf_v9_51.permitted_to_trade.dissect(buffer, index, packet, parent)

  -- Issued Capital: DOUBLE
  index, issued_capital = nse_nsefo_orderentry_nnf_v9_51.issued_capital.dissect(buffer, index, packet, parent)

  -- Warning Quantity: LONG
  index, warning_quantity = nse_nsefo_orderentry_nnf_v9_51.warning_quantity.dissect(buffer, index, packet, parent)

  -- Freeze Quantity: LONG
  index, freeze_quantity = nse_nsefo_orderentry_nnf_v9_51.freeze_quantity.dissect(buffer, index, packet, parent)

  -- Credit Rating: CHAR
  index, credit_rating = nse_nsefo_orderentry_nnf_v9_51.credit_rating.dissect(buffer, index, packet, parent)

  -- Array Of: St Sec Eligibility Per Mkt
  for st_sec_eligibility_per_mkt_index = 1, 4 do
    index, st_sec_eligibility_per_mkt = nse_nsefo_orderentry_nnf_v9_51.st_sec_eligibility_per_mkt.dissect(buffer, index, packet, parent, st_sec_eligibility_per_mkt_index)
  end

  -- Issue Rate: SHORT
  index, issue_rate = nse_nsefo_orderentry_nnf_v9_51.issue_rate.dissect(buffer, index, packet, parent)

  -- Issue Start Date: LONG
  index, issue_start_date = nse_nsefo_orderentry_nnf_v9_51.issue_start_date.dissect(buffer, index, packet, parent)

  -- Interest Payment Date: LONG
  index, interest_payment_date = nse_nsefo_orderentry_nnf_v9_51.interest_payment_date.dissect(buffer, index, packet, parent)

  -- Issue Maturity Date: LONG
  index, issue_maturity_date = nse_nsefo_orderentry_nnf_v9_51.issue_maturity_date.dissect(buffer, index, packet, parent)

  -- Margin Percentage: LONG
  index, margin_percentage = nse_nsefo_orderentry_nnf_v9_51.margin_percentage.dissect(buffer, index, packet, parent)

  -- Minimum Lot Quantity: LONG
  index, minimum_lot_quantity = nse_nsefo_orderentry_nnf_v9_51.minimum_lot_quantity.dissect(buffer, index, packet, parent)

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nse_nsefo_orderentry_nnf_v9_51.tick_size.dissect(buffer, index, packet, parent)

  -- Security Name: CHAR
  index, security_name = nse_nsefo_orderentry_nnf_v9_51.security_name.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Listing Date: LONG
  index, listing_date = nse_nsefo_orderentry_nnf_v9_51.listing_date.dissect(buffer, index, packet, parent)

  -- Expulsion Date: LONG
  index, expulsion_date = nse_nsefo_orderentry_nnf_v9_51.expulsion_date.dissect(buffer, index, packet, parent)

  -- Re Admission Date: LONG
  index, re_admission_date = nse_nsefo_orderentry_nnf_v9_51.re_admission_date.dissect(buffer, index, packet, parent)

  -- Record Date: LONG
  index, record_date = nse_nsefo_orderentry_nnf_v9_51.record_date.dissect(buffer, index, packet, parent)

  -- Low Price Range: LONG
  index, low_price_range = nse_nsefo_orderentry_nnf_v9_51.low_price_range.dissect(buffer, index, packet, parent)

  -- High Price Range: LONG
  index, high_price_range = nse_nsefo_orderentry_nnf_v9_51.high_price_range.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nse_nsefo_orderentry_nnf_v9_51.expiry_date.dissect(buffer, index, packet, parent)

  -- No Delivery Start Date: LONG
  index, no_delivery_start_date = nse_nsefo_orderentry_nnf_v9_51.no_delivery_start_date.dissect(buffer, index, packet, parent)

  -- No Delivery End Date: LONG
  index, no_delivery_end_date = nse_nsefo_orderentry_nnf_v9_51.no_delivery_end_date.dissect(buffer, index, packet, parent)

  -- St Eligibility Indicators: Struct of 4 fields
  index, st_eligibility_indicators = nse_nsefo_orderentry_nnf_v9_51.st_eligibility_indicators.dissect(buffer, index, packet, parent)

  -- Book Closure Start Date: LONG
  index, book_closure_start_date = nse_nsefo_orderentry_nnf_v9_51.book_closure_start_date.dissect(buffer, index, packet, parent)

  -- Book Closure End Date: LONG
  index, book_closure_end_date = nse_nsefo_orderentry_nnf_v9_51.book_closure_end_date.dissect(buffer, index, packet, parent)

  -- Exercise Start Date: LONG
  index, exercise_start_date = nse_nsefo_orderentry_nnf_v9_51.exercise_start_date.dissect(buffer, index, packet, parent)

  -- Exercise End Date: LONG
  index, exercise_end_date = nse_nsefo_orderentry_nnf_v9_51.exercise_end_date.dissect(buffer, index, packet, parent)

  -- Old Token: LONG
  index, old_token = nse_nsefo_orderentry_nnf_v9_51.old_token.dissect(buffer, index, packet, parent)

  -- Asset Instrument: CHAR
  index, asset_instrument = nse_nsefo_orderentry_nnf_v9_51.asset_instrument.dissect(buffer, index, packet, parent)

  -- Asset Name: CHAR
  index, asset_name = nse_nsefo_orderentry_nnf_v9_51.asset_name.dissect(buffer, index, packet, parent)

  -- Asset Token: LONG
  index, asset_token = nse_nsefo_orderentry_nnf_v9_51.asset_token.dissect(buffer, index, packet, parent)

  -- Intrinsic Value: LONG
  index, intrinsic_value = nse_nsefo_orderentry_nnf_v9_51.intrinsic_value.dissect(buffer, index, packet, parent)

  -- Extrinsic Value: LONG
  index, extrinsic_value = nse_nsefo_orderentry_nnf_v9_51.extrinsic_value.dissect(buffer, index, packet, parent)

  -- St Purpose: Struct of 14 fields
  index, st_purpose = nse_nsefo_orderentry_nnf_v9_51.st_purpose.dissect(buffer, index, packet, parent)

  -- Local Update Date Time: LONG
  index, local_update_date_time = nse_nsefo_orderentry_nnf_v9_51.local_update_date_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nse_nsefo_orderentry_nnf_v9_51.delete_flag.dissect(buffer, index, packet, parent)

  -- Remark: CHAR
  index, remark = nse_nsefo_orderentry_nnf_v9_51.remark.dissect(buffer, index, packet, parent)

  -- Base Price: LONG
  index, base_price = nse_nsefo_orderentry_nnf_v9_51.base_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Master Change Message
nse_nsefo_orderentry_nnf_v9_51.security_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.security_master_change_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.security_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.security_master_change_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.security_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-- Local Database Record
nse_nsefo_orderentry_nnf_v9_51.local_database_record = {}

-- Dispatch: Local Database Record
nse_nsefo_orderentry_nnf_v9_51.local_database_record.dispatch = {
  [7305] = nse_nsefo_orderentry_nnf_v9_51.security_master_change_message.dissect,
  [7306] = nse_nsefo_orderentry_nnf_v9_51.participant_master_change_message.dissect,
  [7320] = nse_nsefo_orderentry_nnf_v9_51.security_status_change_message.dissect,
  [7324] = nse_nsefo_orderentry_nnf_v9_51.instrument_master_change_message.dissect,
  [7325] = nse_nsefo_orderentry_nnf_v9_51.download_index.dissect,
  [7326] = nse_nsefo_orderentry_nnf_v9_51.download_index_map.dissect,
}

-- Dissect: Local Database Record
nse_nsefo_orderentry_nnf_v9_51.local_database_record.dissect = function(buffer, offset, packet, parent, inner_transaction_code)
  local dissect = nse_nsefo_orderentry_nnf_v9_51.local_database_record.dispatch[inner_transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Local Database Record Bytes
  return nse_nsefo_orderentry_nnf_v9_51.local_database_record_bytes.dissect(buffer, offset, packet, parent)
end

-- Local Database Data
nse_nsefo_orderentry_nnf_v9_51.local_database_data = {}

-- Display: Local Database Data
nse_nsefo_orderentry_nnf_v9_51.local_database_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Local Database Data
nse_nsefo_orderentry_nnf_v9_51.local_database_data.fields = function(buffer, offset, packet, parent, size_of_local_database_data)
  local index = offset

  -- Dependency element: Inner Transaction Code
  local inner_transaction_code = buffer(offset - 30, 2):int()

  -- Local Database Record: Runtime Type with 7 branches
  index = nse_nsefo_orderentry_nnf_v9_51.local_database_record.dissect(buffer, index, packet, parent, inner_transaction_code)

  return index
end

-- Dissect: Local Database Data
nse_nsefo_orderentry_nnf_v9_51.local_database_data.dissect = function(buffer, offset, packet, parent, size_of_local_database_data)
  local index = offset + size_of_local_database_data

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.local_database_data, buffer(offset, 0))
    local decoded, failure = pcall(nse_nsefo_orderentry_nnf_v9_51.local_database_data.fields, bounded, offset, packet, parent, size_of_local_database_data)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded, "Local Database Data does not decode within its "..size_of_local_database_data.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Local Database Data reads "..(failure - offset).." of its "..size_of_local_database_data.." bytes")
    end
    parent:set_len(size_of_local_database_data)
    local display = nse_nsefo_orderentry_nnf_v9_51.local_database_data.display(buffer, packet, parent)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nse_nsefo_orderentry_nnf_v9_51.local_database_data.fields, bounded, offset, packet, parent, size_of_local_database_data)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded, "Local Database Data does not decode within its "..size_of_local_database_data.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Local Database Data reads "..(failure - offset).." of its "..size_of_local_database_data.." bytes")
    end

    return index
  end
end

-- Inner Header
nse_nsefo_orderentry_nnf_v9_51.inner_header = {}

-- Size: Inner Header
nse_nsefo_orderentry_nnf_v9_51.inner_header.size =
  nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_log_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_alpha_char.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_error_code.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.inner_message_length.size

-- Display: Inner Header
nse_nsefo_orderentry_nnf_v9_51.inner_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inner Header
nse_nsefo_orderentry_nnf_v9_51.inner_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inner Trader Id: LONG
  index, inner_trader_id = nse_nsefo_orderentry_nnf_v9_51.inner_trader_id.dissect(buffer, index, packet, parent)

  -- Inner Log Time: LONG
  index, inner_log_time = nse_nsefo_orderentry_nnf_v9_51.inner_log_time.dissect(buffer, index, packet, parent)

  -- Inner Alpha Char: CHAR
  index, inner_alpha_char = nse_nsefo_orderentry_nnf_v9_51.inner_alpha_char.dissect(buffer, index, packet, parent)

  -- Inner Transaction Code: SHORT
  index, inner_transaction_code = nse_nsefo_orderentry_nnf_v9_51.inner_transaction_code.dissect(buffer, index, packet, parent)

  -- Inner Error Code: SHORT
  index, inner_error_code = nse_nsefo_orderentry_nnf_v9_51.inner_error_code.dissect(buffer, index, packet, parent)

  -- Inner Timestamp: LONG LONG
  index, inner_timestamp = nse_nsefo_orderentry_nnf_v9_51.inner_timestamp.dissect(buffer, index, packet, parent)

  -- Inner Time Stamp 1: CHAR
  index, inner_time_stamp_1 = nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_1.dissect(buffer, index, packet, parent)

  -- Inner Time Stamp 2: CHAR
  index, inner_time_stamp_2 = nse_nsefo_orderentry_nnf_v9_51.inner_time_stamp_2.dissect(buffer, index, packet, parent)

  -- Inner Message Length: SHORT
  index, inner_message_length = nse_nsefo_orderentry_nnf_v9_51.inner_message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inner Header
nse_nsefo_orderentry_nnf_v9_51.inner_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.inner_header, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.inner_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.inner_header.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.inner_header.fields(buffer, offset, packet, parent)
  end
end

-- Update Local Database Data Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_data_message = {}

-- Calculate size of: Update Local Database Data Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_data_message.size = function(buffer, offset)
  local index = 0

  index = index + nse_nsefo_orderentry_nnf_v9_51.inner_header.size

  -- Parse runtime size of: Local Database Data
  local message_length = buffer(offset + index - 42, 2):int()
  index = index + message_length - 80

  return index
end

-- Display: Update Local Database Data Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Data Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inner Header: Struct of 9 fields
  index, inner_header = nse_nsefo_orderentry_nnf_v9_51.inner_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):int()

  -- Runtime Size Of: Local Database Data
  local size_of_local_database_data = message_length - 80

  -- Local Database Data: Struct of 1 fields
  index, local_database_data = nse_nsefo_orderentry_nnf_v9_51.local_database_data.dissect(buffer, index, packet, parent, size_of_local_database_data)

  return index
end

-- Dissect: Update Local Database Data Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.update_local_database_data_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.update_local_database_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.update_local_database_data_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.update_local_database_data_message.fields(buffer, offset, packet, parent)
  end
end

-- Update Local Database Trailer Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_trailer_message = {}

-- Size: Update Local Database Trailer Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_trailer_message.size =
  nse_nsefo_orderentry_nnf_v9_51.reserved_2.size

-- Display: Update Local Database Trailer Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_trailer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Trailer Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_trailer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnf_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_2.size
  end

  return index
end

-- Dissect: Update Local Database Trailer Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_trailer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.update_local_database_trailer_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.update_local_database_trailer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.update_local_database_trailer_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.update_local_database_trailer_message.fields(buffer, offset, packet, parent)
  end
end

-- Update Local Database Header Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_header_message = {}

-- Size: Update Local Database Header Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_header_message.size =
  nse_nsefo_orderentry_nnf_v9_51.reserved_2.size

-- Display: Update Local Database Header Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Header Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnf_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_2.size
  end

  return index
end

-- Dissect: Update Local Database Header Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.update_local_database_header_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.update_local_database_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.update_local_database_header_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.update_local_database_header_message.fields(buffer, offset, packet, parent)
  end
end

-- New Encryption Tail
nse_nsefo_orderentry_nnf_v9_51.new_encryption_tail = {}

-- Size: New Encryption Tail
nse_nsefo_orderentry_nnf_v9_51.new_encryption_tail.size =
  nse_nsefo_orderentry_nnf_v9_51.static_cryptographic_iv.size + 
  nse_nsefo_orderentry_nnf_v9_51.dynamic_cryptographic_iv.size + 
  nse_nsefo_orderentry_nnf_v9_51.cryptographic_additional_key.size

-- Display: New Encryption Tail
nse_nsefo_orderentry_nnf_v9_51.new_encryption_tail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Encryption Tail
nse_nsefo_orderentry_nnf_v9_51.new_encryption_tail.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Static Cryptographic Iv: CHAR
  index, static_cryptographic_iv = nse_nsefo_orderentry_nnf_v9_51.static_cryptographic_iv.dissect(buffer, index, packet, parent)

  -- Dynamic Cryptographic Iv: LONG LONG
  index, dynamic_cryptographic_iv = nse_nsefo_orderentry_nnf_v9_51.dynamic_cryptographic_iv.dissect(buffer, index, packet, parent)

  -- Cryptographic Additional Key: CHAR
  index, cryptographic_additional_key = nse_nsefo_orderentry_nnf_v9_51.cryptographic_additional_key.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Encryption Tail
nse_nsefo_orderentry_nnf_v9_51.new_encryption_tail.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.new_encryption_tail, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.new_encryption_tail.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.new_encryption_tail.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.new_encryption_tail.fields(buffer, offset, packet, parent)
  end
end

-- Existing Encryption Tail
nse_nsefo_orderentry_nnf_v9_51.existing_encryption_tail = {}

-- Size: Existing Encryption Tail
nse_nsefo_orderentry_nnf_v9_51.existing_encryption_tail.size =
  nse_nsefo_orderentry_nnf_v9_51.cryptographic_iv.size

-- Display: Existing Encryption Tail
nse_nsefo_orderentry_nnf_v9_51.existing_encryption_tail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Existing Encryption Tail
nse_nsefo_orderentry_nnf_v9_51.existing_encryption_tail.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Cryptographic Iv: CHAR
  index, cryptographic_iv = nse_nsefo_orderentry_nnf_v9_51.cryptographic_iv.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Existing Encryption Tail
nse_nsefo_orderentry_nnf_v9_51.existing_encryption_tail.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.existing_encryption_tail, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.existing_encryption_tail.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.existing_encryption_tail.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.existing_encryption_tail.fields(buffer, offset, packet, parent)
  end
end

-- Cryptographic Payload
nse_nsefo_orderentry_nnf_v9_51.cryptographic_payload = {}

-- Dispatch: Cryptographic Payload
nse_nsefo_orderentry_nnf_v9_51.cryptographic_payload.dispatch = {
  [124] = nse_nsefo_orderentry_nnf_v9_51.existing_encryption_tail.dissect,
  [136] = nse_nsefo_orderentry_nnf_v9_51.new_encryption_tail.dissect,
}

-- Dissect: Cryptographic Payload
nse_nsefo_orderentry_nnf_v9_51.cryptographic_payload.dissect = function(buffer, offset, packet, parent, message_length)
  local dissect = nse_nsefo_orderentry_nnf_v9_51.cryptographic_payload.dispatch[message_length]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- Cryptographic Tail
nse_nsefo_orderentry_nnf_v9_51.cryptographic_tail = {}

-- Calculate size of: Cryptographic Tail
nse_nsefo_orderentry_nnf_v9_51.cryptographic_tail.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Cryptographic Payload field
  local cryptographic_payload_offset = offset + index
  local cryptographic_payload_type = buffer(cryptographic_payload_offset - 70, 2):int()
  index = index + nse_nsefo_orderentry_nnf_v9_51.cryptographic_payload.size(buffer, cryptographic_payload_offset, cryptographic_payload_type)

  return index
end

-- Display: Cryptographic Tail
nse_nsefo_orderentry_nnf_v9_51.cryptographic_tail.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cryptographic Tail
nse_nsefo_orderentry_nnf_v9_51.cryptographic_tail.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset - 70, 2):int()

  -- Cryptographic Payload: Runtime Type with 2 branches
  index = nse_nsefo_orderentry_nnf_v9_51.cryptographic_payload.dissect(buffer, index, packet, parent, message_length)

  return index
end

-- Dissect: Cryptographic Tail
nse_nsefo_orderentry_nnf_v9_51.cryptographic_tail.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.cryptographic_tail, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.cryptographic_tail.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = nse_nsefo_orderentry_nnf_v9_51.cryptographic_tail.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.cryptographic_tail.fields(buffer, offset, packet, parent)
  end
end

-- Gateway Router Response Message
nse_nsefo_orderentry_nnf_v9_51.gateway_router_response_message = {}

-- Calculate size of: Gateway Router Response Message
nse_nsefo_orderentry_nnf_v9_51.gateway_router_response_message.size = function(buffer, offset)
  local index = 0

  index = index + nse_nsefo_orderentry_nnf_v9_51.box_id.size

  index = index + nse_nsefo_orderentry_nnf_v9_51.broker_id.size

  index = index + nse_nsefo_orderentry_nnf_v9_51.filler.size

  index = index + nse_nsefo_orderentry_nnf_v9_51.ip_address.size

  index = index + nse_nsefo_orderentry_nnf_v9_51.port.size

  index = index + nse_nsefo_orderentry_nnf_v9_51.session_key.size

  index = index + nse_nsefo_orderentry_nnf_v9_51.cryptographic_key.size

  index = index + nse_nsefo_orderentry_nnf_v9_51.cryptographic_tail.size(buffer, offset + index)

  return index
end

-- Display: Gateway Router Response Message
nse_nsefo_orderentry_nnf_v9_51.gateway_router_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gateway Router Response Message
nse_nsefo_orderentry_nnf_v9_51.gateway_router_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nsefo_orderentry_nnf_v9_51.box_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nse_nsefo_orderentry_nnf_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler.size
  end

  -- Ip Address: CHAR
  index, ip_address = nse_nsefo_orderentry_nnf_v9_51.ip_address.dissect(buffer, index, packet, parent)

  -- Port: LONG
  index, port = nse_nsefo_orderentry_nnf_v9_51.port.dissect(buffer, index, packet, parent)

  -- Session Key: CHAR
  index, session_key = nse_nsefo_orderentry_nnf_v9_51.session_key.dissect(buffer, index, packet, parent)

  -- Cryptographic Key: CHAR
  index, cryptographic_key = nse_nsefo_orderentry_nnf_v9_51.cryptographic_key.dissect(buffer, index, packet, parent)

  -- Cryptographic Tail: Struct of 1 fields
  index, cryptographic_tail = nse_nsefo_orderentry_nnf_v9_51.cryptographic_tail.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gateway Router Response Message
nse_nsefo_orderentry_nnf_v9_51.gateway_router_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.gateway_router_response_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.gateway_router_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.gateway_router_response_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.gateway_router_response_message.fields(buffer, offset, packet, parent)
  end
end

-- St Stock Eligible Indicators
nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators = {}

-- Size: St Stock Eligible Indicators
nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.size = 2

-- Parse: St Stock Eligible Indicators
nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.parse = TvbRange.uint

-- Display: St Stock Eligible Indicators
nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.display = function(range, value, packet, parent)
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
nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.bits = function(range, value, packet, parent)

  -- Reserved 113: 13 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_113, range, value)

  -- Books Merged: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.books_merged, range, value)

  -- Minimum Fill: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.minimum_fill, range, value)

  -- Eligible Aon: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.eligible_aon, range, value)
end

-- Dissect: St Stock Eligible Indicators
nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.dissect = function(buffer, offset, packet, parent)
  local size = nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.size
  local range = buffer(offset, size)
  local value = nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.display(range, value, packet, parent)
  local element = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_stock_eligible_indicators, range, display)

  if show.structs then
    nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- St Pl Market Status
nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status = {}

-- Size: St Pl Market Status
nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.size =
  nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.size + 
  nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.size + 
  nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.size + 
  nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.size

-- Display: St Pl Market Status
nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Pl Market Status
nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Pl Market Status Normal: SHORT
  index, pl_market_status_normal = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_normal.dissect(buffer, index, packet, parent)

  -- Pl Market Status Oddlot: SHORT
  index, pl_market_status_oddlot = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_oddlot.dissect(buffer, index, packet, parent)

  -- Pl Market Status Spot: SHORT
  index, pl_market_status_spot = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_spot.dissect(buffer, index, packet, parent)

  -- Pl Market Status Auction: SHORT
  index, pl_market_status_auction = nse_nsefo_orderentry_nnf_v9_51.pl_market_status_auction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Pl Market Status
nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_pl_market_status, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.fields(buffer, offset, packet, parent)
  end
end

-- St Ex Market Status
nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status = {}

-- Size: St Ex Market Status
nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.size =
  nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.size + 
  nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.size + 
  nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.size + 
  nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.size

-- Display: St Ex Market Status
nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Ex Market Status
nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Ex Market Status Normal: SHORT
  index, ex_market_status_normal = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_normal.dissect(buffer, index, packet, parent)

  -- Ex Market Status Oddlot: SHORT
  index, ex_market_status_oddlot = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_oddlot.dissect(buffer, index, packet, parent)

  -- Ex Market Status Spot: SHORT
  index, ex_market_status_spot = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_spot.dissect(buffer, index, packet, parent)

  -- Ex Market Status Auction: SHORT
  index, ex_market_status_auction = nse_nsefo_orderentry_nnf_v9_51.ex_market_status_auction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Ex Market Status
nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_ex_market_status, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.fields(buffer, offset, packet, parent)
  end
end

-- St Market Status
nse_nsefo_orderentry_nnf_v9_51.st_market_status = {}

-- Size: St Market Status
nse_nsefo_orderentry_nnf_v9_51.st_market_status.size =
  nse_nsefo_orderentry_nnf_v9_51.market_status_normal.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_status_spot.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_status_auction.size

-- Display: St Market Status
nse_nsefo_orderentry_nnf_v9_51.st_market_status.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: St Market Status
nse_nsefo_orderentry_nnf_v9_51.st_market_status.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Status Normal: SHORT
  index, market_status_normal = nse_nsefo_orderentry_nnf_v9_51.market_status_normal.dissect(buffer, index, packet, parent)

  -- Market Status Oddlot: SHORT
  index, market_status_oddlot = nse_nsefo_orderentry_nnf_v9_51.market_status_oddlot.dissect(buffer, index, packet, parent)

  -- Market Status Spot: SHORT
  index, market_status_spot = nse_nsefo_orderentry_nnf_v9_51.market_status_spot.dissect(buffer, index, packet, parent)

  -- Market Status Auction: SHORT
  index, market_status_auction = nse_nsefo_orderentry_nnf_v9_51.market_status_auction.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: St Market Status
nse_nsefo_orderentry_nnf_v9_51.st_market_status.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_market_status, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.st_market_status.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.st_market_status.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.st_market_status.fields(buffer, offset, packet, parent)
  end
end

-- System Information Out Message
nse_nsefo_orderentry_nnf_v9_51.system_information_out_message = {}

-- Size: System Information Out Message
nse_nsefo_orderentry_nnf_v9_51.system_information_out_message.size =
  nse_nsefo_orderentry_nnf_v9_51.st_market_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.update_portfolio.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.market_index.size + 
  nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_normal.size + 
  nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_spot.size + 
  nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_auction.size + 
  nse_nsefo_orderentry_nnf_v9_51.competitor_period.size + 
  nse_nsefo_orderentry_nnf_v9_51.solicitor_period.size + 
  nse_nsefo_orderentry_nnf_v9_51.warning_percent.size + 
  nse_nsefo_orderentry_nnf_v9_51.volume_freeze_percent.size + 
  nse_nsefo_orderentry_nnf_v9_51.snap_quote_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.size + 
  nse_nsefo_orderentry_nnf_v9_51.tick_size.size + 
  nse_nsefo_orderentry_nnf_v9_51.maximum_gtc_days.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.size + 
  nse_nsefo_orderentry_nnf_v9_51.disclosed_quantity_percent_allowed.size + 
  nse_nsefo_orderentry_nnf_v9_51.risk_free_interest_rate.size

-- Display: System Information Out Message
nse_nsefo_orderentry_nnf_v9_51.system_information_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Information Out Message
nse_nsefo_orderentry_nnf_v9_51.system_information_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- St Market Status: Struct of 4 fields
  index, st_market_status = nse_nsefo_orderentry_nnf_v9_51.st_market_status.dissect(buffer, index, packet, parent)

  -- St Ex Market Status: Struct of 4 fields
  index, st_ex_market_status = nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.dissect(buffer, index, packet, parent)

  -- St Pl Market Status: Struct of 4 fields
  index, st_pl_market_status = nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.dissect(buffer, index, packet, parent)

  -- Update Portfolio: CHAR
  index, update_portfolio = nse_nsefo_orderentry_nnf_v9_51.update_portfolio.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Market Index: LONG
  index, market_index = nse_nsefo_orderentry_nnf_v9_51.market_index.dissect(buffer, index, packet, parent)

  -- Default Settlement Period Normal: SHORT
  index, default_settlement_period_normal = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_normal.dissect(buffer, index, packet, parent)

  -- Default Settlement Period Spot: SHORT
  index, default_settlement_period_spot = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_spot.dissect(buffer, index, packet, parent)

  -- Default Settlement Period Auction: SHORT
  index, default_settlement_period_auction = nse_nsefo_orderentry_nnf_v9_51.default_settlement_period_auction.dissect(buffer, index, packet, parent)

  -- Competitor Period: SHORT
  index, competitor_period = nse_nsefo_orderentry_nnf_v9_51.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nse_nsefo_orderentry_nnf_v9_51.solicitor_period.dissect(buffer, index, packet, parent)

  -- Warning Percent: SHORT
  index, warning_percent = nse_nsefo_orderentry_nnf_v9_51.warning_percent.dissect(buffer, index, packet, parent)

  -- Volume Freeze Percent: SHORT
  index, volume_freeze_percent = nse_nsefo_orderentry_nnf_v9_51.volume_freeze_percent.dissect(buffer, index, packet, parent)

  -- Snap Quote Time: SHORT
  index, snap_quote_time = nse_nsefo_orderentry_nnf_v9_51.snap_quote_time.dissect(buffer, index, packet, parent)

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnf_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_2.size
  end

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nse_nsefo_orderentry_nnf_v9_51.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nse_nsefo_orderentry_nnf_v9_51.tick_size.dissect(buffer, index, packet, parent)

  -- Maximum Gtc Days: SHORT
  index, maximum_gtc_days = nse_nsefo_orderentry_nnf_v9_51.maximum_gtc_days.dissect(buffer, index, packet, parent)

  -- St Stock Eligible Indicators: Struct of 4 fields
  index, st_stock_eligible_indicators = nse_nsefo_orderentry_nnf_v9_51.st_stock_eligible_indicators.dissect(buffer, index, packet, parent)

  -- Disclosed Quantity Percent Allowed: SHORT
  index, disclosed_quantity_percent_allowed = nse_nsefo_orderentry_nnf_v9_51.disclosed_quantity_percent_allowed.dissect(buffer, index, packet, parent)

  -- Risk Free Interest Rate: LONG
  index, risk_free_interest_rate = nse_nsefo_orderentry_nnf_v9_51.risk_free_interest_rate.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Information Out Message
nse_nsefo_orderentry_nnf_v9_51.system_information_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.system_information_out_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.system_information_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.system_information_out_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.system_information_out_message.fields(buffer, offset, packet, parent)
  end
end

-- Sign Off Request Out Message
nse_nsefo_orderentry_nnf_v9_51.sign_off_request_out_message = {}

-- Size: Sign Off Request Out Message
nse_nsefo_orderentry_nnf_v9_51.sign_off_request_out_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_145.size

-- Display: Sign Off Request Out Message
nse_nsefo_orderentry_nnf_v9_51.sign_off_request_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sign Off Request Out Message
nse_nsefo_orderentry_nnf_v9_51.sign_off_request_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 145: CHAR
  if show.padding then
    index, reserved_145 = nse_nsefo_orderentry_nnf_v9_51.reserved_145.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_145.size
  end

  return index
end

-- Dissect: Sign Off Request Out Message
nse_nsefo_orderentry_nnf_v9_51.sign_off_request_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sign_off_request_out_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.sign_off_request_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.sign_off_request_out_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.sign_off_request_out_message.fields(buffer, offset, packet, parent)
  end
end

-- St Broker Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt = {}

-- Size: St Broker Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.size = 2

-- Parse: St Broker Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.parse = TvbRange.uint

-- Display: St Broker Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Pre Open flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Pre Open"
  end
  -- Is Auction Market flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Auction Market"
  end
  -- Is Spot Market flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "Spot Market"
  end
  -- Is Oddlot Market flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Oddlot Market"
  end
  -- Is Normal Market flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Normal Market"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Broker Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.bits = function(range, value, packet, parent)

  -- Pre Open: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.pre_open, range, value)

  -- Reserved 212: 11 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reserved_212, range, value)

  -- Auction Market: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.auction_market, range, value)

  -- Spot Market: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spot_market, range, value)

  -- Oddlot Market: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.oddlot_market, range, value)

  -- Normal Market: 1 Bit
  parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.normal_market, range, value)
end

-- Dissect: St Broker Eligibility Per Mkt
nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.dissect = function(buffer, offset, packet, parent)
  local size = nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.size
  local range = buffer(offset, size)
  local value = nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.parse(range)
  local display = nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.display(range, value, packet, parent)
  local element = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.st_broker_eligibility_per_mkt, range, display)

  if show.structs then
    nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- Sign On Request Out Message
nse_nsefo_orderentry_nnf_v9_51.sign_on_request_out_message = {}

-- Size: Sign On Request Out Message
nse_nsefo_orderentry_nnf_v9_51.sign_on_request_out_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_8.size + 
  nse_nsefo_orderentry_nnf_v9_51.password.size + 
  nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.size + 
  nse_nsefo_orderentry_nnf_v9_51.new_password.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_password_change_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.version_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.end_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.colour.size + 
  nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.sequence_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_14.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.show_index.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.size + 
  nse_nsefo_orderentry_nnf_v9_51.member_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.clearing_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_16.size + 
  nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.size + 
  nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.size

-- Display: Sign On Request Out Message
nse_nsefo_orderentry_nnf_v9_51.sign_on_request_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sign On Request Out Message
nse_nsefo_orderentry_nnf_v9_51.sign_on_request_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nse_nsefo_orderentry_nnf_v9_51.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_8.size
  end

  -- Password: CHAR
  index, password = nse_nsefo_orderentry_nnf_v9_51.password.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.size
  end

  -- New Password: CHAR
  index, new_password = nse_nsefo_orderentry_nnf_v9_51.new_password.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nse_nsefo_orderentry_nnf_v9_51.trader_name.dissect(buffer, index, packet, parent)

  -- Last Password Change Date: LONG
  index, last_password_change_date = nse_nsefo_orderentry_nnf_v9_51.last_password_change_date.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Branch Id: SHORT
  index, branch_id = nse_nsefo_orderentry_nnf_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Version Number: LONG
  index, version_number = nse_nsefo_orderentry_nnf_v9_51.version_number.dissect(buffer, index, packet, parent)

  -- End Time: LONG
  index, end_time = nse_nsefo_orderentry_nnf_v9_51.end_time.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.size
  end

  -- Colour: CHAR
  index, colour = nse_nsefo_orderentry_nnf_v9_51.colour.dissect(buffer, index, packet, parent)

  -- Third Reserved 1: CHAR
  if show.padding then
    index, third_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.third_reserved_1.size
  end

  -- User Type: SHORT
  index, user_type = nse_nsefo_orderentry_nnf_v9_51.user_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: DOUBLE
  index, sequence_number = nse_nsefo_orderentry_nnf_v9_51.sequence_number.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nse_nsefo_orderentry_nnf_v9_51.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_14.size
  end

  -- Broker Status: CHAR
  index, broker_status = nse_nsefo_orderentry_nnf_v9_51.broker_status.dissect(buffer, index, packet, parent)

  -- Show Index: CHAR
  index, show_index = nse_nsefo_orderentry_nnf_v9_51.show_index.dissect(buffer, index, packet, parent)

  -- St Broker Eligibility Per Mkt: Struct of 6 fields
  index, st_broker_eligibility_per_mkt = nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.dissect(buffer, index, packet, parent)

  -- Member Type: SHORT
  index, member_type = nse_nsefo_orderentry_nnf_v9_51.member_type.dissect(buffer, index, packet, parent)

  -- Clearing Status: CHAR
  index, clearing_status = nse_nsefo_orderentry_nnf_v9_51.clearing_status.dissect(buffer, index, packet, parent)

  -- Broker Name: CHAR
  index, broker_name = nse_nsefo_orderentry_nnf_v9_51.broker_name.dissect(buffer, index, packet, parent)

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nse_nsefo_orderentry_nnf_v9_51.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_16.size
  end

  -- Second Reserved 16: CHAR
  if show.padding then
    index, second_reserved_16 = nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.size
  end

  -- Third Reserved 16: CHAR
  if show.padding then
    index, third_reserved_16 = nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.size
  end

  return index
end

-- Dissect: Sign On Request Out Message
nse_nsefo_orderentry_nnf_v9_51.sign_on_request_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sign_on_request_out_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.sign_on_request_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.sign_on_request_out_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.sign_on_request_out_message.fields(buffer, offset, packet, parent)
  end
end

-- Server Message Payload
nse_nsefo_orderentry_nnf_v9_51.server_message_payload = {}

-- Dispatch: Server Message Payload
nse_nsefo_orderentry_nnf_v9_51.server_message_payload.dispatch = {
  [2301] = nse_nsefo_orderentry_nnf_v9_51.sign_on_request_out_message.dissect,
  [5585] = nse_nsefo_orderentry_nnf_v9_51.sign_on_request_out_message.dissect,
  [2321] = nse_nsefo_orderentry_nnf_v9_51.sign_off_request_out_message.dissect,
  [1601] = nse_nsefo_orderentry_nnf_v9_51.system_information_out_message.dissect,
  [7321] = nse_nsefo_orderentry_nnf_v9_51.system_information_out_message.dissect,
  [2401] = nse_nsefo_orderentry_nnf_v9_51.gateway_router_response_message.dissect,
  [7307] = nse_nsefo_orderentry_nnf_v9_51.update_local_database_header_message.dissect,
  [7308] = nse_nsefo_orderentry_nnf_v9_51.update_local_database_trailer_message.dissect,
  [7304] = nse_nsefo_orderentry_nnf_v9_51.update_local_database_data_message.dissect,
  [7011] = nse_nsefo_orderentry_nnf_v9_51.header_record_message.dissect,
  [7021] = nse_nsefo_orderentry_nnf_v9_51.message_record_message.dissect,
  [7031] = nse_nsefo_orderentry_nnf_v9_51.trailer_record_message.dissect,
  [2073] = nse_nsefo_orderentry_nnf_v9_51.order_confirmation_message.dissect,
  [2074] = nse_nsefo_orderentry_nnf_v9_51.order_modification_confirmation_message.dissect,
  [2012] = nse_nsefo_orderentry_nnf_v9_51.order_response_message.dissect,
  [2042] = nse_nsefo_orderentry_nnf_v9_51.order_response_message.dissect,
  [2072] = nse_nsefo_orderentry_nnf_v9_51.order_response_message.dissect,
  [2170] = nse_nsefo_orderentry_nnf_v9_51.order_response_message.dissect,
  [2231] = nse_nsefo_orderentry_nnf_v9_51.order_response_message.dissect,
  [9002] = nse_nsefo_orderentry_nnf_v9_51.order_response_message.dissect,
  [2008] = nse_nsefo_orderentry_nnf_v9_51.order_response_message.dissect,
  [2009] = nse_nsefo_orderentry_nnf_v9_51.order_response_message.dissect,
  [2076] = nse_nsefo_orderentry_nnf_v9_51.order_response_message.dissect,
  [2124] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2125] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2126] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2127] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2130] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2131] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2132] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2133] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2136] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2154] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2155] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2156] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [9004] = nse_nsefo_orderentry_nnf_v9_51.spread_order_response_message.dissect,
  [2222] = nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.dissect,
  [2212] = nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.dissect,
  [2282] = nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.dissect,
  [2286] = nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.dissect,
  [2287] = nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.dissect,
  [2288] = nse_nsefo_orderentry_nnf_v9_51.trade_confirmation_message.dissect,
  [5731] = nse_nsefo_orderentry_nnf_v9_51.user_order_limit_update_message.dissect,
  [5733] = nse_nsefo_orderentry_nnf_v9_51.dealer_limit_update_message.dissect,
  [5772] = nse_nsefo_orderentry_nnf_v9_51.spread_order_limit_update_message.dissect,
  [5295] = nse_nsefo_orderentry_nnf_v9_51.control_message_to_trader_message.dissect,
  [1833] = nse_nsefo_orderentry_nnf_v9_51.market_statistics_report_message.dissect,
  [11833] = nse_nsefo_orderentry_nnf_v9_51.enhanced_market_statistics_report_message.dissect,
  [1836] = nse_nsefo_orderentry_nnf_v9_51.market_index_report_message.dissect,
  [1837] = nse_nsefo_orderentry_nnf_v9_51.industry_index_report_message.dissect,
  [1838] = nse_nsefo_orderentry_nnf_v9_51.sector_index_report_message.dissect,
  [1862] = nse_nsefo_orderentry_nnf_v9_51.spread_bhavcopy_message.dissect,
  [7732] = nse_nsefo_orderentry_nnf_v9_51.global_indices_message.dissect,
  [7733] = nse_nsefo_orderentry_nnf_v9_51.global_contracts_message.dissect,
  [23009] = nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_response_out_message.dissect,
  [23001] = nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_out_message.dissect,
  [5294] = nse_nsefo_orderentry_nnf_v9_51.contingency_broadcast_message.dissect,
  [5745] = nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_response_message.dissect,
  [5739] = nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_response_message.dissect,
  [5428] = nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_confirm_message.dissect,
  [5483] = nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_approve_message.dissect,
  [5484] = nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_approve_message.dissect,
  [4506] = nse_nsefo_orderentry_nnf_v9_51.giveup_confirmation_message.dissect,
  [4507] = nse_nsefo_orderentry_nnf_v9_51.giveup_confirmation_message.dissect,
  [2075] = nse_nsefo_orderentry_nnf_v9_51.order_cancellation_confirmation_message.dissect,
  [1776] = nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_response_message.dissect,
  [2302] = nse_nsefo_orderentry_nnf_v9_51.error_response_message.dissect,
  [5717] = nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_response_message.dissect,
  [5741] = nse_nsefo_orderentry_nnf_v9_51.reset_user_password_response_message.dissect,
  [2322] = nse_nsefo_orderentry_nnf_v9_51.invalid_message_length_response_message.dissect,
  [5441] = nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.dissect,
  [2223] = nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.dissect,
}

-- Dissect: Server Message Payload
nse_nsefo_orderentry_nnf_v9_51.server_message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nse_nsefo_orderentry_nnf_v9_51.server_message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- Message Header
nse_nsefo_orderentry_nnf_v9_51.message_header = {}

-- Size: Message Header
nse_nsefo_orderentry_nnf_v9_51.message_header.size =
  nse_nsefo_orderentry_nnf_v9_51.transaction_code.size + 
  nse_nsefo_orderentry_nnf_v9_51.log_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.alpha_char.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.error_code.size + 
  nse_nsefo_orderentry_nnf_v9_51.header_timestamp.size + 
  nse_nsefo_orderentry_nnf_v9_51.time_stamp_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.time_stamp_2.size + 
  nse_nsefo_orderentry_nnf_v9_51.message_length.size

-- Display: Message Header
nse_nsefo_orderentry_nnf_v9_51.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nse_nsefo_orderentry_nnf_v9_51.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nse_nsefo_orderentry_nnf_v9_51.transaction_code.dissect(buffer, index, packet, parent)

  -- Log Time: LONG
  index, log_time = nse_nsefo_orderentry_nnf_v9_51.log_time.dissect(buffer, index, packet, parent)

  -- Alpha Char: CHAR
  index, alpha_char = nse_nsefo_orderentry_nnf_v9_51.alpha_char.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nsefo_orderentry_nnf_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nse_nsefo_orderentry_nnf_v9_51.error_code.dissect(buffer, index, packet, parent)

  -- Header Timestamp: LONG LONG
  index, header_timestamp = nse_nsefo_orderentry_nnf_v9_51.header_timestamp.dissect(buffer, index, packet, parent)

  -- Time Stamp 1: CHAR
  index, time_stamp_1 = nse_nsefo_orderentry_nnf_v9_51.time_stamp_1.dissect(buffer, index, packet, parent)

  -- Time Stamp 2: CHAR
  index, time_stamp_2 = nse_nsefo_orderentry_nnf_v9_51.time_stamp_2.dissect(buffer, index, packet, parent)

  -- Message Length: SHORT
  index, message_length = nse_nsefo_orderentry_nnf_v9_51.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nse_nsefo_orderentry_nnf_v9_51.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.message_header, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.message_header.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.message_header.fields(buffer, offset, packet, parent)
  end
end

-- Server Message
nse_nsefo_orderentry_nnf_v9_51.server_message = {}

-- Display: Server Message
nse_nsefo_orderentry_nnf_v9_51.server_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Message
nse_nsefo_orderentry_nnf_v9_51.server_message.fields = function(buffer, offset, packet, parent, size_of_server_message)
  local index = offset

  -- Message Header: Struct of 9 fields
  index, message_header = nse_nsefo_orderentry_nnf_v9_51.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Server Message Payload: Runtime Type with 42 branches
  index = nse_nsefo_orderentry_nnf_v9_51.server_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Server Message
nse_nsefo_orderentry_nnf_v9_51.server_message.dissect = function(buffer, offset, packet, parent, size_of_server_message)
  local index = offset + size_of_server_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.server_message, buffer(offset, 0))
    local decoded, failure = pcall(nse_nsefo_orderentry_nnf_v9_51.server_message.fields, bounded, offset, packet, parent, size_of_server_message)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded, "Server Message does not decode within its "..size_of_server_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Message reads "..(failure - offset).." of its "..size_of_server_message.." bytes")
    end
    parent:set_len(size_of_server_message)
    local display = nse_nsefo_orderentry_nnf_v9_51.server_message.display(buffer, packet, parent)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nse_nsefo_orderentry_nnf_v9_51.server_message.fields, bounded, offset, packet, parent, size_of_server_message)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded, "Server Message does not decode within its "..size_of_server_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Message reads "..(failure - offset).." of its "..size_of_server_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Message
local server_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nse_nsefo_orderentry_nnf_v9_51.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 38, 2):int()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- Server Packet
nse_nsefo_orderentry_nnf_v9_51.server_packet = {}

-- Verify required size of Tcp packet
nse_nsefo_orderentry_nnf_v9_51.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nse_nsefo_orderentry_nnf_v9_51.message_header.size
end

-- Dissect Server Packet
nse_nsefo_orderentry_nnf_v9_51.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Message
  local end_of_payload = buffer:len()

  -- Server Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_message = server_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_message < 40 then
      parent:add_proto_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.message_length_too_small, "Server Message of "..size_of_server_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_message):tvb()
      index = nse_nsefo_orderentry_nnf_v9_51.server_message.dissect(frame, index, packet, parent, size_of_server_message)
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

-- Exchange Portfolio Request Message
nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_request_message = {}

-- Size: Exchange Portfolio Request Message
nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_request_message.size =
  nse_nsefo_orderentry_nnf_v9_51.last_update_dt_time.size

-- Display: Exchange Portfolio Request Message
nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Exchange Portfolio Request Message
nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Update Dt Time: LONG
  index, last_update_dt_time = nse_nsefo_orderentry_nnf_v9_51.last_update_dt_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Exchange Portfolio Request Message
nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.exchange_portfolio_request_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_request_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_request_message.fields(buffer, offset, packet, parent)
  end
end

-- User Address Unlock Request Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_request_message = {}

-- Size: User Address Unlock Request Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_request_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_70.size

-- Display: User Address Unlock Request Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Address Unlock Request Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 70: CHAR
  if show.padding then
    index, reserved_70 = nse_nsefo_orderentry_nnf_v9_51.reserved_70.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_70.size
  end

  return index
end

-- Dissect: User Address Unlock Request Message
nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_address_unlock_request_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_request_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_request_message.fields(buffer, offset, packet, parent)
  end
end

-- User Trade Modify Cancel Status Change Request Message
nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_request_message = {}

-- Size: User Trade Modify Cancel Status Change Request Message
nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_request_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_7.size

-- Display: User Trade Modify Cancel Status Change Request Message
nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Trade Modify Cancel Status Change Request Message
nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Trd Mod Cxl Bit: CHAR
  index, trd_mod_cxl_bit = nse_nsefo_orderentry_nnf_v9_51.trd_mod_cxl_bit.dissect(buffer, index, packet, parent)

  -- Reserved 7: CHAR
  if show.padding then
    index, reserved_7 = nse_nsefo_orderentry_nnf_v9_51.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_7.size
  end

  return index
end

-- Dissect: User Trade Modify Cancel Status Change Request Message
nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_trade_modify_cancel_status_change_request_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_request_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_request_message.fields(buffer, offset, packet, parent)
  end
end

-- Collateral User Status Change Request Message
nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_request_message = {}

-- Size: Collateral User Status Change Request Message
nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_request_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.col_user_bit.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_7.size

-- Display: Collateral User Status Change Request Message
nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Collateral User Status Change Request Message
nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Col User Bit: CHAR
  index, col_user_bit = nse_nsefo_orderentry_nnf_v9_51.col_user_bit.dissect(buffer, index, packet, parent)

  -- Reserved 7: CHAR
  if show.padding then
    index, reserved_7 = nse_nsefo_orderentry_nnf_v9_51.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_7.size
  end

  return index
end

-- Dissect: Collateral User Status Change Request Message
nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.collateral_user_status_change_request_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_request_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_request_message.fields(buffer, offset, packet, parent)
  end
end

-- Reset User Password Message
nse_nsefo_orderentry_nnf_v9_51.reset_user_password_message = {}

-- Size: Reset User Password Message
nse_nsefo_orderentry_nnf_v9_51.reset_user_password_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_14.size

-- Display: Reset User Password Message
nse_nsefo_orderentry_nnf_v9_51.reset_user_password_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reset User Password Message
nse_nsefo_orderentry_nnf_v9_51.reset_user_password_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nse_nsefo_orderentry_nnf_v9_51.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_14.size
  end

  return index
end

-- Dissect: Reset User Password Message
nse_nsefo_orderentry_nnf_v9_51.reset_user_password_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.reset_user_password_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.reset_user_password_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.reset_user_password_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.reset_user_password_message.fields(buffer, offset, packet, parent)
  end
end

-- Normal Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.normal_order_limit_update_message = {}

-- Size: Normal Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.normal_order_limit_update_message.size =
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.order_qty_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.order_val_limit.size

-- Display: Normal Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.normal_order_limit_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Normal Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.normal_order_limit_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Order Qty Limit: DOUBLE
  index, order_qty_limit = nse_nsefo_orderentry_nnf_v9_51.order_qty_limit.dissect(buffer, index, packet, parent)

  -- Order Val Limit: DOUBLE
  index, order_val_limit = nse_nsefo_orderentry_nnf_v9_51.order_val_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Normal Order Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.normal_order_limit_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.normal_order_limit_update_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.normal_order_limit_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.normal_order_limit_update_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.normal_order_limit_update_message.fields(buffer, offset, packet, parent)
  end
end

-- User Limits
nse_nsefo_orderentry_nnf_v9_51.user_limits = {}

-- Size: User Limits
nse_nsefo_orderentry_nnf_v9_51.user_limits.size =
  nse_nsefo_orderentry_nnf_v9_51.reserved_32.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_16.size

-- Display: User Limits
nse_nsefo_orderentry_nnf_v9_51.user_limits.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Limits
nse_nsefo_orderentry_nnf_v9_51.user_limits.fields = function(buffer, offset, packet, parent, user_limits_index)
  local index = offset

  -- Implicit User Limits Index
  if user_limits_index ~= nil and show.indexes then
    local iteration = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_limits_index, user_limits_index)
    iteration:set_generated()
  end

  -- Reserved 32: CHAR
  if show.padding then
    index, reserved_32 = nse_nsefo_orderentry_nnf_v9_51.reserved_32.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_32.size
  end

  -- User Order Buy Value Limit: DOUBLE
  index, user_order_buy_value_limit = nse_nsefo_orderentry_nnf_v9_51.user_order_buy_value_limit.dissect(buffer, index, packet, parent)

  -- User Order Sell Value Limit: DOUBLE
  index, user_order_sell_value_limit = nse_nsefo_orderentry_nnf_v9_51.user_order_sell_value_limit.dissect(buffer, index, packet, parent)

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nse_nsefo_orderentry_nnf_v9_51.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_16.size
  end

  return index
end

-- Dissect: User Limits
nse_nsefo_orderentry_nnf_v9_51.user_limits.dissect = function(buffer, offset, packet, parent, user_limits_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_limits, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.user_limits.fields(buffer, offset, packet, parent, user_limits_index)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.user_limits.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.user_limits.fields(buffer, offset, packet, parent, user_limits_index)
  end
end

-- User Order Value Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.user_order_value_limit_update_message = {}

-- Size: User Order Value Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.user_order_value_limit_update_message.size =
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_26.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_2.size + 
  2 * nse_nsefo_orderentry_nnf_v9_51.user_limits.size

-- Display: User Order Value Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.user_order_value_limit_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Order Value Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.user_order_value_limit_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Branch Id: SHORT
  index, branch_id = nse_nsefo_orderentry_nnf_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Reserved 26: CHAR
  if show.padding then
    index, reserved_26 = nse_nsefo_orderentry_nnf_v9_51.reserved_26.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_26.size
  end

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: CHAR
  if show.padding then
    index, reserved_2 = nse_nsefo_orderentry_nnf_v9_51.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_2.size
  end

  -- Array Of: User Limits
  for user_limits_index = 1, 2 do
    index, user_limits = nse_nsefo_orderentry_nnf_v9_51.user_limits.dissect(buffer, index, packet, parent, user_limits_index)
  end

  return index
end

-- Dissect: User Order Value Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.user_order_value_limit_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.user_order_value_limit_update_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.user_order_value_limit_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.user_order_value_limit_update_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.user_order_value_limit_update_message.fields(buffer, offset, packet, parent)
  end
end

-- Branch Order Value Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_message = {}

-- Size: Branch Order Value Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_message.size =
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_25.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_id.size + 
  2 * nse_nsefo_orderentry_nnf_v9_51.branch_limits.size

-- Display: Branch Order Value Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Branch Order Value Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 25: CHAR
  if show.padding then
    index, reserved_25 = nse_nsefo_orderentry_nnf_v9_51.reserved_25.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_25.size
  end

  -- Branch Id: SHORT
  index, branch_id = nse_nsefo_orderentry_nnf_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Array Of: Branch Limits
  for branch_limits_index = 1, 2 do
    index, branch_limits = nse_nsefo_orderentry_nnf_v9_51.branch_limits.dissect(buffer, index, packet, parent, branch_limits_index)
  end

  return index
end

-- Dissect: Branch Order Value Limit Update Message
nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.branch_order_value_limit_update_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_message.fields(buffer, offset, packet, parent)
  end
end

-- Box Sign Off Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_off_message = {}

-- Size: Box Sign Off Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_off_message.size =
  nse_nsefo_orderentry_nnf_v9_51.box_id.size

-- Display: Box Sign Off Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_off_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Box Sign Off Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_off_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nsefo_orderentry_nnf_v9_51.box_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Box Sign Off Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_off_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.box_sign_off_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.box_sign_off_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.box_sign_off_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.box_sign_off_message.fields(buffer, offset, packet, parent)
  end
end

-- Heartbeat Message
nse_nsefo_orderentry_nnf_v9_51.heartbeat_message = {}

-- Display: Heartbeat Message
nse_nsefo_orderentry_nnf_v9_51.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
nse_nsefo_orderentry_nnf_v9_51.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = nse_nsefo_orderentry_nnf_v9_51.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- Box Sign On Request In Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_in_message = {}

-- Size: Box Sign On Request In Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_in_message.size =
  nse_nsefo_orderentry_nnf_v9_51.box_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_5.size + 
  nse_nsefo_orderentry_nnf_v9_51.session_key.size

-- Display: Box Sign On Request In Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Box Sign On Request In Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nsefo_orderentry_nnf_v9_51.box_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 5: CHAR
  if show.padding then
    index, reserved_5 = nse_nsefo_orderentry_nnf_v9_51.reserved_5.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_5.size
  end

  -- Session Key: CHAR
  index, session_key = nse_nsefo_orderentry_nnf_v9_51.session_key.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Box Sign On Request In Message
nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.box_sign_on_request_in_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_in_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_in_message.fields(buffer, offset, packet, parent)
  end
end

-- Secure Box Registration Request In Message
nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_request_in_message = {}

-- Size: Secure Box Registration Request In Message
nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_request_in_message.size =
  nse_nsefo_orderentry_nnf_v9_51.box_id.size

-- Display: Secure Box Registration Request In Message
nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_request_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Secure Box Registration Request In Message
nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_request_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nsefo_orderentry_nnf_v9_51.box_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Secure Box Registration Request In Message
nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_request_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.secure_box_registration_request_in_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_request_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_request_in_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_request_in_message.fields(buffer, offset, packet, parent)
  end
end

-- Spread Order Entry Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message = {}

-- Size: Spread Order Entry Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.size =
  nse_nsefo_orderentry_nnf_v9_51.spread_order_body.size

-- Display: Spread Order Entry Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Spread Order Entry Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Spread Order Body: Struct of 54 fields
  index, spread_order_body = nse_nsefo_orderentry_nnf_v9_51.spread_order_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Spread Order Entry Message
nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.spread_order_entry_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.fields(buffer, offset, packet, parent)
  end
end

-- Price Modification Message
nse_nsefo_orderentry_nnf_v9_51.price_modification_message = {}

-- Size: Price Modification Message
nse_nsefo_orderentry_nnf_v9_51.price_modification_message.size =
  nse_nsefo_orderentry_nnf_v9_51.token_no.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.order_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.buy_sell.size + 
  nse_nsefo_orderentry_nnf_v9_51.price.size + 
  nse_nsefo_orderentry_nnf_v9_51.volume.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_modified.size + 
  nse_nsefo_orderentry_nnf_v9_51.reference.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_24.size

-- Display: Price Modification Message
nse_nsefo_orderentry_nnf_v9_51.price_modification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Modification Message
nse_nsefo_orderentry_nnf_v9_51.price_modification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token No: LONG
  index, token_no = nse_nsefo_orderentry_nnf_v9_51.token_no.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nsefo_orderentry_nnf_v9_51.trader_id.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nse_nsefo_orderentry_nnf_v9_51.order_number.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nse_nsefo_orderentry_nnf_v9_51.buy_sell.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nsefo_orderentry_nnf_v9_51.price.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nse_nsefo_orderentry_nnf_v9_51.volume.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nse_nsefo_orderentry_nnf_v9_51.last_modified.dissect(buffer, index, packet, parent)

  -- Reference: CHAR
  index, reference = nse_nsefo_orderentry_nnf_v9_51.reference.dissect(buffer, index, packet, parent)

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nse_nsefo_orderentry_nnf_v9_51.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nse_nsefo_orderentry_nnf_v9_51.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_24.size
  end

  return index
end

-- Dissect: Price Modification Message
nse_nsefo_orderentry_nnf_v9_51.price_modification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.price_modification_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.price_modification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.price_modification_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.price_modification_message.fields(buffer, offset, packet, parent)
  end
end

-- Kill Switch Request Message
nse_nsefo_orderentry_nnf_v9_51.kill_switch_request_message = {}

-- Size: Kill Switch Request Message
nse_nsefo_orderentry_nnf_v9_51.kill_switch_request_message.size =
  nse_nsefo_orderentry_nnf_v9_51.order_entry_body.size

-- Display: Kill Switch Request Message
nse_nsefo_orderentry_nnf_v9_51.kill_switch_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Kill Switch Request Message
nse_nsefo_orderentry_nnf_v9_51.kill_switch_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Entry Body: Struct of 52 fields
  index, order_entry_body = nse_nsefo_orderentry_nnf_v9_51.order_entry_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Kill Switch Request Message
nse_nsefo_orderentry_nnf_v9_51.kill_switch_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.kill_switch_request_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.kill_switch_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.kill_switch_request_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.kill_switch_request_message.fields(buffer, offset, packet, parent)
  end
end

-- Order Cancellation Request Message
nse_nsefo_orderentry_nnf_v9_51.order_cancellation_request_message = {}

-- Size: Order Cancellation Request Message
nse_nsefo_orderentry_nnf_v9_51.order_cancellation_request_message.size =
  nse_nsefo_orderentry_nnf_v9_51.order_entry_body.size

-- Display: Order Cancellation Request Message
nse_nsefo_orderentry_nnf_v9_51.order_cancellation_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancellation Request Message
nse_nsefo_orderentry_nnf_v9_51.order_cancellation_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Entry Body: Struct of 52 fields
  index, order_entry_body = nse_nsefo_orderentry_nnf_v9_51.order_entry_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancellation Request Message
nse_nsefo_orderentry_nnf_v9_51.order_cancellation_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_cancellation_request_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.order_cancellation_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.order_cancellation_request_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.order_cancellation_request_message.fields(buffer, offset, packet, parent)
  end
end

-- Order Modification Request Message
nse_nsefo_orderentry_nnf_v9_51.order_modification_request_message = {}

-- Size: Order Modification Request Message
nse_nsefo_orderentry_nnf_v9_51.order_modification_request_message.size =
  nse_nsefo_orderentry_nnf_v9_51.order_entry_body.size

-- Display: Order Modification Request Message
nse_nsefo_orderentry_nnf_v9_51.order_modification_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Modification Request Message
nse_nsefo_orderentry_nnf_v9_51.order_modification_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Entry Body: Struct of 52 fields
  index, order_entry_body = nse_nsefo_orderentry_nnf_v9_51.order_entry_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Modification Request Message
nse_nsefo_orderentry_nnf_v9_51.order_modification_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_modification_request_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.order_modification_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.order_modification_request_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.order_modification_request_message.fields(buffer, offset, packet, parent)
  end
end

-- Order Entry Request Message
nse_nsefo_orderentry_nnf_v9_51.order_entry_request_message = {}

-- Size: Order Entry Request Message
nse_nsefo_orderentry_nnf_v9_51.order_entry_request_message.size =
  nse_nsefo_orderentry_nnf_v9_51.order_entry_body.size

-- Display: Order Entry Request Message
nse_nsefo_orderentry_nnf_v9_51.order_entry_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry Request Message
nse_nsefo_orderentry_nnf_v9_51.order_entry_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Order Entry Body: Struct of 52 fields
  index, order_entry_body = nse_nsefo_orderentry_nnf_v9_51.order_entry_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Entry Request Message
nse_nsefo_orderentry_nnf_v9_51.order_entry_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.order_entry_request_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.order_entry_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.order_entry_request_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.order_entry_request_message.fields(buffer, offset, packet, parent)
  end
end

-- Download Request Message
nse_nsefo_orderentry_nnf_v9_51.download_request_message = {}

-- Size: Download Request Message
nse_nsefo_orderentry_nnf_v9_51.download_request_message.size =
  nse_nsefo_orderentry_nnf_v9_51.sequence_number.size

-- Display: Download Request Message
nse_nsefo_orderentry_nnf_v9_51.download_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Download Request Message
nse_nsefo_orderentry_nnf_v9_51.download_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: DOUBLE
  index, sequence_number = nse_nsefo_orderentry_nnf_v9_51.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Download Request Message
nse_nsefo_orderentry_nnf_v9_51.download_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.download_request_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.download_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.download_request_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.download_request_message.fields(buffer, offset, packet, parent)
  end
end

-- Update Local Database In Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_in_message = {}

-- Size: Update Local Database In Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_in_message.size =
  nse_nsefo_orderentry_nnf_v9_51.last_update_security_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_update_participant_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_update_instrument_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_update_index_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.request_for_open_orders.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_market_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.size

-- Display: Update Local Database In Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database In Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Update Security Time: LONG
  index, last_update_security_time = nse_nsefo_orderentry_nnf_v9_51.last_update_security_time.dissect(buffer, index, packet, parent)

  -- Last Update Participant Time: LONG
  index, last_update_participant_time = nse_nsefo_orderentry_nnf_v9_51.last_update_participant_time.dissect(buffer, index, packet, parent)

  -- Last Update Instrument Time: LONG
  index, last_update_instrument_time = nse_nsefo_orderentry_nnf_v9_51.last_update_instrument_time.dissect(buffer, index, packet, parent)

  -- Last Update Index Time: LONG
  index, last_update_index_time = nse_nsefo_orderentry_nnf_v9_51.last_update_index_time.dissect(buffer, index, packet, parent)

  -- Request For Open Orders: CHAR
  index, request_for_open_orders = nse_nsefo_orderentry_nnf_v9_51.request_for_open_orders.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- St Market Status: Struct of 4 fields
  index, st_market_status = nse_nsefo_orderentry_nnf_v9_51.st_market_status.dissect(buffer, index, packet, parent)

  -- St Ex Market Status: Struct of 4 fields
  index, st_ex_market_status = nse_nsefo_orderentry_nnf_v9_51.st_ex_market_status.dissect(buffer, index, packet, parent)

  -- St Pl Market Status: Struct of 4 fields
  index, st_pl_market_status = nse_nsefo_orderentry_nnf_v9_51.st_pl_market_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Update Local Database In Message
nse_nsefo_orderentry_nnf_v9_51.update_local_database_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.update_local_database_in_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.update_local_database_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.update_local_database_in_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.update_local_database_in_message.fields(buffer, offset, packet, parent)
  end
end

-- Sign Off Request In Message
nse_nsefo_orderentry_nnf_v9_51.sign_off_request_in_message = {}

-- Display: Sign Off Request In Message
nse_nsefo_orderentry_nnf_v9_51.sign_off_request_in_message.display = function(packet, parent, length)
  return "Sign Off Request In Message"
end


-- Dissect: Sign Off Request In Message
nse_nsefo_orderentry_nnf_v9_51.sign_off_request_in_message.dissect = function(buffer, offset, packet, parent)
  local display = nse_nsefo_orderentry_nnf_v9_51.sign_off_request_in_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- Gateway Router Request Message
nse_nsefo_orderentry_nnf_v9_51.gateway_router_request_message = {}

-- Size: Gateway Router Request Message
nse_nsefo_orderentry_nnf_v9_51.gateway_router_request_message.size =
  nse_nsefo_orderentry_nnf_v9_51.box_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.filler.size

-- Display: Gateway Router Request Message
nse_nsefo_orderentry_nnf_v9_51.gateway_router_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gateway Router Request Message
nse_nsefo_orderentry_nnf_v9_51.gateway_router_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nsefo_orderentry_nnf_v9_51.box_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nse_nsefo_orderentry_nnf_v9_51.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.filler.size
  end

  return index
end

-- Dissect: Gateway Router Request Message
nse_nsefo_orderentry_nnf_v9_51.gateway_router_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.gateway_router_request_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.gateway_router_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.gateway_router_request_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.gateway_router_request_message.fields(buffer, offset, packet, parent)
  end
end

-- System Information In Message
nse_nsefo_orderentry_nnf_v9_51.system_information_in_message = {}

-- Size: System Information In Message
nse_nsefo_orderentry_nnf_v9_51.system_information_in_message.size =
  nse_nsefo_orderentry_nnf_v9_51.last_update_portfolio_t_ime.size

-- Display: System Information In Message
nse_nsefo_orderentry_nnf_v9_51.system_information_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Information In Message
nse_nsefo_orderentry_nnf_v9_51.system_information_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Update Portfolio T Ime: LONG
  index, last_update_portfolio_t_ime = nse_nsefo_orderentry_nnf_v9_51.last_update_portfolio_t_ime.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Information In Message
nse_nsefo_orderentry_nnf_v9_51.system_information_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.system_information_in_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.system_information_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.system_information_in_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.system_information_in_message.fields(buffer, offset, packet, parent)
  end
end

-- Sign On Request In Message
nse_nsefo_orderentry_nnf_v9_51.sign_on_request_in_message = {}

-- Size: Sign On Request In Message
nse_nsefo_orderentry_nnf_v9_51.sign_on_request_in_message.size =
  nse_nsefo_orderentry_nnf_v9_51.user_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_8.size + 
  nse_nsefo_orderentry_nnf_v9_51.password.size + 
  nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.size + 
  nse_nsefo_orderentry_nnf_v9_51.new_password.size + 
  nse_nsefo_orderentry_nnf_v9_51.trader_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.last_password_change_date.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.branch_id.size + 
  nse_nsefo_orderentry_nnf_v9_51.version_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.batch_2_start_time.size + 
  nse_nsefo_orderentry_nnf_v9_51.host_switch_context.size + 
  nse_nsefo_orderentry_nnf_v9_51.colour.size + 
  nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.size + 
  nse_nsefo_orderentry_nnf_v9_51.user_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.sequence_number.size + 
  nse_nsefo_orderentry_nnf_v9_51.ws_class_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.show_index.size + 
  nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.size + 
  nse_nsefo_orderentry_nnf_v9_51.member_type.size + 
  nse_nsefo_orderentry_nnf_v9_51.clearing_status.size + 
  nse_nsefo_orderentry_nnf_v9_51.broker_name.size + 
  nse_nsefo_orderentry_nnf_v9_51.reserved_16.size + 
  nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.size + 
  nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.size

-- Display: Sign On Request In Message
nse_nsefo_orderentry_nnf_v9_51.sign_on_request_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sign On Request In Message
nse_nsefo_orderentry_nnf_v9_51.sign_on_request_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nsefo_orderentry_nnf_v9_51.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nse_nsefo_orderentry_nnf_v9_51.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_8.size
  end

  -- Password: CHAR
  index, password = nse_nsefo_orderentry_nnf_v9_51.password.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.second_reserved_8.size
  end

  -- New Password: CHAR
  index, new_password = nse_nsefo_orderentry_nnf_v9_51.new_password.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nse_nsefo_orderentry_nnf_v9_51.trader_name.dissect(buffer, index, packet, parent)

  -- Last Password Change Date: LONG
  index, last_password_change_date = nse_nsefo_orderentry_nnf_v9_51.last_password_change_date.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nsefo_orderentry_nnf_v9_51.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nsefo_orderentry_nnf_v9_51.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_1.size
  end

  -- Branch Id: SHORT
  index, branch_id = nse_nsefo_orderentry_nnf_v9_51.branch_id.dissect(buffer, index, packet, parent)

  -- Version Number: LONG
  index, version_number = nse_nsefo_orderentry_nnf_v9_51.version_number.dissect(buffer, index, packet, parent)

  -- Batch 2 Start Time: LONG
  index, batch_2_start_time = nse_nsefo_orderentry_nnf_v9_51.batch_2_start_time.dissect(buffer, index, packet, parent)

  -- Host Switch Context: CHAR
  index, host_switch_context = nse_nsefo_orderentry_nnf_v9_51.host_switch_context.dissect(buffer, index, packet, parent)

  -- Colour: CHAR
  index, colour = nse_nsefo_orderentry_nnf_v9_51.colour.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.second_reserved_1.size
  end

  -- User Type: SHORT
  index, user_type = nse_nsefo_orderentry_nnf_v9_51.user_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: DOUBLE
  index, sequence_number = nse_nsefo_orderentry_nnf_v9_51.sequence_number.dissect(buffer, index, packet, parent)

  -- Ws Class Name: CHAR
  index, ws_class_name = nse_nsefo_orderentry_nnf_v9_51.ws_class_name.dissect(buffer, index, packet, parent)

  -- Broker Status: CHAR
  index, broker_status = nse_nsefo_orderentry_nnf_v9_51.broker_status.dissect(buffer, index, packet, parent)

  -- Show Index: CHAR
  index, show_index = nse_nsefo_orderentry_nnf_v9_51.show_index.dissect(buffer, index, packet, parent)

  -- St Broker Eligibility Per Mkt: Struct of 6 fields
  index, st_broker_eligibility_per_mkt = nse_nsefo_orderentry_nnf_v9_51.st_broker_eligibility_per_mkt.dissect(buffer, index, packet, parent)

  -- Member Type: SHORT
  index, member_type = nse_nsefo_orderentry_nnf_v9_51.member_type.dissect(buffer, index, packet, parent)

  -- Clearing Status: CHAR
  index, clearing_status = nse_nsefo_orderentry_nnf_v9_51.clearing_status.dissect(buffer, index, packet, parent)

  -- Broker Name: CHAR
  index, broker_name = nse_nsefo_orderentry_nnf_v9_51.broker_name.dissect(buffer, index, packet, parent)

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nse_nsefo_orderentry_nnf_v9_51.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.reserved_16.size
  end

  -- Second Reserved 16: CHAR
  if show.padding then
    index, second_reserved_16 = nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.second_reserved_16.size
  end

  -- Third Reserved 16: CHAR
  if show.padding then
    index, third_reserved_16 = nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nsefo_orderentry_nnf_v9_51.third_reserved_16.size
  end

  return index
end

-- Dissect: Sign On Request In Message
nse_nsefo_orderentry_nnf_v9_51.sign_on_request_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.sign_on_request_in_message, buffer(offset, 0))
    local index = nse_nsefo_orderentry_nnf_v9_51.sign_on_request_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    parent:set_len(length)
    local display = nse_nsefo_orderentry_nnf_v9_51.sign_on_request_in_message.display(packet, parent, length)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nsefo_orderentry_nnf_v9_51.sign_on_request_in_message.fields(buffer, offset, packet, parent)
  end
end

-- Client Message Payload
nse_nsefo_orderentry_nnf_v9_51.client_message_payload = {}

-- Dispatch: Client Message Payload
nse_nsefo_orderentry_nnf_v9_51.client_message_payload.dispatch = {
  [2300] = nse_nsefo_orderentry_nnf_v9_51.sign_on_request_in_message.dissect,
  [5584] = nse_nsefo_orderentry_nnf_v9_51.sign_on_request_in_message.dissect,
  [1600] = nse_nsefo_orderentry_nnf_v9_51.system_information_in_message.dissect,
  [2400] = nse_nsefo_orderentry_nnf_v9_51.gateway_router_request_message.dissect,
  [2320] = nse_nsefo_orderentry_nnf_v9_51.sign_off_request_in_message.dissect,
  [7300] = nse_nsefo_orderentry_nnf_v9_51.update_local_database_in_message.dissect,
  [7000] = nse_nsefo_orderentry_nnf_v9_51.download_request_message.dissect,
  [2000] = nse_nsefo_orderentry_nnf_v9_51.order_entry_request_message.dissect,
  [2040] = nse_nsefo_orderentry_nnf_v9_51.order_modification_request_message.dissect,
  [2070] = nse_nsefo_orderentry_nnf_v9_51.order_cancellation_request_message.dissect,
  [2062] = nse_nsefo_orderentry_nnf_v9_51.kill_switch_request_message.dissect,
  [2013] = nse_nsefo_orderentry_nnf_v9_51.price_modification_message.dissect,
  [20406] = nse_nsefo_orderentry_nnf_v9_51.price_modification_message.dissect,
  [5445] = nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.dissect,
  [5440] = nse_nsefo_orderentry_nnf_v9_51.trade_inquiry_message.dissect,
  [2100] = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect,
  [2102] = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect,
  [2104] = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect,
  [2106] = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect,
  [2118] = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect,
  [20408] = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect,
  [20410] = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect,
  [20412] = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect,
  [20414] = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect,
  [20416] = nse_nsefo_orderentry_nnf_v9_51.spread_order_entry_message.dissect,
  [23008] = nse_nsefo_orderentry_nnf_v9_51.secure_box_registration_request_in_message.dissect,
  [23000] = nse_nsefo_orderentry_nnf_v9_51.box_sign_on_request_in_message.dissect,
  [23506] = nse_nsefo_orderentry_nnf_v9_51.heartbeat_message.dissect,
  [20322] = nse_nsefo_orderentry_nnf_v9_51.box_sign_off_message.dissect,
  [5716] = nse_nsefo_orderentry_nnf_v9_51.branch_order_value_limit_update_message.dissect,
  [5730] = nse_nsefo_orderentry_nnf_v9_51.user_order_value_limit_update_message.dissect,
  [5732] = nse_nsefo_orderentry_nnf_v9_51.normal_order_limit_update_message.dissect,
  [5771] = nse_nsefo_orderentry_nnf_v9_51.normal_order_limit_update_message.dissect,
  [5740] = nse_nsefo_orderentry_nnf_v9_51.reset_user_password_message.dissect,
  [5744] = nse_nsefo_orderentry_nnf_v9_51.collateral_user_status_change_request_message.dissect,
  [5738] = nse_nsefo_orderentry_nnf_v9_51.user_trade_modify_cancel_status_change_request_message.dissect,
  [5427] = nse_nsefo_orderentry_nnf_v9_51.user_address_unlock_request_message.dissect,
  [1775] = nse_nsefo_orderentry_nnf_v9_51.exchange_portfolio_request_message.dissect,
}

-- Dissect: Client Message Payload
nse_nsefo_orderentry_nnf_v9_51.client_message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nse_nsefo_orderentry_nnf_v9_51.client_message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- Client Message
nse_nsefo_orderentry_nnf_v9_51.client_message = {}

-- Display: Client Message
nse_nsefo_orderentry_nnf_v9_51.client_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Message
nse_nsefo_orderentry_nnf_v9_51.client_message.fields = function(buffer, offset, packet, parent, size_of_client_message)
  local index = offset

  -- Message Header: Struct of 9 fields
  index, message_header = nse_nsefo_orderentry_nnf_v9_51.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Client Message Payload: Runtime Type with 25 branches
  index = nse_nsefo_orderentry_nnf_v9_51.client_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Client Message
nse_nsefo_orderentry_nnf_v9_51.client_message.dissect = function(buffer, offset, packet, parent, size_of_client_message)
  local index = offset + size_of_client_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51.fields.client_message, buffer(offset, 0))
    local decoded, failure = pcall(nse_nsefo_orderentry_nnf_v9_51.client_message.fields, bounded, offset, packet, parent, size_of_client_message)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded, "Client Message does not decode within its "..size_of_client_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Message reads "..(failure - offset).." of its "..size_of_client_message.." bytes")
    end
    parent:set_len(size_of_client_message)
    local display = nse_nsefo_orderentry_nnf_v9_51.client_message.display(buffer, packet, parent)
    parent:append_text(display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nse_nsefo_orderentry_nnf_v9_51.client_message.fields, bounded, offset, packet, parent, size_of_client_message)
    if not decoded then
      undecoded(failure, parent, omi_nse_nsefo_orderentry_nnf_v9_51.experts.undecoded, "Client Message does not decode within its "..size_of_client_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Message reads "..(failure - offset).." of its "..size_of_client_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Message
local client_message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nse_nsefo_orderentry_nnf_v9_51.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 38, 2):int()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- Client Packet
nse_nsefo_orderentry_nnf_v9_51.client_packet = {}

-- Verify required size of Tcp packet
nse_nsefo_orderentry_nnf_v9_51.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nse_nsefo_orderentry_nnf_v9_51.message_header.size
end

-- Dissect Client Packet
nse_nsefo_orderentry_nnf_v9_51.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Message
  local end_of_payload = buffer:len()

  -- Client Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_message = client_message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_message < 40 then
      parent:add_proto_expert_info(omi_nse_nsefo_orderentry_nnf_v9_51.experts.message_length_too_small, "Client Message of "..size_of_client_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_message):tvb()
      index = nse_nsefo_orderentry_nnf_v9_51.client_message.dissect(frame, index, packet, parent, size_of_client_message)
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
function omi_nse_nsefo_orderentry_nnf_v9_51.init()
end

-- Connection roles for Nse NseFo OrderEntry Nnf 9.51: Client is the initiator, Server is the acceptor
-- Initiator endpoint of each conversation, recorded from its first frame
local initiators = {}

-- Conversations whose first frame proved to be the acceptor's: the heuristic swaps the sides
local swapped = {}

-- Endpoint key of an address and port
local function endpoint(address, port)
  return tostring(address)..":"..tostring(port)
end


-- Conversation key, the same in both directions
local function conversation(packet)
  local source = endpoint(packet.src, packet.src_port)
  local destination = endpoint(packet.dst, packet.dst_port)

  if source < destination then
    return source.." "..destination
  end

  return destination.." "..source
end


-- Connection role of the frame's sender
nse_nsefo_orderentry_nnf_v9_51.role = function(packet, buffer)
  if omi_nse_nsefo_orderentry_nnf_v9_51.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nse_nsefo_orderentry_nnf_v9_51.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nse_nsefo_orderentry_nnf_v9_51.prefs.acceptor_port

  if acceptor_port ~= 0 and packet.dst_port == acceptor_port then
    return "initiator"
  end

  if acceptor_port ~= 0 and packet.src_port == acceptor_port then
    return "acceptor"
  end

  local key = conversation(packet)
  local sender = endpoint(packet.src, packet.src_port)

  if initiators[key] == nil then
    initiators[key] = sender

    -- A first frame only the acceptor's messages match: the acceptor spoke first
    if buffer ~= nil and not nse_nsefo_orderentry_nnf_v9_51.client_packet.fingerprint(buffer) and nse_nsefo_orderentry_nnf_v9_51.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nse_nsefo_orderentry_nnf_v9_51.prefs.swap_sides then
    sender_initiated = not sender_initiated
  end

  if swapped[key] then
    sender_initiated = not sender_initiated
  end

  if sender_initiated then
    return "initiator"
  end

  return "acceptor"
end


-- Swap the resolved sides of the frame's conversation
nse_nsefo_orderentry_nnf_v9_51.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nse NseFo OrderEntry Nnf 9.51
function omi_nse_nsefo_orderentry_nnf_v9_51.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nse_nsefo_orderentry_nnf_v9_51.name

  local role = nse_nsefo_orderentry_nnf_v9_51.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51, buffer(), omi_nse_nsefo_orderentry_nnf_v9_51.description, "("..buffer:len().." Bytes)")
    return nse_nsefo_orderentry_nnf_v9_51.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = parent:add(omi_nse_nsefo_orderentry_nnf_v9_51, buffer(), omi_nse_nsefo_orderentry_nnf_v9_51.description, "("..buffer:len().." Bytes)")
  return nse_nsefo_orderentry_nnf_v9_51.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nse_nsefo_orderentry_nnf_v9_51.client_packet.fingerprint = function(buffer)
  if buffer:len() < 2 then
    return false
  end

  local transaction_code = buffer(0, 2):int()

  -- Sign On Request In Message
  if transaction_code == 2300 then
    return true
  end

  -- Sign On Request In Message
  if transaction_code == 5584 then
    return true
  end

  -- System Information In Message
  if transaction_code == 1600 then
    return true
  end

  -- Gateway Router Request Message
  if transaction_code == 2400 then
    return true
  end

  -- Sign Off Request In Message
  if transaction_code == 2320 then
    return true
  end

  -- Update Local Database In Message
  if transaction_code == 7300 then
    return true
  end

  -- Download Request Message
  if transaction_code == 7000 then
    return true
  end

  -- Order Entry Request Message
  if transaction_code == 2000 then
    return true
  end

  -- Order Modification Request Message
  if transaction_code == 2040 then
    return true
  end

  -- Order Cancellation Request Message
  if transaction_code == 2070 then
    return true
  end

  -- Kill Switch Request Message
  if transaction_code == 2062 then
    return true
  end

  -- Price Modification Message
  if transaction_code == 2013 then
    return true
  end

  -- Price Modification Message
  if transaction_code == 20406 then
    return true
  end

  -- Trade Inquiry Message
  if transaction_code == 5445 then
    return true
  end

  -- Trade Inquiry Message
  if transaction_code == 5440 then
    return true
  end

  -- Spread Order Entry Message
  if transaction_code == 2100 then
    return true
  end

  -- Spread Order Entry Message
  if transaction_code == 2102 then
    return true
  end

  -- Spread Order Entry Message
  if transaction_code == 2104 then
    return true
  end

  -- Spread Order Entry Message
  if transaction_code == 2106 then
    return true
  end

  -- Spread Order Entry Message
  if transaction_code == 2118 then
    return true
  end

  -- Spread Order Entry Message
  if transaction_code == 20408 then
    return true
  end

  -- Spread Order Entry Message
  if transaction_code == 20410 then
    return true
  end

  -- Spread Order Entry Message
  if transaction_code == 20412 then
    return true
  end

  -- Spread Order Entry Message
  if transaction_code == 20414 then
    return true
  end

  -- Spread Order Entry Message
  if transaction_code == 20416 then
    return true
  end

  -- Secure Box Registration Request In Message
  if transaction_code == 23008 then
    return true
  end

  -- Box Sign On Request In Message
  if transaction_code == 23000 then
    return true
  end

  -- Heartbeat Message
  if transaction_code == 23506 then
    return true
  end

  -- Box Sign Off Message
  if transaction_code == 20322 then
    return true
  end

  -- Branch Order Value Limit Update Message
  if transaction_code == 5716 then
    return true
  end

  -- User Order Value Limit Update Message
  if transaction_code == 5730 then
    return true
  end

  -- Normal Order Limit Update Message
  if transaction_code == 5732 then
    return true
  end

  -- Normal Order Limit Update Message
  if transaction_code == 5771 then
    return true
  end

  -- Reset User Password Message
  if transaction_code == 5740 then
    return true
  end

  -- Collateral User Status Change Request Message
  if transaction_code == 5744 then
    return true
  end

  -- User Trade Modify Cancel Status Change Request Message
  if transaction_code == 5738 then
    return true
  end

  -- User Address Unlock Request Message
  if transaction_code == 5427 then
    return true
  end

  -- Exchange Portfolio Request Message
  if transaction_code == 1775 then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nse_nsefo_orderentry_nnf_v9_51.server_packet.fingerprint = function(buffer)
  if buffer:len() < 2 then
    return false
  end

  local transaction_code = buffer(0, 2):int()

  -- Sign On Request Out Message
  if transaction_code == 2301 then
    return true
  end

  -- Sign On Request Out Message
  if transaction_code == 5585 then
    return true
  end

  -- Sign Off Request Out Message
  if transaction_code == 2321 then
    return true
  end

  -- System Information Out Message
  if transaction_code == 1601 then
    return true
  end

  -- System Information Out Message
  if transaction_code == 7321 then
    return true
  end

  -- Gateway Router Response Message: carries the application messages, which tell this protocol from others sharing the session framing
  if transaction_code == 2401 then
    if buffer:len() < 40 then
      return false
    end

    local message_length = buffer(38, 2):int()

    -- Existing Encryption Tail
    if message_length == 124 then
      return true
    end

    -- New Encryption Tail
    if message_length == 136 then
      return true
    end

    return false
  end

  -- Update Local Database Header Message
  if transaction_code == 7307 then
    return true
  end

  -- Update Local Database Trailer Message
  if transaction_code == 7308 then
    return true
  end

  -- Update Local Database Data Message: carries the application messages, which tell this protocol from others sharing the session framing
  if transaction_code == 7304 then
    if buffer:len() < 52 then
      return false
    end

    local inner_transaction_code = buffer(50, 2):int()

    -- Security Master Change Message
    if inner_transaction_code == 7305 then
      return true
    end

    -- Participant Master Change Message
    if inner_transaction_code == 7306 then
      return true
    end

    -- Security Status Change Message
    if inner_transaction_code == 7320 then
      return true
    end

    -- Instrument Master Change Message
    if inner_transaction_code == 7324 then
      return true
    end

    -- Download Index
    if inner_transaction_code == 7325 then
      return true
    end

    -- Download Index Map
    if inner_transaction_code == 7326 then
      return true
    end

    return false
  end

  -- Header Record Message
  if transaction_code == 7011 then
    return true
  end

  -- Message Record Message: carries the application messages, which tell this protocol from others sharing the session framing
  if transaction_code == 7021 then
    if buffer:len() < 42 then
      return false
    end

    local inner_transaction_code = buffer(40, 2):int()

    -- Broadcast Journal Vct Message
    if inner_transaction_code == 6501 then
      return true
    end

    -- Market Status Body
    if inner_transaction_code == 6511 then
      return true
    end

    -- Market Status Body
    if inner_transaction_code == 6521 then
      return true
    end

    -- Market Status Body
    if inner_transaction_code == 6531 then
      return true
    end

    -- Market Status Body
    if inner_transaction_code == 6571 then
      return true
    end

    -- Download Reference Price
    if inner_transaction_code == 7338 then
      return true
    end

    -- Download Logon Record
    if inner_transaction_code == 2301 then
      return true
    end

    -- Download Logon Record
    if inner_transaction_code == 2321 then
      return true
    end

    return false
  end

  -- Trailer Record Message
  if transaction_code == 7031 then
    return true
  end

  -- Order Confirmation Message
  if transaction_code == 2073 then
    return true
  end

  -- Order Modification Confirmation Message
  if transaction_code == 2074 then
    return true
  end

  -- Order Response Message
  if transaction_code == 2012 then
    return true
  end

  -- Order Response Message
  if transaction_code == 2042 then
    return true
  end

  -- Order Response Message
  if transaction_code == 2072 then
    return true
  end

  -- Order Response Message
  if transaction_code == 2170 then
    return true
  end

  -- Order Response Message
  if transaction_code == 2231 then
    return true
  end

  -- Order Response Message
  if transaction_code == 9002 then
    return true
  end

  -- Order Response Message
  if transaction_code == 2008 then
    return true
  end

  -- Order Response Message
  if transaction_code == 2009 then
    return true
  end

  -- Order Response Message
  if transaction_code == 2076 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2124 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2125 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2126 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2127 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2130 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2131 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2132 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2133 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2136 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2154 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2155 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 2156 then
    return true
  end

  -- Spread Order Response Message
  if transaction_code == 9004 then
    return true
  end

  -- Trade Confirmation Message
  if transaction_code == 2222 then
    return true
  end

  -- Trade Confirmation Message
  if transaction_code == 2212 then
    return true
  end

  -- Trade Confirmation Message
  if transaction_code == 2282 then
    return true
  end

  -- Trade Confirmation Message
  if transaction_code == 2286 then
    return true
  end

  -- Trade Confirmation Message
  if transaction_code == 2287 then
    return true
  end

  -- Trade Confirmation Message
  if transaction_code == 2288 then
    return true
  end

  -- User Order Limit Update Message
  if transaction_code == 5731 then
    return true
  end

  -- Dealer Limit Update Message
  if transaction_code == 5733 then
    return true
  end

  -- Spread Order Limit Update Message
  if transaction_code == 5772 then
    return true
  end

  -- Control Message To Trader Message
  if transaction_code == 5295 then
    return true
  end

  -- Market Statistics Report Message: carries the application messages, which tell this protocol from others sharing the session framing
  if transaction_code == 1833 then
    if buffer:len() < 41 then
      return false
    end

    local message_type = buffer(40, 1):string()

    -- Report Header Body
    if message_type == "H" then
      return true
    end

    -- Report Header Body
    if message_type == "X" then
      return true
    end

    -- Report Header Body
    if message_type == "L" then
      return true
    end

    -- Report Statistics Body
    if message_type == "R" then
      return true
    end

    -- Report Statistics Body
    if message_type == "Y" then
      return true
    end

    -- Report Statistics Body
    if message_type == "M" then
      return true
    end

    -- Report Trailer Body
    if message_type == "T" then
      return true
    end

    -- Report Trailer Body
    if message_type == "Z" then
      return true
    end

    -- Report Trailer Body
    if message_type == "N" then
      return true
    end

    return false
  end

  -- Enhanced Market Statistics Report Message
  if transaction_code == 11833 then
    return true
  end

  -- Market Index Report Message
  if transaction_code == 1836 then
    return true
  end

  -- Industry Index Report Message
  if transaction_code == 1837 then
    return true
  end

  -- Sector Index Report Message
  if transaction_code == 1838 then
    return true
  end

  -- Spread Bhavcopy Message: carries the application messages, which tell this protocol from others sharing the session framing
  if transaction_code == 1862 then
    if buffer:len() < 41 then
      return false
    end

    local message_type = buffer(40, 1):string()

    -- Spread Report Header Body
    if message_type == "H" then
      return true
    end

    -- Spread Report Header Body
    if message_type == "X" then
      return true
    end

    -- Spread Report Header Body
    if message_type == "L" then
      return true
    end

    -- Spread Report Statistics Body
    if message_type == "R" then
      return true
    end

    -- Spread Report Statistics Body
    if message_type == "Y" then
      return true
    end

    -- Spread Report Statistics Body
    if message_type == "M" then
      return true
    end

    -- Report Trailer Body
    if message_type == "T" then
      return true
    end

    -- Report Trailer Body
    if message_type == "Z" then
      return true
    end

    -- Report Trailer Body
    if message_type == "N" then
      return true
    end

    return false
  end

  -- Global Indices Message
  if transaction_code == 7732 then
    return true
  end

  -- Global Contracts Message
  if transaction_code == 7733 then
    return true
  end

  -- Secure Box Registration Response Out Message
  if transaction_code == 23009 then
    return true
  end

  -- Box Sign On Request Out Message
  if transaction_code == 23001 then
    return true
  end

  -- Contingency Broadcast Message
  if transaction_code == 5294 then
    return true
  end

  -- Collateral User Status Change Response Message
  if transaction_code == 5745 then
    return true
  end

  -- User Trade Modify Cancel Status Change Response Message
  if transaction_code == 5739 then
    return true
  end

  -- User Address Unlock Confirm Message
  if transaction_code == 5428 then
    return true
  end

  -- User Address Unlock Approve Message
  if transaction_code == 5483 then
    return true
  end

  -- User Address Unlock Approve Message
  if transaction_code == 5484 then
    return true
  end

  -- Giveup Confirmation Message
  if transaction_code == 4506 then
    return true
  end

  -- Giveup Confirmation Message
  if transaction_code == 4507 then
    return true
  end

  -- Order Cancellation Confirmation Message: carries the application messages, which tell this protocol from others sharing the session framing
  if transaction_code == 2075 then
    if buffer:len() < 40 then
      return false
    end

    local message_length = buffer(38, 2):int()

    -- Order Entry Body
    if message_length == 316 then
      return true
    end

    -- Spread Order Body
    if message_length == 480 then
      return true
    end

    return false
  end

  -- Exchange Portfolio Response Message
  if transaction_code == 1776 then
    return true
  end

  -- Error Response Message
  if transaction_code == 2302 then
    return true
  end

  -- Branch Order Value Limit Update Response Message
  if transaction_code == 5717 then
    return true
  end

  -- Reset User Password Response Message
  if transaction_code == 5741 then
    return true
  end

  -- Invalid Message Length Response Message
  if transaction_code == 2322 then
    return true
  end

  -- Trade Inquiry Message
  if transaction_code == 5441 then
    return true
  end

  -- Trade Inquiry Message
  if transaction_code == 2223 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nse NseFo OrderEntry Nnf 9.51 (Tcp)
local function omi_nse_nsefo_orderentry_nnf_v9_51_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nse_nsefo_orderentry_nnf_v9_51.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nse_nsefo_orderentry_nnf_v9_51.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nse_nsefo_orderentry_nnf_v9_51
  omi_nse_nsefo_orderentry_nnf_v9_51.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nse NseFo OrderEntry Nnf 9.51 (Tcp)
local function omi_nse_nsefo_orderentry_nnf_v9_51_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nse_nsefo_orderentry_nnf_v9_51.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nse_nsefo_orderentry_nnf_v9_51.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nse_nsefo_orderentry_nnf_v9_51
  omi_nse_nsefo_orderentry_nnf_v9_51.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nse NseFo OrderEntry Nnf 9.51 (Tcp): apply the heuristic of the sender's connection role
local function omi_nse_nsefo_orderentry_nnf_v9_51_tcp_heuristic(buffer, packet, parent)
  local role = nse_nsefo_orderentry_nnf_v9_51.role(packet)
  local initiator = omi_nse_nsefo_orderentry_nnf_v9_51_tcp_initiator_heuristic
  local acceptor = omi_nse_nsefo_orderentry_nnf_v9_51_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nse_nsefo_orderentry_nnf_v9_51.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nse_nsefo_orderentry_nnf_v9_51.swap(packet)

  return false
end

-- Register Heuristics for Nse NseFo OrderEntry Nnf 9.51
omi_nse_nsefo_orderentry_nnf_v9_51:register_heuristic("tcp", omi_nse_nsefo_orderentry_nnf_v9_51_tcp_heuristic)

-- Register Nse NseFo OrderEntry Nnf 9.51 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nse_nsefo_orderentry_nnf_v9_51)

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
