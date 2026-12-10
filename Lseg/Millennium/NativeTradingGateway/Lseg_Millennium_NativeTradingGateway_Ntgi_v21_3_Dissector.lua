-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Lseg Millennium NativeTradingGateway Ntgi 21.3 Protocol
local omi_lseg_millennium_nativetradinggateway_ntgi_v21_3 = Proto("Omi.Lseg.Millennium.NativeTradingGateway.Ntgi.v21.3", "Lseg Millennium NativeTradingGateway Ntgi 21.3")

-- Protocol table
local lseg_millennium_nativetradinggateway_ntgi_v21_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Lseg Millennium NativeTradingGateway Ntgi 21.3 Fields
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.account = ProtoField.new("Account", "lseg.millennium.nativetradinggateway.ntgi.v21.3.account", ftypes.STRING, nil, nil, nil, "Optional reference of the investor the order is submitted for")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.account_type = ProtoField.new("Account Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.accounttype", ftypes.UINT8, nil, nil, nil, "Clearing Account Type.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.algo = ProtoField.new("Algo", "lseg.millennium.nativetradinggateway.ntgi.v21.3.algo", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Algorithmic trading activity")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.anonymity = ProtoField.new("Anonymity", "lseg.millennium.nativetradinggateway.ntgi.v21.3.anonymity", ftypes.UINT8, nil, nil, nil, "Whether the order is a named or anonymous order")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.app_id = ProtoField.new("App Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.appid", ftypes.UINT8, nil, nil, nil, "Partition ID")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.app_status = ProtoField.new("App Status", "lseg.millennium.nativetradinggateway.ntgi.v21.3.appstatus", ftypes.UINT8)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.ask_price = ProtoField.new("Ask Price", "lseg.millennium.nativetradinggateway.ntgi.v21.3.askprice", ftypes.DOUBLE, nil, nil, nil, "Offer price")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.ask_size = ProtoField.new("Ask Size", "lseg.millennium.nativetradinggateway.ntgi.v21.3.asksize", ftypes.INT32, nil, nil, nil, "Offer quantity")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.auto_cancel = ProtoField.new("Auto Cancel", "lseg.millennium.nativetradinggateway.ntgi.v21.3.autocancel", ftypes.UINT8, nil, nil, nil, "Cancel orders on logout/disconnection of session")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.auto_rfq_exec_strategy = ProtoField.new("Auto Rfq Exec Strategy", "lseg.millennium.nativetradinggateway.ntgi.v21.3.autorfqexecstrategy", ftypes.UINT8, nil, nil, nil, "This field will include the applicable Auto RFQ Execution Strategy ‘Sub LIS Auction with Order Book Sweep or LIS Winner Takes All’ model.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.avg_px = ProtoField.new("Avg Px", "lseg.millennium.nativetradinggateway.ntgi.v21.3.avgpx", ftypes.DOUBLE, nil, nil, nil, "Volume Weighted Average Price of all the executions reported so far for an RFQ on the requestor side and it will be the executed price on the quote side.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.bid_id = ProtoField.new("Bid Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.bidid", ftypes.STRING, nil, nil, nil, "Unique identifier assigned to the bid side of the quote.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.bid_price = ProtoField.new("Bid Price", "lseg.millennium.nativetradinggateway.ntgi.v21.3.bidprice", ftypes.DOUBLE)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.bid_quantity = ProtoField.new("Bid Quantity", "lseg.millennium.nativetradinggateway.ntgi.v21.3.bidquantity", ftypes.INT32, nil, nil, nil, "Bid quantity.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.bid_size = ProtoField.new("Bid Size", "lseg.millennium.nativetradinggateway.ntgi.v21.3.bidsize", ftypes.INT32, nil, nil, nil, "Bid quantity")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.cancel_reject_reason = ProtoField.new("Cancel Reject Reason", "lseg.millennium.nativetradinggateway.ntgi.v21.3.cancelrejectreason", ftypes.INT32, nil, nil, nil, "Code specifying the reason for the reject.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.capacity = ProtoField.new("Capacity", "lseg.millennium.nativetradinggateway.ntgi.v21.3.capacity", ftypes.UINT8, nil, nil, nil, "Capacity of the order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.clearing_account = ProtoField.new("Clearing Account", "lseg.millennium.nativetradinggateway.ntgi.v21.3.clearingaccount", ftypes.UINT8, nil, nil, nil, "Clearing Account Type.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.client_id = ProtoField.new("Client Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.clientid", ftypes.UINT32, nil, nil, nil, "Identifier of the client.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.client_id_qualifier = ProtoField.new("Client Id Qualifier", "lseg.millennium.nativetradinggateway.ntgi.v21.3.clientidqualifier", ftypes.UINT8, {[0]="None", [1]="Lei Or Firm", [2]="Algo", [3]="Natural Person"}, base.DEC, 0x03, "Qualifies the Client Id short code")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.client_order_id = ProtoField.new("Client Order Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.clientorderid", ftypes.STRING, nil, nil, nil, "Client specified identifier of the rejected message if it is available.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.clse = ProtoField.new("Clse", "lseg.millennium.nativetradinggateway.ntgi.v21.3.clse", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Post trade flag: trade executed during the CPX session at closing price")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.contra_firm = ProtoField.new("Contra Firm", "lseg.millennium.nativetradinggateway.ntgi.v21.3.contrafirm", ftypes.STRING, nil, nil, nil, "For Named Models only, the server will stamp the Firm ID of the Requester to send to the Market Maker.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.contra_order_book = ProtoField.new("Contra Order Book", "lseg.millennium.nativetradinggateway.ntgi.v21.3.contraorderbook", ftypes.UINT8, nil, nil, nil, "Identifier of the order book of the contra party of an RFQ execution.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.contra_trader = ProtoField.new("Contra Trader", "lseg.millennium.nativetradinggateway.ntgi.v21.3.contratrader", ftypes.STRING, nil, nil, nil, "For Named Models only, the server will stamp the User ID of the Requester to send to the Market Maker.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.counterparty = ProtoField.new("Counterparty", "lseg.millennium.nativetradinggateway.ntgi.v21.3.counterparty", ftypes.STRING, nil, nil, nil, "Counterparty Firm.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.dea_flag = ProtoField.new("Dea Flag", "lseg.millennium.nativetradinggateway.ntgi.v21.3.deaflag", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Direct electronic access involvement")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.display_qty = ProtoField.new("Display Qty", "lseg.millennium.nativetradinggateway.ntgi.v21.3.displayqty", ftypes.INT32, nil, nil, nil, "Maximum quantity that may be displayed.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.exec_type = ProtoField.new("Exec Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.exectype", ftypes.STRING, nil, nil, nil, "The reason the Execution Report is being sent.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.executed_price = ProtoField.new("Executed Price", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executedprice", ftypes.DOUBLE, nil, nil, nil, "Value of this fill.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.executed_qty = ProtoField.new("Executed Qty", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executedqty", ftypes.INT32, nil, nil, nil, "Quantity that was executed in this fill.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.executed_quantity = ProtoField.new("Executed Quantity", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executedquantity", ftypes.INT32, nil, nil, nil, "Quantity executed.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.executing_trader = ProtoField.new("Executing Trader", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executingtrader", ftypes.UINT32, nil, nil, nil, "Identifier of the trading member/participant who made the execution decision.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.executing_trader_qualifier = ProtoField.new("Executing Trader Qualifier", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executingtraderqualifier", ftypes.UINT8, {[0]="None", [1]="Lei Or Firm", [2]="Algo", [3]="Natural Person"}, base.DEC, 0x30, "Qualifies the Executing Trader short code")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_id = ProtoField.new("Execution Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executionid", ftypes.STRING, nil, nil, nil, "Unique ID of the Execution Report.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_report_order_status = ProtoField.new("Execution Report Order Status", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executionreportorderstatus", ftypes.UINT8, nil, nil, nil, "The status of the order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_report_pegged_exec_inst = ProtoField.new("Execution Report Pegged Exec Inst", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executionreportpeggedexecinst", ftypes.UINT8, nil, nil, nil, "The instruction for permissioning to trade against mid-priced pegged orders.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_report_ref_id = ProtoField.new("Execution Report Ref Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executionreportrefid", ftypes.STRING, nil, nil, nil, "Reference to the trade being cancelled or corrected.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_type = ProtoField.new("Execution Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executiontype", ftypes.STRING)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.expire_date_time_utc = ProtoField.new("Expire Date Time", "lseg.millennium.nativetradinggateway.ntgi.v21.3.expiredatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field will indicate the date or the time the order expires on.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.expire_date_time = ProtoField.new("Expire Date Time", "lseg.millennium.nativetradinggateway.ntgi.v21.3.expiredatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field will indicate the date or the time the order expires on.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.expire_time_utc = ProtoField.new("Expire Time", "lseg.millennium.nativetradinggateway.ntgi.v21.3.expiretime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Indicates the date or the time the RFQ expires, in Unix (Posix) time format (number of seconds after 1 January 1970).")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.expire_time = ProtoField.new("Expire Time", "lseg.millennium.nativetradinggateway.ntgi.v21.3.expiretime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Indicates the date or the time the RFQ expires, in Unix (Posix) time format (number of seconds after 1 January 1970).")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.expire_time_milliseconds = ProtoField.new("Expire Time Milliseconds", "lseg.millennium.nativetradinggateway.ntgi.v21.3.expiretimemilliseconds", ftypes.UINT32, nil, nil, nil, "Indicates the number of milliseconds to be added to the date or the time the RFQ expires on specified in the ‘Expire Time’ field.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.fourth_reserved_8 = ProtoField.new("Fourth Reserved 8", "lseg.millennium.nativetradinggateway.ntgi.v21.3.fourthreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for Future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.group_id = ProtoField.new("Group Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.groupid", ftypes.UINT8, nil, nil, nil, "Specified by the user as order submission.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.ilqd = ProtoField.new("Ilqd", "lseg.millennium.nativetradinggateway.ntgi.v21.3.ilqd", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Waiver flag: illiquid instrument")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.instrument_id = ProtoField.new("Instrument Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.instrumentid", ftypes.INT32, nil, nil, nil, "Identifier of the instrument for which the order is submitted.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.investment_decision_maker = ProtoField.new("Investment Decision Maker", "lseg.millennium.nativetradinggateway.ntgi.v21.3.investmentdecisionmaker", ftypes.UINT32, nil, nil, nil, "Identifier of the trading member/participant who made investment decision.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.investor_information_qualifier = ProtoField.new("Investor Information Qualifier", "lseg.millennium.nativetradinggateway.ntgi.v21.3.investorinformationqualifier", ftypes.UINT8, {[0]="None", [1]="Lei Or Firm", [2]="Algo", [3]="Natural Person"}, base.DEC, 0x0C, "Qualifies the Investment Decision Maker short code")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.last_market = ProtoField.new("Last Market", "lseg.millennium.nativetradinggateway.ntgi.v21.3.lastmarket", ftypes.UINT8, nil, nil, nil, "Market (Segment MIC) where execution took place.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.leaves_qty = ProtoField.new("Leaves Qty", "lseg.millennium.nativetradinggateway.ntgi.v21.3.leavesqty", ftypes.INT32, nil, nil, nil, "Quantity available for further execution.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.leaves_quantity = ProtoField.new("Leaves Quantity", "lseg.millennium.nativetradinggateway.ntgi.v21.3.leavesquantity", ftypes.INT32, nil, nil, nil, "Remaining quantity of the quote.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.limit_price = ProtoField.new("Limit Price", "lseg.millennium.nativetradinggateway.ntgi.v21.3.limitprice", ftypes.DOUBLE, nil, nil, nil, "Limit Price.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.liquidity_provision = ProtoField.new("Liquidity Provision", "lseg.millennium.nativetradinggateway.ntgi.v21.3.liquidityprovision", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Liquidity provision activity")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.market_maker = ProtoField.new("Market Maker", "lseg.millennium.nativetradinggateway.ntgi.v21.3.marketmaker", ftypes.STRING, nil, nil, nil, "The Market Maker ID who is the owner of the quote.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.market_maker_firm = ProtoField.new("Market Maker Firm", "lseg.millennium.nativetradinggateway.ntgi.v21.3.marketmakerfirm", ftypes.STRING, nil, nil, nil, "The Market Makers’ Firm ID.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.market_maker_rank = ProtoField.new("Market Maker Rank", "lseg.millennium.nativetradinggateway.ntgi.v21.3.marketmakerrank", ftypes.UINT8, nil, nil, nil, "The rank of the market makers the request should be routed to.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.market_makers = ProtoField.new("Market Makers", "lseg.millennium.nativetradinggateway.ntgi.v21.3.marketmakers", ftypes.STRING, nil, nil, nil, "Pipe separated list of Firm IDs, if it is required to target this quote request to specific Market Makers.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.mass_cancel_reject_reason = ProtoField.new("Mass Cancel Reject Reason", "lseg.millennium.nativetradinggateway.ntgi.v21.3.masscancelrejectreason", ftypes.INT32, nil, nil, nil, "The code that identifies the reason the order mass cancel was rejected.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.mass_cancel_request_type = ProtoField.new("Mass Cancel Request Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.masscancelrequesttype", ftypes.UINT8, nil, nil, nil, "Type of Mass Cancellation.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.mass_cancel_response = ProtoField.new("Mass Cancel Response", "lseg.millennium.nativetradinggateway.ntgi.v21.3.masscancelresponse", ftypes.UINT8, nil, nil, nil, "Whether the Mass Cancel Request was accepted or rejected.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.message_length = ProtoField.new("Message Length", "lseg.millennium.nativetradinggateway.ntgi.v21.3.messagelength", ftypes.INT16, nil, nil, nil, "Length of the message from the Message Type field onwards")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.message_type = ProtoField.new("Message Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.messagetype", ftypes.STRING, nil, nil, nil, "Type of message")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.message_version = ProtoField.new("Message Version", "lseg.millennium.nativetradinggateway.ntgi.v21.3.messageversion", ftypes.UINT8, nil, nil, nil, "Message Version that will be used in this session.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.mi_fid_flags = ProtoField.new("Mi Fid Flags", "lseg.millennium.nativetradinggateway.ntgi.v21.3.mifidflags", ftypes.STRING, nil, nil, nil, "Flags identifying Dea involvement, Algo and liquidity provision activity")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.minimum_quantity = ProtoField.new("Minimum Quantity", "lseg.millennium.nativetradinggateway.ntgi.v21.3.minimumquantity", ftypes.INT32, nil, nil, nil, "Minimum Execution Size (MES) of an order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.nanoseconds = ProtoField.new("Nanoseconds", "lseg.millennium.nativetradinggateway.ntgi.v21.3.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanosecond portion of the Transact Time")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_order_order_sub_type = ProtoField.new("New Order Order Sub Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.neworderordersubtype", ftypes.UINT8, nil, nil, nil, "Whether the order is a pegged order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_order_pegged_exec_inst = ProtoField.new("New Order Pegged Exec Inst", "lseg.millennium.nativetradinggateway.ntgi.v21.3.neworderpeggedexecinst", ftypes.UINT8, nil, nil, nil, "The instruction for permissioning for any incoming order to trade against mid-priced pegged orders. Value 1 entered for hidden orders is converted to 2.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_password = ProtoField.new("New Password", "lseg.millennium.nativetradinggateway.ntgi.v21.3.newpassword", ftypes.STRING)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_quote_pegged_exec_inst = ProtoField.new("New Quote Pegged Exec Inst", "lseg.millennium.nativetradinggateway.ntgi.v21.3.newquotepeggedexecinst", ftypes.UINT8, nil, nil, nil, "The instruction for permissioning to trade against mid-priced pegged orders.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.num_of_competitors = ProtoField.new("Num Of Competitors", "lseg.millennium.nativetradinggateway.ntgi.v21.3.numofcompetitors", ftypes.UINT8, nil, nil, nil, "The number of competing Respondents (the total number of market maker firms) the quote request has been routed to.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.offer_id = ProtoField.new("Offer Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.offerid", ftypes.STRING, nil, nil, nil, "Unique identifier assigned to the offer side of the quote.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.offer_price = ProtoField.new("Offer Price", "lseg.millennium.nativetradinggateway.ntgi.v21.3.offerprice", ftypes.DOUBLE, nil, nil, nil, "Offer price.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.offer_quantity = ProtoField.new("Offer Quantity", "lseg.millennium.nativetradinggateway.ntgi.v21.3.offerquantity", ftypes.INT32, nil, nil, nil, "Offer quantity.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.offset = ProtoField.new("Offset", "lseg.millennium.nativetradinggateway.ntgi.v21.3.offset", ftypes.INT32, nil, nil, nil, "Offset to the Dynamic Reference Price (in basis points) for ATC TIF orders.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_book = ProtoField.new("Order Book", "lseg.millennium.nativetradinggateway.ntgi.v21.3.orderbook", ftypes.UINT8)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_capacity = ProtoField.new("Order Capacity", "lseg.millennium.nativetradinggateway.ntgi.v21.3.ordercapacity", ftypes.UINT8, nil, nil, nil, "Capacity of the RFQ.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_id = ProtoField.new("Order Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.orderid", ftypes.STRING, nil, nil, nil, "Unique identifier of the order assigned by the matching system.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_mass_cancel_request_order_sub_type = ProtoField.new("Order Mass Cancel Request Order Sub Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.ordermasscancelrequestordersubtype", ftypes.UINT8, nil, nil, nil, "Whether cancellation should apply to orders or quotes.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_qty = ProtoField.new("Order Qty", "lseg.millennium.nativetradinggateway.ntgi.v21.3.orderqty", ftypes.INT32, nil, nil, nil, "Total order quantity.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_quantity = ProtoField.new("Order Quantity", "lseg.millennium.nativetradinggateway.ntgi.v21.3.orderquantity", ftypes.INT32, nil, nil, nil, "Quantity that the Requester is expecting to trade.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_reject_code = ProtoField.new("Order Reject Code", "lseg.millennium.nativetradinggateway.ntgi.v21.3.orderrejectcode", ftypes.INT32, nil, nil, nil, "Code specifying the reason for the reject or the expiry.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_type = ProtoField.new("Order Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.ordertype", ftypes.UINT8, nil, nil, nil, "Type of order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.original_client_order_id = ProtoField.new("Original Client Order Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.originalclientorderid", ftypes.STRING, nil, nil, nil, "Client Order ID of the order being amended.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.owner_type = ProtoField.new("Owner Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.ownertype", ftypes.UINT8, nil, nil, nil, "Optional identification (non-public).")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.partition_id = ProtoField.new("Partition Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.partitionid", ftypes.UINT8, nil, nil, nil, "The server will stamp the identifier of the matching partition for the instrument")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.party_role_qualifiers = ProtoField.new("Party Role Qualifiers", "lseg.millennium.nativetradinggateway.ntgi.v21.3.partyrolequalifiers", ftypes.STRING, nil, nil, nil, "Further qualification for the Client Id, Investment Decision Maker and Executing Trader identifiers")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.passive_only_order = ProtoField.new("Passive Only Order", "lseg.millennium.nativetradinggateway.ntgi.v21.3.passiveonlyorder", ftypes.UINT8, nil, nil, nil, "Order level parameter to allow clients to specify that they would like their order to rest prior to execution, with flexibility for visible orders to rest at a specified price level on the book.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.password = ProtoField.new("Password", "lseg.millennium.nativetradinggateway.ntgi.v21.3.password", ftypes.STRING)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.password_expiry_day_count = ProtoField.new("Password Expiry Day Count", "lseg.millennium.nativetradinggateway.ntgi.v21.3.passwordexpirydaycount", ftypes.STRING, nil, nil, nil, "The number of days before the password will expire")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.price = ProtoField.new("Price", "lseg.millennium.nativetradinggateway.ntgi.v21.3.price", ftypes.DOUBLE, nil, nil, nil, "Limit Price.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.private_quote = ProtoField.new("Private Quote", "lseg.millennium.nativetradinggateway.ntgi.v21.3.privatequote", ftypes.UINT8)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.public_order_id = ProtoField.new("Public Order Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.publicorderid", ftypes.STRING, nil, nil, nil, "Maintained by matching engine, will be unique for each replenishment of a particular iceberg order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_ack_status = ProtoField.new("Quote Ack Status", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quoteackstatus", ftypes.UINT8)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_msg_id = ProtoField.new("Quote Msg Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quotemsgid", ftypes.STRING, nil, nil, nil, "Identifier specified by the client in the RFQ modification/cancellation/execution request.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_req_id = ProtoField.new("Quote Req Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quotereqid", ftypes.STRING, nil, nil, nil, "Client specified identifier of the RFQ.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_request_type = ProtoField.new("Quote Request Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quoterequesttype", ftypes.UINT8, nil, nil, nil, "Indicates the type of Quote Request")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_resp_type = ProtoField.new("Quote Resp Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quoteresptype", ftypes.UINT8)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_status = ProtoField.new("Quote Status", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quotestatus", ftypes.UINT8)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reason = ProtoField.new("Reason", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reason", ftypes.STRING, nil, nil, nil, "Reason for the logout.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reject_code = ProtoField.new("Reject Code", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rejectcode", ftypes.INT32, nil, nil, nil, "Code specifying the reason for the reject.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reject_reason = ProtoField.new("Reject Reason", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rejectreason", ftypes.STRING, nil, nil, nil, "Reject Reason.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rejected_message_type = ProtoField.new("Rejected Message Type", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rejectedmessagetype", ftypes.STRING, nil, nil, nil, "Message type of the rejected message.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_02 = ProtoField.new("Reserved 02", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved02", ftypes.UINT8, nil, base.DEC, 0x07, "Reserved for future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_1 = ProtoField.new("Reserved 1", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved1", ftypes.BYTES, nil, nil, nil, "This will always be zero (0).")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_10 = ProtoField.new("Reserved 10", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved10", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_14 = ProtoField.new("Reserved 14", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved14", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_16 = ProtoField.new("Reserved 16", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved For Future Use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_23 = ProtoField.new("Reserved 23", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved23", ftypes.BYTES, nil, nil, nil, "Reserved For Future Use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_37 = ProtoField.new("Reserved 37", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved37", ftypes.UINT8, nil, base.DEC, 0xF8, "Reserved for future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_4 = ProtoField.new("Reserved 4", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_47 = ProtoField.new("Reserved 47", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved47", ftypes.UINT8, nil, base.DEC, 0xF0, "Reserved for future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_5 = ProtoField.new("Reserved 5", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved5", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_67 = ProtoField.new("Reserved 67", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved67", ftypes.UINT8, nil, base.DEC, 0xC0, "Reserved for future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_7 = ProtoField.new("Reserved 7", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved7", ftypes.BYTES, nil, nil, nil, "Reserved for future use.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_8 = ProtoField.new("Reserved 8", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for Future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_bit_0 = ProtoField.new("Reserved Bit 0", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reservedbit0", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Reserved for future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_bit_2 = ProtoField.new("Reserved Bit 2", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reservedbit2", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Reserved for future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_bit_4 = ProtoField.new("Reserved Bit 4", "lseg.millennium.nativetradinggateway.ntgi.v21.3.reservedbit4", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Reserved for future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.restatement_reason = ProtoField.new("Restatement Reason", "lseg.millennium.nativetradinggateway.ntgi.v21.3.restatementreason", ftypes.UINT8, nil, nil, nil, "Reason order was restated or cancelled.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfpt = ProtoField.new("Rfpt", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rfpt", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Waiver flag: reference price")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_disclose_side = ProtoField.new("Rfq Disclose Side", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rfqdiscloseside", ftypes.UINT8, nil, nil, nil, "Instructs the system whether to disclose the side of the request as stated in the Side field to the market makers or not.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_execution_delay = ProtoField.new("Rfq Execution Delay", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rfqexecutiondelay", ftypes.UINT8, nil, nil, nil, "The minimum number of seconds from the time of RFQ submission to be elapsed for the RFQ execution to be triggered automatically.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_execution_report_order_status = ProtoField.new("Rfq Execution Report Order Status", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rfqexecutionreportorderstatus", ftypes.UINT8)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_id = ProtoField.new("Rfq Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rfqid", ftypes.STRING, nil, nil, nil, "Identifier of the initial RFQ by the Requester.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_min_quotes = ProtoField.new("Rfq Min Quotes", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rfqminquotes", ftypes.UINT8, nil, nil, nil, "The minimum number of market maker quotes to be available for the RFQ execution to be triggered automatically.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "lseg.millennium.nativetradinggateway.ntgi.v21.3.secondreserved1", ftypes.BYTES, nil, nil, nil, "This will always be zero (0).")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "lseg.millennium.nativetradinggateway.ntgi.v21.3.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for Future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.seconds_utc = ProtoField.new("Seconds", "lseg.millennium.nativetradinggateway.ntgi.v21.3.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds elapsed since midnight 1 January 1970 UTC, not counting leap seconds")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.seconds = ProtoField.new("Seconds", "lseg.millennium.nativetradinggateway.ntgi.v21.3.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds elapsed since midnight 1 January 1970 UTC, not counting leap seconds")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.segment = ProtoField.new("Segment", "lseg.millennium.nativetradinggateway.ntgi.v21.3.segment", ftypes.STRING, nil, nil, nil, "The segment for which the orders will be cancelled.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.sequence_no = ProtoField.new("Sequence No", "lseg.millennium.nativetradinggateway.ntgi.v21.3.sequenceno", ftypes.INT32, nil, nil, nil, "Sequence number of the message.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.sequence_number = ProtoField.new("Sequence Number", "lseg.millennium.nativetradinggateway.ntgi.v21.3.sequencenumber", ftypes.INT32, nil, nil, nil, "The server will stamp the message sequence number of the matching partition.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.side = ProtoField.new("Side", "lseg.millennium.nativetradinggateway.ntgi.v21.3.side", ftypes.UINT8, nil, nil, nil, "Side of the order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.start_of_message = ProtoField.new("Start Of Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.startofmessage", ftypes.INT8, nil, nil, nil, "Indicates the start of the message; always the binary value 2")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.stop_price = ProtoField.new("Stop Price", "lseg.millennium.nativetradinggateway.ntgi.v21.3.stopprice", ftypes.DOUBLE, nil, nil, nil, "Stop price.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.third_reserved_8 = ProtoField.new("Third Reserved 8", "lseg.millennium.nativetradinggateway.ntgi.v21.3.thirdreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for Future use")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.tif = ProtoField.new("Tif", "lseg.millennium.nativetradinggateway.ntgi.v21.3.tif", ftypes.UINT8, nil, nil, nil, "Time qualifier of the order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.trade_liquidity_indicator = ProtoField.new("Trade Liquidity Indicator", "lseg.millennium.nativetradinggateway.ntgi.v21.3.tradeliquidityindicator", ftypes.STRING, nil, nil, nil, "Whether the order added or removed liquidity.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.trade_match_id = ProtoField.new("Trade Match Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.tradematchid", ftypes.UINT64, nil, nil, nil, "Identifier of the trade.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.trader_id = ProtoField.new("Trader Id", "lseg.millennium.nativetradinggateway.ntgi.v21.3.traderid", ftypes.STRING, nil, nil, nil, "Optional Trader ID that clients may submit")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.transact_time_utc = ProtoField.new("Transact Time", "lseg.millennium.nativetradinggateway.ntgi.v21.3.transacttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Composite")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.transact_time = ProtoField.new("Transact Time", "lseg.millennium.nativetradinggateway.ntgi.v21.3.transacttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Composite")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.type_of_trade = ProtoField.new("Type Of Trade", "lseg.millennium.nativetradinggateway.ntgi.v21.3.typeoftrade", ftypes.UINT8, nil, nil, nil, "Indicates whether the executed portion of a passive order during continuous trading session is visible or hidden.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.user_name = ProtoField.new("User Name", "lseg.millennium.nativetradinggateway.ntgi.v21.3.username", ftypes.STRING)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.waiver_flags = ProtoField.new("Waiver Flags", "lseg.millennium.nativetradinggateway.ntgi.v21.3.waiverflags", ftypes.STRING, nil, nil, nil, "Pre-trade waiver flags")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.waiver_flags_post_trade_flags = ProtoField.new("Waiver Flags Post Trade Flags", "lseg.millennium.nativetradinggateway.ntgi.v21.3.waiverflagsposttradeflags", ftypes.STRING, nil, nil, nil, "Pre-trade waiver and post trade flags")

-- Lseg Millennium NativeTradingGateway Ntgi 21.3 Framing
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.message = ProtoField.new("Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.message", ftypes.STRING, nil, nil, nil, "Native Trading Gateway Message")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.message_header = ProtoField.new("Message Header", "lseg.millennium.nativetradinggateway.ntgi.v21.3.messageheader", ftypes.STRING, nil, nil, nil, "Native Trading Gateway Message Header")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.packet = ProtoField.new("Packet", "lseg.millennium.nativetradinggateway.ntgi.v21.3.packet", ftypes.STRING, nil, nil, nil, "Native Trading Gateway Tcp Message Block")

-- Lseg Millennium NativeTradingGateway 21.3 Application Messages
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.business_reject_message = ProtoField.new("Business Reject Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.businessrejectmessage", ftypes.STRING, nil, nil, nil, "Indicates that an application message could not be processed.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_report_message = ProtoField.new("Execution Report Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.executionreportmessage", ftypes.STRING, nil, nil, nil, "Indicates order accepted, rejected, executed, expired, cancelled, cancel/replaced, restated or suspended, or a trade cancel.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.logon_message = ProtoField.new("Logon Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.logonmessage", ftypes.STRING, nil, nil, nil, "Allows the client and server to establish a session.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.logon_reply_message = ProtoField.new("Logon Reply Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.logonreplymessage", ftypes.STRING, nil, nil, nil, "Allows the server to acknowledge a client's Logon.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.logout_message = ProtoField.new("Logout Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.logoutmessage", ftypes.STRING, nil, nil, nil, "Allows the client and server to terminate a session.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_order_message = ProtoField.new("New Order Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.newordermessage", ftypes.STRING, nil, nil, nil, "Allows the client to submit a new order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_quote_message = ProtoField.new("New Quote Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.newquotemessage", ftypes.STRING, nil, nil, nil, "Allows the client to submit and update a quote.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_cancel_reject_message = ProtoField.new("Order Cancel Reject Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.ordercancelrejectmessage", ftypes.STRING, nil, nil, nil, "Indicates that an order cancel request or order cancel/replace request has been rejected.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_cancel_replace_request_message = ProtoField.new("Order Cancel Replace Request Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.ordercancelreplacerequestmessage", ftypes.STRING, nil, nil, nil, "Allows the client to cancel or replace a live order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_cancel_request_message = ProtoField.new("Order Cancel Request Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.ordercancelrequestmessage", ftypes.STRING, nil, nil, nil, "Allows the client to cancel a live order.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_mass_cancel_report_message = ProtoField.new("Order Mass Cancel Report Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.ordermasscancelreportmessage", ftypes.STRING, nil, nil, nil, "Indicates that a mass order cancel request was accepted or rejected.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_mass_cancel_request_message = ProtoField.new("Order Mass Cancel Request Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.ordermasscancelrequestmessage", ftypes.STRING, nil, nil, nil, "Allows the client to mass cancel live orders, optionally scoped to an instrument or a segment.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_ack_message = ProtoField.new("Quote Ack Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quoteackmessage", ftypes.STRING, nil, nil, nil, "Allows the server to acknowledge a new or modified RFQ Quote to the Market Maker.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_request_message = ProtoField.new("Quote Request Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quoterequestmessage", ftypes.STRING, nil, nil, nil, "Carries a Request For Quote. Sent by the Requester to submit an RFQ, and by the server to deliver it to the Market Maker.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_request_reject_message = ProtoField.new("Quote Request Reject Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quoterequestrejectmessage", ftypes.STRING, nil, nil, nil, "Rejects an RFQ. Sent by the Market Maker to reject, and by the server to reject or to relay a Market Maker rejection.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_response_message = ProtoField.new("Quote Response Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quoteresponsemessage", ftypes.STRING, nil, nil, nil, "Carries an RFQ response. Sent by the Requester to execute or cancel an RFQ Quote, and by the server to report quote and RFQ status.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_status_report_message = ProtoField.new("Quote Status Report Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.quotestatusreportmessage", ftypes.STRING, nil, nil, nil, "Allows the server to communicate the status of the RFQ to the Requester.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reject_message = ProtoField.new("Reject Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rejectmessage", ftypes.STRING, nil, nil, nil, "Used to reject a message that does not comply with the Native Trading Gateway messaging protocol.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_execution_report_message = ProtoField.new("Rfq Execution Report Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rfqexecutionreportmessage", ftypes.STRING, nil, nil, nil, "Allows the system to notify the Requester and the Market Maker about a trade or the status of the quote.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_quote_message = ProtoField.new("Rfq Quote Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.rfqquotemessage", ftypes.STRING, nil, nil, nil, "Carries an RFQ Quote. Sent by the Market Maker to accept an RFQ, and by the server to deliver the quote to the Requester.")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.system_status_message = ProtoField.new("System Status Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.systemstatusmessage", ftypes.STRING, nil, nil, nil, "Indicates service non availability of a partition, disseminated on the recovery and realtime channels.")

-- Lseg Millennium NativeTradingGateway 21.3 Session Messages
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.heartbeat_message = ProtoField.new("Heartbeat Message", "lseg.millennium.nativetradinggateway.ntgi.v21.3.heartbeatmessage", ftypes.BYTES, nil, nil, nil, "Either side keeps the connection alive")

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.experts.undecoded = ProtoExpert.new("lseg.millennium.nativetradinggateway.ntgi.v21.3.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.experts.trailing_bytes = ProtoExpert.new("lseg.millennium.nativetradinggateway.ntgi.v21.3.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.experts.message_length_too_small = ProtoExpert.new("lseg.millennium.nativetradinggateway.ntgi.v21.3.messagelengthtoosmall", "Message Length too small to reach the end of its Message Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Lseg Millennium NativeTradingGateway Ntgi 21.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
lseg_millennium_nativetradinggateway_ntgi_v21_3.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Lseg Millennium NativeTradingGateway Ntgi 21.3 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false

-- Register Lseg Millennium NativeTradingGateway Ntgi 21.3 Show Options
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_application_messages then
    show.application_messages = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_application_messages
  end
  if show.headers ~= omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_headers then
    show.headers = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_headers
  end
  if show.padding ~= omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_padding then
    show.padding = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_padding
  end
  if show.structs ~= omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_structs then
    show.structs = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.show_structs
  end
  if lseg_millennium_nativetradinggateway_ntgi_v21_3.timestamp_format ~= omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.timestamp_format then
    lseg_millennium_nativetradinggateway_ntgi_v21_3.timestamp_format = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.prefs.timestamp_format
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
-- Lseg Millennium NativeTradingGateway Ntgi 21.3 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Account: Optional reference of the investor the order is submitted for

lseg_millennium_nativetradinggateway_ntgi_v21_3.account = {}

-- Size: Account
lseg_millennium_nativetradinggateway_ntgi_v21_3.account.size = 10

-- Display: Account
lseg_millennium_nativetradinggateway_ntgi_v21_3.account.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Account: No Value"
  end

  return "Account: "..value
end

-- Dissect: Account
lseg_millennium_nativetradinggateway_ntgi_v21_3.account.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.account.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.account.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Account: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Account Type: Clearing Account Type.

lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type = {}

-- Size: Account Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.size = 1

-- Parse: Account Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.parse = TvbRange.uint

-- Display: Account Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.labels = {
  [1] = "Account Type: Client (1)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.labels[value] or "Account Type: Unknown("..value..")"
end

-- Dissect: Account Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.account_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Anonymity: Whether the order is a named or anonymous order

lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity = {}

-- Size: Anonymity
lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.size = 1

-- Parse: Anonymity
lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.parse = TvbRange.uint

-- Display: Anonymity
lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.labels = {
  [0] = "Anonymity: Anonymous (0)",
  [1] = "Anonymity: Named (1)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.labels[value] or "Anonymity: Unknown("..value..")"
end

-- Dissect: Anonymity
lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.anonymity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- App Id: Partition ID

lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id = {}

-- Size: App Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.size = 1

-- Parse: App Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.parse = TvbRange.uint

-- Display: App Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.labels = {
  [0] = "App Id: System Suspended Unknown Instrument (0)",
  [1] = "App Id: Partition 1 (1)",
  [2] = "App Id: Partition 2 (2)",
  [3] = "App Id: Partition 3 (3)",
  [4] = "App Id: Partition 4 (4)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.labels[value] or "App Id: Unknown("..value..")"
end

-- Dissect: App Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.app_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- App Status

lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status = {}

-- Size: App Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.size = 1

-- Parse: App Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.parse = TvbRange.uint

-- Display: App Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.labels = {
  [1] = "App Status: Recovery Service Resumed (1)",
  [2] = "App Status: Recovery Service Not Available (2)",
  [3] = "App Status: Realtime Channel To Indicate Service Non Availability Of A Partition Due To Order Cache Outage (3)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.labels[value] or "App Status: Unknown("..value..")"
end

-- Dissect: App Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.app_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Price: Offer price

lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price = {}

-- Size: Ask Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.size = 8

-- Parse: Ask Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.parse = TvbRange.le_int64

-- Display: Ask Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Ask Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.parse(range)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.translate(raw)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.ask_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Ask Size: Offer quantity

lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_size = {}

-- Size: Ask Size
lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_size.size = 4

-- Parse: Ask Size
lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_size.parse = TvbRange.le_int

-- Display: Ask Size
lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_size.display = function(value)
  return "Ask Size: "..value
end

-- Dissect: Ask Size
lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_size.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_size.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.ask_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auto Cancel: Cancel orders on logout/disconnection of session

lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel = {}

-- Size: Auto Cancel
lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.size = 1

-- Parse: Auto Cancel
lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.parse = TvbRange.uint

-- Display: Auto Cancel
lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.labels = {
  [0] = "Auto Cancel: Do Not Cancel (0)",
  [1] = "Auto Cancel: Conform To Users Configuration (1)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.labels[value] or "Auto Cancel: Unknown("..value..")"
end

-- Dissect: Auto Cancel
lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.auto_cancel, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Auto Rfq Exec Strategy: This field will include the applicable Auto RFQ Execution Strategy ‘Sub
-- LIS Auction with Order Book Sweep or LIS Winner Takes All’ model.

lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy = {}

-- Size: Auto Rfq Exec Strategy
lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.size = 1

-- Parse: Auto Rfq Exec Strategy
lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.parse = TvbRange.uint

-- Display: Auto Rfq Exec Strategy
lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.labels = {
  [1] = "Auto Rfq Exec Strategy: Sub Lis Auction (1)",
  [4] = "Auto Rfq Exec Strategy: Lis Winner Takes All (4)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.labels[value] or "Auto Rfq Exec Strategy: Unknown("..value..")"
end

-- Dissect: Auto Rfq Exec Strategy
lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.auto_rfq_exec_strategy, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Avg Px: Volume Weighted Average Price of all the executions reported so far for an RFQ on the
-- requestor side and it will be the executed price on the quote side.

lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px = {}

-- Size: Avg Px
lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.size = 8

-- Parse: Avg Px
lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.parse = TvbRange.le_int64

-- Display: Avg Px
lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.display = function(value)
  return "Avg Px: "..value
end

-- Translate: Avg Px
lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Avg Px
lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.parse(range)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.translate(raw)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.avg_px, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Id: Unique identifier assigned to the bid side of the quote.

lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id = {}

-- Size: Bid Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.size = 12

-- Display: Bid Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Bid Id: No Value"
  end

  return "Bid Id: "..value
end

-- Dissect: Bid Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Bid Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.bid_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Price

lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price = {}

-- Size: Bid Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.size = 8

-- Parse: Bid Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.parse = TvbRange.le_int64

-- Display: Bid Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Bid Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.parse(range)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.translate(raw)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.bid_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Quantity: Bid quantity.

lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_quantity = {}

-- Size: Bid Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_quantity.size = 4

-- Parse: Bid Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_quantity.parse = TvbRange.le_int

-- Display: Bid Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_quantity.display = function(value)
  return "Bid Quantity: "..value
end

-- Dissect: Bid Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_quantity.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.bid_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Bid Size: Bid quantity

lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_size = {}

-- Size: Bid Size
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_size.size = 4

-- Parse: Bid Size
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_size.parse = TvbRange.le_int

-- Display: Bid Size
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_size.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_size.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.bid_size, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Cancel Reject Reason: Code specifying the reason for the reject.

lseg_millennium_nativetradinggateway_ntgi_v21_3.cancel_reject_reason = {}

-- Size: Cancel Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.cancel_reject_reason.size = 4

-- Parse: Cancel Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.cancel_reject_reason.parse = TvbRange.le_int

-- Display: Cancel Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.cancel_reject_reason.display = function(value)
  return "Cancel Reject Reason: "..value
end

-- Dissect: Cancel Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.cancel_reject_reason.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.cancel_reject_reason.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.cancel_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Capacity: Capacity of the order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity = {}

-- Size: Capacity
lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.size = 1

-- Parse: Capacity
lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.parse = TvbRange.uint

-- Display: Capacity
lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.labels = {
  [1] = "Capacity: Matched Principal Mtch (1)",
  [2] = "Capacity: Dealing On Own Account Deal (2)",
  [3] = "Capacity: Any Other Trading Capacity Aotc (3)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.labels[value] or "Capacity: Unknown("..value..")"
end

-- Dissect: Capacity
lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Clearing Account: Clearing Account Type.

lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account = {}

-- Size: Clearing Account
lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.size = 1

-- Parse: Clearing Account
lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.parse = TvbRange.uint

-- Display: Clearing Account
lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.labels = {
  [1] = "Clearing Account: Client (1)",
  [3] = "Clearing Account: House (3)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.labels[value] or "Clearing Account: Unknown("..value..")"
end

-- Dissect: Clearing Account
lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.clearing_account, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Id: Identifier of the client.

lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id = {}

-- Size: Client Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.size = 4

-- Parse: Client Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.parse = TvbRange.le_uint

-- Display: Client Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.labels = {
  [0] = "Client Id: None (0)",
  [1] = "Client Id: Aggr (1)",
  [2] = "Client Id: Pnal (2)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.labels[value] or "Client Id: Unknown("..value..")"
end

-- Dissect: Client Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.client_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Client Order Id: Client specified identifier of the rejected message if it is available.

lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id = {}

-- Size: Client Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size = 20

-- Display: Client Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Client Order Id: No Value"
  end

  return "Client Order Id: "..value
end

-- Dissect: Client Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Client Order Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.client_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Firm: For Named Models only, the server will stamp the Firm ID of the Requester to send to
-- the Market Maker.

lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_firm = {}

-- Size: Contra Firm
lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_firm.size = 11

-- Display: Contra Firm
lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contra Firm: No Value"
  end

  return "Contra Firm: "..value
end

-- Dissect: Contra Firm
lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_firm.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_firm.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Contra Firm: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.contra_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Order Book: Identifier of the order book of the contra party of an RFQ execution.

lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book = {}

-- Size: Contra Order Book
lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.size = 1

-- Parse: Contra Order Book
lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.parse = TvbRange.uint

-- Display: Contra Order Book
lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.labels = {
  [1] = "Contra Order Book: Regular (1)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.labels[value] or "Contra Order Book: Unknown("..value..")"
end

-- Dissect: Contra Order Book
lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.contra_order_book, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Contra Trader: For Named Models only, the server will stamp the User ID of the Requester to send
-- to the Market Maker.

lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_trader = {}

-- Size: Contra Trader
lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_trader.size = 11

-- Display: Contra Trader
lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_trader.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Contra Trader: No Value"
  end

  return "Contra Trader: "..value
end

-- Dissect: Contra Trader
lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_trader.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_trader.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_trader.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Contra Trader: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.contra_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Counterparty: Counterparty Firm.

lseg_millennium_nativetradinggateway_ntgi_v21_3.counterparty = {}

-- Size: Counterparty
lseg_millennium_nativetradinggateway_ntgi_v21_3.counterparty.size = 11

-- Display: Counterparty
lseg_millennium_nativetradinggateway_ntgi_v21_3.counterparty.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Counterparty: No Value"
  end

  return "Counterparty: "..value
end

-- Dissect: Counterparty
lseg_millennium_nativetradinggateway_ntgi_v21_3.counterparty.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.counterparty.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.counterparty.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Counterparty: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.counterparty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Display Qty: Maximum quantity that may be displayed.

lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty = {}

-- Size: Display Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.size = 4

-- Parse: Display Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.parse = TvbRange.le_int

-- Display: Display Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.display = function(value)
  return "Display Qty: "..value
end

-- Dissect: Display Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.display_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Exec Type: The reason the Execution Report is being sent.

lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type = {}

-- Size: Exec Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.size = 1

-- Parse: Exec Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.parse = TvbRange.string

-- Display: Exec Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.labels = {
  ["0"] = "Exec Type: New (0)",
  ["4"] = "Exec Type: Cancelled (4)",
  ["5"] = "Exec Type: Replaced (5)",
  ["8"] = "Exec Type: Rejected (8)",
  ["C"] = "Exec Type: Expired (C)",
  ["D"] = "Exec Type: Restated (D)",
  ["F"] = "Exec Type: Trade (F)",
  ["H"] = "Exec Type: Trade Cancel (H)",
  ["9"] = "Exec Type: Suspended (9)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.labels[value] or "Exec Type: Unknown("..value..")"
end

-- Dissect: Exec Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.exec_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Price: Value of this fill.

lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price = {}

-- Size: Executed Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.size = 8

-- Parse: Executed Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.parse = TvbRange.le_int64

-- Display: Executed Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.display = function(value)
  return "Executed Price: "..value
end

-- Translate: Executed Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Executed Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.parse(range)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.translate(raw)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.executed_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Qty: Quantity that was executed in this fill.

lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_qty = {}

-- Size: Executed Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_qty.size = 4

-- Parse: Executed Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_qty.parse = TvbRange.le_int

-- Display: Executed Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_qty.display = function(value)
  return "Executed Qty: "..value
end

-- Dissect: Executed Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_qty.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_qty.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_qty.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.executed_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executed Quantity: Quantity executed.

lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_quantity = {}

-- Size: Executed Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_quantity.size = 4

-- Parse: Executed Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_quantity.parse = TvbRange.le_int

-- Display: Executed Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_quantity.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Executing Trader: Identifier of the trading member/participant who made the execution decision.

lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader = {}

-- Size: Executing Trader
lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.size = 4

-- Parse: Executing Trader
lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.parse = TvbRange.le_uint

-- Display: Executing Trader
lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.labels = {
  [3] = "Executing Trader: Client (3)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.labels[value] or "Executing Trader: Unknown("..value..")"
end

-- Dissect: Executing Trader
lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.executing_trader, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Id: Unique ID of the Execution Report.

lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_id = {}

-- Size: Execution Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_id.size = 12

-- Display: Execution Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Execution Id: No Value"
  end

  return "Execution Id: "..value
end

-- Dissect: Execution Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Execution Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Report Order Status: The status of the order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status = {}

-- Size: Execution Report Order Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.size = 1

-- Parse: Execution Report Order Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.parse = TvbRange.uint

-- Display: Execution Report Order Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.labels = {
  [0] = "Execution Report Order Status: New (0)",
  [1] = "Execution Report Order Status: Partially Filled (1)",
  [2] = "Execution Report Order Status: Filled (2)",
  [4] = "Execution Report Order Status: Cancelled (4)",
  [6] = "Execution Report Order Status: Expired (6)",
  [8] = "Execution Report Order Status: Rejected (8)",
  [9] = "Execution Report Order Status: Suspended (9)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.labels[value] or "Execution Report Order Status: Unknown("..value..")"
end

-- Dissect: Execution Report Order Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_report_order_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Report Pegged Exec Inst: The instruction for permissioning to trade against mid-priced
-- pegged orders.

lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst = {}

-- Size: Execution Report Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.size = 1

-- Parse: Execution Report Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.parse = TvbRange.uint

-- Display: Execution Report Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.labels = {
  [1] = "Execution Report Pegged Exec Inst: Permissioned For Execution Against Mid Priced Pegged Orders (1)",
  [2] = "Execution Report Pegged Exec Inst: Not Permissioned For Execution Against Mid Priced Pegged Orders (2)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.labels[value] or "Execution Report Pegged Exec Inst: Unknown("..value..")"
end

-- Dissect: Execution Report Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_report_pegged_exec_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Report Ref Id: Reference to the trade being cancelled or corrected.

lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_ref_id = {}

-- Size: Execution Report Ref Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_ref_id.size = 12

-- Display: Execution Report Ref Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_ref_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Execution Report Ref Id: No Value"
  end

  return "Execution Report Ref Id: "..value
end

-- Dissect: Execution Report Ref Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_ref_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_ref_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_ref_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Execution Report Ref Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_report_ref_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Execution Type

lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type = {}

-- Size: Execution Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.size = 1

-- Parse: Execution Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.parse = TvbRange.string

-- Display: Execution Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.labels = {
  ["4"] = "Execution Type: Cancelled (4)",
  ["C"] = "Execution Type: Expired (C)",
  ["D"] = "Execution Type: Restated (D)",
  ["F"] = "Execution Type: Trade (F)",
  ["H"] = "Execution Type: Trade Cancel (H)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.labels[value] or "Execution Type: Unknown("..value..")"
end

-- Dissect: Execution Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Date Time: This field will indicate the date or the time the order expires on.

lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_date_time = {}

-- Size: Expire Date Time
lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_date_time.size = 4

-- Parse: Expire Date Time
lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_date_time.parse = TvbRange.le_uint

-- Dissect: Expire Date Time
lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_date_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_date_time.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.expire_date_time
  if lseg_millennium_nativetradinggateway_ntgi_v21_3.timestamp_format == 3 then field = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.expire_date_time_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Time: Indicates the date or the time the RFQ expires, in Unix (Posix) time format (number
-- of seconds after 1 January 1970).

lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time = {}

-- Size: Expire Time
lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time.size = 4

-- Parse: Expire Time
lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time.parse = TvbRange.le_uint

-- Dissect: Expire Time
lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.expire_time
  if lseg_millennium_nativetradinggateway_ntgi_v21_3.timestamp_format == 3 then field = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.expire_time_utc end

  if value == 0 then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Expire Time: No Expiry")
    return offset + length, value
  end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Expire Time Milliseconds: Indicates the number of milliseconds to be added to the date or the
-- time the RFQ expires on specified in the ‘Expire Time’ field.

lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds = {}

-- Size: Expire Time Milliseconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.size = 4

-- Parse: Expire Time Milliseconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.parse = TvbRange.le_uint

-- Display: Expire Time Milliseconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.display = function(value)
  return "Expire Time Milliseconds: "..value
end

-- Dissect: Expire Time Milliseconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.expire_time_milliseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Fourth Reserved 8: Reserved for Future use

lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8 = {}

-- Size: Fourth Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8.size = 8

-- Parse: Fourth Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8.parse = TvbRange.bytes

-- Display: Fourth Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8.display = function(value)
  return "Fourth Reserved 8: "..value
end

-- Dissect: Fourth Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.fourth_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Group Id: Specified by the user as order submission.

lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id = {}

-- Size: Group Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.size = 1

-- Parse: Group Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.parse = TvbRange.uint

-- Display: Group Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.display = function(value)
  return "Group Id: "..value
end

-- Dissect: Group Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.group_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Instrument Id: Identifier of the instrument for which the order is submitted.

lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id = {}

-- Size: Instrument Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size = 4

-- Parse: Instrument Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.parse = TvbRange.le_int

-- Display: Instrument Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.instrument_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Investment Decision Maker: Identifier of the trading member/participant who made investment
-- decision.

lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker = {}

-- Size: Investment Decision Maker
lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.size = 4

-- Parse: Investment Decision Maker
lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.parse = TvbRange.le_uint

-- Display: Investment Decision Maker
lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.labels = {
  [0] = "Investment Decision Maker: None (0)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.labels[value] or "Investment Decision Maker: Unknown("..value..")"
end

-- Dissect: Investment Decision Maker
lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.investment_decision_maker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Last Market: Market (Segment MIC) where execution took place.

lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market = {}

-- Size: Last Market
lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.size = 1

-- Parse: Last Market
lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.parse = TvbRange.uint

-- Display: Last Market
lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.labels = {
  [21] = "Last Market: Xlon On Exchange Lse Rm (21)",
  [22] = "Last Market: Xlom On Exchange Non Aim Mtf (22)",
  [23] = "Last Market: Aimx On Exchange Aim Mtf (23)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.labels[value] or "Last Market: Unknown("..value..")"
end

-- Dissect: Last Market
lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.last_market, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Qty: Quantity available for further execution.

lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_qty = {}

-- Size: Leaves Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_qty.size = 4

-- Parse: Leaves Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_qty.parse = TvbRange.le_int

-- Display: Leaves Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_qty.display = function(value)
  return "Leaves Qty: "..value
end

-- Dissect: Leaves Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_qty.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_qty.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_qty.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.leaves_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Leaves Quantity: Remaining quantity of the quote.

lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_quantity = {}

-- Size: Leaves Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_quantity.size = 4

-- Parse: Leaves Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_quantity.parse = TvbRange.le_int

-- Display: Leaves Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_quantity.display = function(value)
  return "Leaves Quantity: "..value
end

-- Dissect: Leaves Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_quantity.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.leaves_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Limit Price: Limit Price.

lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price = {}

-- Size: Limit Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.size = 8

-- Parse: Limit Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.parse = TvbRange.le_int64

-- Display: Limit Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.display = function(value)
  return "Limit Price: "..value
end

-- Translate: Limit Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Limit Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.parse(range)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.translate(raw)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.limit_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Maker: The Market Maker ID who is the owner of the quote.

lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker = {}

-- Size: Market Maker
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker.size = 11

-- Display: Market Maker
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Maker: No Value"
  end

  return "Market Maker: "..value
end

-- Dissect: Market Maker
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Market Maker: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.market_maker, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Maker Firm: The Market Makers’ Firm ID.

lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_firm = {}

-- Size: Market Maker Firm
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_firm.size = 11

-- Display: Market Maker Firm
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_firm.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Maker Firm: No Value"
  end

  return "Market Maker Firm: "..value
end

-- Dissect: Market Maker Firm
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_firm.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_firm.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_firm.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Market Maker Firm: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.market_maker_firm, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Maker Rank: The rank of the market makers the request should be routed to.

lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_rank = {}

-- Size: Market Maker Rank
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_rank.size = 1

-- Parse: Market Maker Rank
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_rank.parse = TvbRange.uint

-- Display: Market Maker Rank
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_rank.display = function(value)
  return "Market Maker Rank: "..value
end

-- Dissect: Market Maker Rank
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_rank.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_rank.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_rank.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_rank.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.market_maker_rank, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Market Makers: Pipe separated list of Firm IDs, if it is required to target this quote request to
-- specific Market Makers.

lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers = {}

-- Size: Market Makers
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.size = 60

-- Display: Market Makers
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Market Makers: No Value"
  end

  return "Market Makers: "..value
end

-- Dissect: Market Makers
lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Market Makers: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.market_makers, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Reject Reason: The code that identifies the reason the order mass cancel was
-- rejected.

lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_reject_reason = {}

-- Size: Mass Cancel Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_reject_reason.size = 4

-- Parse: Mass Cancel Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_reject_reason.parse = TvbRange.le_int

-- Display: Mass Cancel Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_reject_reason.display = function(value)
  return "Mass Cancel Reject Reason: "..value
end

-- Dissect: Mass Cancel Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_reject_reason.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_reject_reason.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_reject_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.mass_cancel_reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Request Type: Type of Mass Cancellation.

lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type = {}

-- Size: Mass Cancel Request Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.size = 1

-- Parse: Mass Cancel Request Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.parse = TvbRange.uint

-- Display: Mass Cancel Request Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.labels = {
  [3] = "Mass Cancel Request Type: All Firm Orders Of An Instrument (3)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.labels[value] or "Mass Cancel Request Type: Unknown("..value..")"
end

-- Dissect: Mass Cancel Request Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.mass_cancel_request_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Mass Cancel Response: Whether the Mass Cancel Request was accepted or rejected.

lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response = {}

-- Size: Mass Cancel Response
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.size = 1

-- Parse: Mass Cancel Response
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.parse = TvbRange.uint

-- Display: Mass Cancel Response
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.labels = {
  [0] = "Mass Cancel Response: Rejected (0)",
  [7] = "Mass Cancel Response: Accepted (7)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.labels[value] or "Mass Cancel Response: Unknown("..value..")"
end

-- Dissect: Mass Cancel Response
lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.mass_cancel_response, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Length: Length of the message from the Message Type field onwards

lseg_millennium_nativetradinggateway_ntgi_v21_3.message_length = {}

-- Size: Message Length
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_length.size = 2

-- Parse: Message Length
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_length.parse = TvbRange.le_int

-- Display: Message Length
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_length.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_length.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_length.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.message_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Type: Type of message

lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type = {}

-- Size: Message Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.size = 1

-- Parse: Message Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.parse = TvbRange.string

-- Display: Message Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.labels = {
  ["A"] = "Message Type: Logon Message (A)",
  ["B"] = "Message Type: Logon Reply Message (B)",
  ["5"] = "Message Type: Logout Message (5)",
  ["0"] = "Message Type: Heartbeat Message (0)",
  ["3"] = "Message Type: Reject Message (3)",
  ["n"] = "Message Type: System Status Message (n)",
  ["D"] = "Message Type: New Order Message (D)",
  ["S"] = "Message Type: New Quote Message (S)",
  ["G"] = "Message Type: Order Cancel Replace Request Message (G)",
  ["F"] = "Message Type: Order Cancel Request Message (F)",
  ["q"] = "Message Type: Order Mass Cancel Request Message (q)",
  ["8"] = "Message Type: Execution Report Message (8)",
  ["9"] = "Message Type: Order Cancel Reject Message (9)",
  ["r"] = "Message Type: Order Mass Cancel Report Message (r)",
  ["a"] = "Message Type: Quote Request Message (a)",
  ["c"] = "Message Type: Quote Status Report Message (c)",
  ["b"] = "Message Type: Quote Request Reject Message (b)",
  ["d"] = "Message Type: Rfq Quote Message (d)",
  ["e"] = "Message Type: Quote Ack Message (e)",
  ["f"] = "Message Type: Quote Response Message (f)",
  ["g"] = "Message Type: Rfq Execution Report Message (g)",
  ["j"] = "Message Type: Business Reject Message (j)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Message Version: Message Version that will be used in this session.

lseg_millennium_nativetradinggateway_ntgi_v21_3.message_version = {}

-- Size: Message Version
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_version.size = 1

-- Parse: Message Version
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_version.parse = TvbRange.uint

-- Display: Message Version
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_version.display = function(value)
  return "Message Version: "..value
end

-- Dissect: Message Version
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_version.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_version.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_version.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.message_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Minimum Quantity: Minimum Execution Size (MES) of an order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity = {}

-- Size: Minimum Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.size = 4

-- Parse: Minimum Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.parse = TvbRange.le_int

-- Display: Minimum Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.display = function(value)
  return "Minimum Quantity: "..value
end

-- Dissect: Minimum Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.minimum_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: Nanosecond portion of the Transact Time

lseg_millennium_nativetradinggateway_ntgi_v21_3.nanoseconds = {}

-- Size: Nanoseconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.nanoseconds.size = 4

-- Parse: Nanoseconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.nanoseconds.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.nanoseconds.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Order Order Sub Type: Whether the order is a pegged order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type = {}

-- Size: New Order Order Sub Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.size = 1

-- Parse: New Order Order Sub Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.parse = TvbRange.uint

-- Display: New Order Order Sub Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.labels = {
  [0] = "New Order Order Sub Type: Order (0)",
  [5] = "New Order Order Sub Type: Pegged Order (5)",
  [51] = "New Order Order Sub Type: Random Peak Size (51)",
  [55] = "New Order Order Sub Type: Offset (55)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.labels[value] or "New Order Order Sub Type: Unknown("..value..")"
end

-- Dissect: New Order Order Sub Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_order_order_sub_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Order Pegged Exec Inst: The instruction for permissioning for any incoming order to trade
-- against mid-priced pegged orders. Value 1 entered for hidden orders is converted to 2.

lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst = {}

-- Size: New Order Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.size = 1

-- Parse: New Order Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.parse = TvbRange.uint

-- Display: New Order Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.labels = {
  [0] = "New Order Pegged Exec Inst: Default (0)",
  [1] = "New Order Pegged Exec Inst: Where Any Incoming Order Is Permitted To Execute Against Mid Priced Pegged Orders In Addition To All Other Order Types (1)",
  [2] = "New Order Pegged Exec Inst: Not Permitted To Execute Against Mid Priced Pegged Orders (2)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.labels[value] or "New Order Pegged Exec Inst: Unknown("..value..")"
end

-- Dissect: New Order Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_order_pegged_exec_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Password

lseg_millennium_nativetradinggateway_ntgi_v21_3.new_password = {}

-- Size: New Password
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_password.size = 25

-- Display: New Password
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "New Password: No Value"
  end

  return "New Password: "..value
end

-- Dissect: New Password
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_password.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_password.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "New Password: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- New Quote Pegged Exec Inst: The instruction for permissioning to trade against mid-priced pegged
-- orders.

lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst = {}

-- Size: New Quote Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.size = 1

-- Parse: New Quote Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.parse = TvbRange.uint

-- Display: New Quote Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.labels = {
  [0] = "New Quote Pegged Exec Inst: Default (0)",
  [1] = "New Quote Pegged Exec Inst: Where Any Incoming Order Is Permitted To Execute Against Mid Priced Pegged Orders In Addition To All Other Order Types (1)",
  [2] = "New Quote Pegged Exec Inst: Not Permitted To Execute Against Mid Priced Pegged Orders (2)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.labels[value] or "New Quote Pegged Exec Inst: Unknown("..value..")"
end

-- Dissect: New Quote Pegged Exec Inst
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_quote_pegged_exec_inst, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Num Of Competitors: The number of competing Respondents (the total number of market maker firms)
-- the quote request has been routed to.

lseg_millennium_nativetradinggateway_ntgi_v21_3.num_of_competitors = {}

-- Size: Num Of Competitors
lseg_millennium_nativetradinggateway_ntgi_v21_3.num_of_competitors.size = 1

-- Parse: Num Of Competitors
lseg_millennium_nativetradinggateway_ntgi_v21_3.num_of_competitors.parse = TvbRange.uint

-- Display: Num Of Competitors
lseg_millennium_nativetradinggateway_ntgi_v21_3.num_of_competitors.display = function(value)
  return "Num Of Competitors: "..value
end

-- Dissect: Num Of Competitors
lseg_millennium_nativetradinggateway_ntgi_v21_3.num_of_competitors.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.num_of_competitors.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.num_of_competitors.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.num_of_competitors.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.num_of_competitors, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Id: Unique identifier assigned to the offer side of the quote.

lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id = {}

-- Size: Offer Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.size = 12

-- Display: Offer Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Offer Id: No Value"
  end

  return "Offer Id: "..value
end

-- Dissect: Offer Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Offer Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.offer_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Price: Offer price.

lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price = {}

-- Size: Offer Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.size = 8

-- Parse: Offer Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.parse = TvbRange.le_int64

-- Display: Offer Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.display = function(value)
  return "Offer Price: "..value
end

-- Translate: Offer Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Offer Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.parse(range)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.translate(raw)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.offer_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offer Quantity: Offer quantity.

lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_quantity = {}

-- Size: Offer Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_quantity.size = 4

-- Parse: Offer Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_quantity.parse = TvbRange.le_int

-- Display: Offer Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_quantity.display = function(value)
  return "Offer Quantity: "..value
end

-- Dissect: Offer Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_quantity.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.offer_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Offset: Offset to the Dynamic Reference Price (in basis points) for ATC TIF orders.

lseg_millennium_nativetradinggateway_ntgi_v21_3.offset = {}

-- Size: Offset
lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.size = 4

-- Parse: Offset
lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.parse = TvbRange.le_int

-- Display: Offset
lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.display = function(value)
  return "Offset: "..value
end

-- Dissect: Offset
lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.offset, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Book

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book = {}

-- Size: Order Book
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.size = 1

-- Parse: Order Book
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.parse = TvbRange.uint

-- Display: Order Book
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.labels = {
  [11] = "Order Book: Rfq Trades (11)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.labels[value] or "Order Book: Unknown("..value..")"
end

-- Dissect: Order Book
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_book, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Capacity: Capacity of the RFQ.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity = {}

-- Size: Order Capacity
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.size = 1

-- Parse: Order Capacity
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.parse = TvbRange.uint

-- Display: Order Capacity
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.labels = {
  [1] = "Order Capacity: Matched Principal Mtch (1)",
  [2] = "Order Capacity: Dealing On Own Account Deal (2)",
  [3] = "Order Capacity: Any Other Trading Capacity Aotc (3)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.labels[value] or "Order Capacity: Unknown("..value..")"
end

-- Dissect: Order Capacity
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_capacity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Id: Unique identifier of the order assigned by the matching system.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id = {}

-- Size: Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.size = 12

-- Display: Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Order Id: No Value"
  end

  return "Order Id: "..value
end

-- Dissect: Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Order Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Mass Cancel Request Order Sub Type: Whether cancellation should apply to orders or quotes.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type = {}

-- Size: Order Mass Cancel Request Order Sub Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.size = 1

-- Parse: Order Mass Cancel Request Order Sub Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.parse = TvbRange.uint

-- Display: Order Mass Cancel Request Order Sub Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.labels = {
  [0] = "Order Mass Cancel Request Order Sub Type: Order (0)",
  [3] = "Order Mass Cancel Request Order Sub Type: Quote (3)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.labels[value] or "Order Mass Cancel Request Order Sub Type: Unknown("..value..")"
end

-- Dissect: Order Mass Cancel Request Order Sub Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_mass_cancel_request_order_sub_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Qty: Total order quantity.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty = {}

-- Size: Order Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.size = 4

-- Parse: Order Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.parse = TvbRange.le_int

-- Display: Order Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.display = function(value)
  return "Order Qty: "..value
end

-- Dissect: Order Qty
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_qty, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Quantity: Quantity that the Requester is expecting to trade.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity = {}

-- Size: Order Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.size = 4

-- Parse: Order Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.parse = TvbRange.le_int

-- Display: Order Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.display = function(value)
  return "Order Quantity: "..value
end

-- Dissect: Order Quantity
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_quantity, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Reject Code: Code specifying the reason for the reject or the expiry.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_reject_code = {}

-- Size: Order Reject Code
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_reject_code.size = 4

-- Parse: Order Reject Code
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_reject_code.parse = TvbRange.le_int

-- Display: Order Reject Code
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_reject_code.display = function(value)
  return "Order Reject Code: "..value
end

-- Dissect: Order Reject Code
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_reject_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_reject_code.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_reject_code.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Order Type: Type of order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type = {}

-- Size: Order Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.size = 1

-- Parse: Order Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.parse = TvbRange.uint

-- Display: Order Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.labels = {
  [1] = "Order Type: Market (1)",
  [2] = "Order Type: Limit (2)",
  [3] = "Order Type: Stop (3)",
  [4] = "Order Type: Stop Limit (4)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.labels[value] or "Order Type: Unknown("..value..")"
end

-- Dissect: Order Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Original Client Order Id: Client Order ID of the order being amended.

lseg_millennium_nativetradinggateway_ntgi_v21_3.original_client_order_id = {}

-- Size: Original Client Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.original_client_order_id.size = 20

-- Display: Original Client Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.original_client_order_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Original Client Order Id: No Value"
  end

  return "Original Client Order Id: "..value
end

-- Dissect: Original Client Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.original_client_order_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.original_client_order_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.original_client_order_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Original Client Order Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.original_client_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Owner Type: Optional identification (non-public).

lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type = {}

-- Size: Owner Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.size = 1

-- Parse: Owner Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.parse = TvbRange.uint

-- Display: Owner Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.labels = {
  [0] = "Owner Type: Default (0)",
  [1] = "Owner Type: Retail Investor (1)",
  [2] = "Owner Type: Retail Liquidity Provider (2)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.labels[value] or "Owner Type: Unknown("..value..")"
end

-- Dissect: Owner Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.owner_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Partition Id: The server will stamp the identifier of the matching partition for the instrument

lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id = {}

-- Size: Partition Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.size = 1

-- Parse: Partition Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.parse = TvbRange.uint

-- Display: Partition Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.display = function(value)
  return "Partition Id: "..value
end

-- Dissect: Partition Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.partition_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Passive Only Order: Order level parameter to allow clients to specify that they would like their
-- order to rest prior to execution, with flexibility for visible orders to rest at a specified
-- price level on the book.

lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order = {}

-- Size: Passive Only Order
lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.size = 1

-- Parse: Passive Only Order
lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.parse = TvbRange.uint

-- Display: Passive Only Order
lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.labels = {
  [0] = "Passive Only Order: No Constraint (0)",
  [99] = "Passive Only Order: Only Accept Order If It Will Not Match With Visible Contra Order Otherwise Expire Order (99)",
  [100] = "Passive Only Order: Only Accept Order If Setting New Visible Bbo Otherwise Expire Order (100)",
  [1] = "Passive Only Order: Only Accept Order If Setting New Bbo Or Joining Existing Bbo Otherwise Expire Order (1)",
  [2] = "Passive Only Order: Only Accept Order If Will Be At Bbo Or Within One Visible Price Point Otherwise Expire Order (2)",
  [3] = "Passive Only Order: Only Accept Order If Will Be At Bbo Or Within Two Visible Price Points Otherwise Expire Order (3)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.labels[value] or "Passive Only Order: Unknown("..value..")"
end

-- Dissect: Passive Only Order
lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.passive_only_order, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password

lseg_millennium_nativetradinggateway_ntgi_v21_3.password = {}

-- Size: Password
lseg_millennium_nativetradinggateway_ntgi_v21_3.password.size = 25

-- Display: Password
lseg_millennium_nativetradinggateway_ntgi_v21_3.password.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password: No Value"
  end

  return "Password: "..value
end

-- Dissect: Password
lseg_millennium_nativetradinggateway_ntgi_v21_3.password.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.password.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.password.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.password, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Password Expiry Day Count: The number of days before the password will expire

lseg_millennium_nativetradinggateway_ntgi_v21_3.password_expiry_day_count = {}

-- Size: Password Expiry Day Count
lseg_millennium_nativetradinggateway_ntgi_v21_3.password_expiry_day_count.size = 30

-- Display: Password Expiry Day Count
lseg_millennium_nativetradinggateway_ntgi_v21_3.password_expiry_day_count.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Password Expiry Day Count: No Value"
  end

  return "Password Expiry Day Count: "..value
end

-- Dissect: Password Expiry Day Count
lseg_millennium_nativetradinggateway_ntgi_v21_3.password_expiry_day_count.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.password_expiry_day_count.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.password_expiry_day_count.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Password Expiry Day Count: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.password_expiry_day_count, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Price: Limit Price.

lseg_millennium_nativetradinggateway_ntgi_v21_3.price = {}

-- Size: Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.price.size = 8

-- Parse: Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.price.parse = TvbRange.le_int64

-- Display: Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_nativetradinggateway_ntgi_v21_3.price.parse(range)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.price.translate(raw)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Private Quote

lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote = {}

-- Size: Private Quote
lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.size = 1

-- Parse: Private Quote
lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.parse = TvbRange.uint

-- Display: Private Quote
lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.labels = {
  [2] = "Private Quote: Private Quote (2)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.labels[value] or "Private Quote: Unknown("..value..")"
end

-- Dissect: Private Quote
lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.private_quote, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Public Order Id: Maintained by matching engine, will be unique for each replenishment of a
-- particular iceberg order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.public_order_id = {}

-- Size: Public Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.public_order_id.size = 12

-- Display: Public Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.public_order_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Public Order Id: No Value"
  end

  return "Public Order Id: "..value
end

-- Dissect: Public Order Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.public_order_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.public_order_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.public_order_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Public Order Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.public_order_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Ack Status

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status = {}

-- Size: Quote Ack Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.size = 1

-- Parse: Quote Ack Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.parse = TvbRange.uint

-- Display: Quote Ack Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.labels = {
  [1] = "Quote Ack Status: Accepted (1)",
  [2] = "Quote Ack Status: Rejected (2)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.labels[value] or "Quote Ack Status: Unknown("..value..")"
end

-- Dissect: Quote Ack Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_ack_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Msg Id: Identifier specified by the client in the RFQ modification/cancellation/execution
-- request.

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id = {}

-- Size: Quote Msg Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.size = 20

-- Display: Quote Msg Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quote Msg Id: No Value"
  end

  return "Quote Msg Id: "..value
end

-- Dissect: Quote Msg Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Msg Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_msg_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Req Id: Client specified identifier of the RFQ.

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id = {}

-- Size: Quote Req Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.size = 10

-- Display: Quote Req Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Quote Req Id: No Value"
  end

  return "Quote Req Id: "..value
end

-- Dissect: Quote Req Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Quote Req Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_req_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Request Type: Indicates the type of Quote Request

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type = {}

-- Size: Quote Request Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.size = 1

-- Parse: Quote Request Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.parse = TvbRange.uint

-- Display: Quote Request Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.labels = {
  [0] = "Quote Request Type: Manual Named If Any Market Maker I Ds Are Specified Else Anonymous (0)",
  [1] = "Quote Request Type: Automatic Named If Any Market Maker I Ds Are Specified Else Anonymous (1)",
  [2] = "Quote Request Type: Manual Named (2)",
  [3] = "Quote Request Type: Manual Anonymous (3)",
  [4] = "Quote Request Type: Automatic Named (4)",
  [5] = "Quote Request Type: Automatic Anonymous (5)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.labels[value] or "Quote Request Type: Unknown("..value..")"
end

-- Dissect: Quote Request Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_request_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Resp Type

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type = {}

-- Size: Quote Resp Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.size = 1

-- Parse: Quote Resp Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.parse = TvbRange.uint

-- Display: Quote Resp Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.labels = {
  [1] = "Quote Resp Type: Hit Lift (1)",
  [3] = "Quote Resp Type: Expired (3)",
  [7] = "Quote Resp Type: End Trade (7)",
  [8] = "Quote Resp Type: Timed Out (8)",
  [11] = "Quote Resp Type: Cancelled (11)",
  [100] = "Quote Resp Type: Replace (100)",
  [101] = "Quote Resp Type: Executable (101)",
  [102] = "Quote Resp Type: Make Rfq Quotes Public (102)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.labels[value] or "Quote Resp Type: Unknown("..value..")"
end

-- Dissect: Quote Resp Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_resp_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Quote Status

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status = {}

-- Size: Quote Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.size = 1

-- Parse: Quote Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.parse = TvbRange.uint

-- Display: Quote Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.labels = {
  [1] = "Quote Status: Accepted (1)",
  [2] = "Quote Status: Rejected (2)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.labels[value] or "Quote Status: Unknown("..value..")"
end

-- Dissect: Quote Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reason: Reason for the logout.

lseg_millennium_nativetradinggateway_ntgi_v21_3.reason = {}

-- Size: Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.reason.size = 20

-- Display: Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.reason.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Reason: No Value"
  end

  return "Reason: "..value
end

-- Dissect: Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reason.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Reason: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Code: Code specifying the reason for the reject.

lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code = {}

-- Size: Reject Code
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.size = 4

-- Parse: Reject Code
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.parse = TvbRange.le_int

-- Display: Reject Code
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.labels = {
  [0] = "Reject Code: Accepted (0)",
  [1] = "Reject Code: Invalid User Or Credentials (1)",
  [2] = "Reject Code: User Already Logged In (2)",
  [9903] = "Reject Code: Concurrent Login Limit Reached (9903)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.labels[value] or "Reject Code: Unknown("..value..")"
end

-- Dissect: Reject Code
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reject_code, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reject Reason: Reject Reason.

lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_reason = {}

-- Size: Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_reason.size = 30

-- Display: Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_reason.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Reject Reason: No Value"
  end

  return "Reject Reason: "..value
end

-- Dissect: Reject Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_reason.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_reason.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Reject Reason: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reject_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rejected Message Type: Message type of the rejected message.

lseg_millennium_nativetradinggateway_ntgi_v21_3.rejected_message_type = {}

-- Size: Rejected Message Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.rejected_message_type.size = 1

-- Parse: Rejected Message Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.rejected_message_type.parse = TvbRange.string

-- Display: Rejected Message Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.rejected_message_type.display = function(value)
  return "Rejected Message Type: "..value
end

-- Dissect: Rejected Message Type
lseg_millennium_nativetradinggateway_ntgi_v21_3.rejected_message_type.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.rejected_message_type.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.rejected_message_type.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.rejected_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rejected_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 1: This will always be zero (0).

lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1 = {}

-- Size: Reserved 1
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.size = 1

-- Parse: Reserved 1
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 10: Reserved for future use

lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10 = {}

-- Size: Reserved 10
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.size = 10

-- Parse: Reserved 10
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 14: Reserved for future use

lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14 = {}

-- Size: Reserved 14
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14.size = 14

-- Parse: Reserved 14
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14.parse = TvbRange.bytes

-- Display: Reserved 14
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14.display = function(value)
  return "Reserved 14: "..value
end

-- Dissect: Reserved 14
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_14, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 16: Reserved For Future Use

lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16 = {}

-- Size: Reserved 16
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16.size = 16

-- Parse: Reserved 16
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 23: Reserved For Future Use

lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23 = {}

-- Size: Reserved 23
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23.size = 23

-- Parse: Reserved 23
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23.parse = TvbRange.bytes

-- Display: Reserved 23
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23.display = function(value)
  return "Reserved 23: "..value
end

-- Dissect: Reserved 23
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_23, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 4: Reserved for future use.

lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4 = {}

-- Size: Reserved 4
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4.size = 4

-- Parse: Reserved 4
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 5: Reserved for future use

lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5 = {}

-- Size: Reserved 5
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5.size = 5

-- Parse: Reserved 5
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5.parse = TvbRange.bytes

-- Display: Reserved 5
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5.display = function(value)
  return "Reserved 5: "..value
end

-- Dissect: Reserved 5
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_5, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 7: Reserved for future use.

lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7 = {}

-- Size: Reserved 7
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.size = 7

-- Parse: Reserved 7
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.parse = TvbRange.bytes

-- Display: Reserved 7
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.display = function(value)
  return "Reserved 7: "..value
end

-- Dissect: Reserved 7
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_7, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 8: Reserved for Future use

lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8 = {}

-- Size: Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.size = 8

-- Parse: Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Restatement Reason: Reason order was restated or cancelled.

lseg_millennium_nativetradinggateway_ntgi_v21_3.restatement_reason = {}

-- Size: Restatement Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.restatement_reason.size = 1

-- Parse: Restatement Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.restatement_reason.parse = TvbRange.uint

-- Display: Restatement Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.restatement_reason.display = function(value)
  return "Restatement Reason: "..value
end

-- Dissect: Restatement Reason
lseg_millennium_nativetradinggateway_ntgi_v21_3.restatement_reason.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.restatement_reason.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.restatement_reason.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.restatement_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.restatement_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfq Disclose Side: Instructs the system whether to disclose the side of the request as stated in
-- the Side field to the market makers or not.

lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side = {}

-- Size: Rfq Disclose Side
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.size = 1

-- Parse: Rfq Disclose Side
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.parse = TvbRange.uint

-- Display: Rfq Disclose Side
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.labels = {
  [0] = "Rfq Disclose Side: Do Not Disclose (0)",
  [1] = "Rfq Disclose Side: Disclose (1)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.labels[value] or "Rfq Disclose Side: Unknown("..value..")"
end

-- Dissect: Rfq Disclose Side
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_disclose_side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfq Execution Delay: The minimum number of seconds from the time of RFQ submission to be elapsed
-- for the RFQ execution to be triggered automatically.

lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_delay = {}

-- Size: Rfq Execution Delay
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_delay.size = 1

-- Parse: Rfq Execution Delay
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_delay.parse = TvbRange.uint

-- Display: Rfq Execution Delay
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_delay.display = function(value)
  return "Rfq Execution Delay: "..value
end

-- Dissect: Rfq Execution Delay
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_delay.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_delay.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_delay.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_delay.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_execution_delay, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfq Execution Report Order Status

lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status = {}

-- Size: Rfq Execution Report Order Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.size = 1

-- Parse: Rfq Execution Report Order Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.parse = TvbRange.uint

-- Display: Rfq Execution Report Order Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.labels = {
  [1] = "Rfq Execution Report Order Status: P Fill (1)",
  [2] = "Rfq Execution Report Order Status: Fill (2)",
  [4] = "Rfq Execution Report Order Status: Cancelled (4)",
  [6] = "Rfq Execution Report Order Status: Expired (6)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.labels[value] or "Rfq Execution Report Order Status: Unknown("..value..")"
end

-- Dissect: Rfq Execution Report Order Status
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_execution_report_order_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfq Id: Identifier of the initial RFQ by the Requester.

lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id = {}

-- Size: Rfq Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size = 10

-- Display: Rfq Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Rfq Id: No Value"
  end

  return "Rfq Id: "..value
end

-- Dissect: Rfq Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Rfq Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Rfq Min Quotes: The minimum number of market maker quotes to be available for the RFQ execution
-- to be triggered automatically.

lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_min_quotes = {}

-- Size: Rfq Min Quotes
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_min_quotes.size = 1

-- Parse: Rfq Min Quotes
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_min_quotes.parse = TvbRange.uint

-- Display: Rfq Min Quotes
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_min_quotes.display = function(value)
  return "Rfq Min Quotes: "..value
end

-- Dissect: Rfq Min Quotes
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_min_quotes.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_min_quotes.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_min_quotes.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_min_quotes.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_min_quotes, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 1: This will always be zero (0).

lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1 = {}

-- Size: Second Reserved 1
lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.size = 1

-- Parse: Second Reserved 1
lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Second Reserved 8: Reserved for Future use

lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8 = {}

-- Size: Second Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8.size = 8

-- Parse: Second Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: Seconds elapsed since midnight 1 January 1970 UTC, not counting leap seconds

lseg_millennium_nativetradinggateway_ntgi_v21_3.seconds = {}

-- Size: Seconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.seconds.size = 4

-- Parse: Seconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.seconds.parse = TvbRange.le_uint

-- Dissect: Seconds
lseg_millennium_nativetradinggateway_ntgi_v21_3.seconds.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.seconds.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.seconds
  if lseg_millennium_nativetradinggateway_ntgi_v21_3.timestamp_format == 3 then field = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Segment: The segment for which the orders will be cancelled.

lseg_millennium_nativetradinggateway_ntgi_v21_3.segment = {}

-- Size: Segment
lseg_millennium_nativetradinggateway_ntgi_v21_3.segment.size = 4

-- Display: Segment
lseg_millennium_nativetradinggateway_ntgi_v21_3.segment.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Segment: No Value"
  end

  return "Segment: "..value
end

-- Dissect: Segment
lseg_millennium_nativetradinggateway_ntgi_v21_3.segment.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.segment.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.segment.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Segment: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.segment, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence No: Sequence number of the message.

lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no = {}

-- Size: Sequence No
lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.size = 4

-- Parse: Sequence No
lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.parse = TvbRange.le_int

-- Display: Sequence No
lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.display = function(value)
  return "Sequence No: "..value
end

-- Dissect: Sequence No
lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.sequence_no, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: The server will stamp the message sequence number of the matching partition.

lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number = {}

-- Size: Sequence Number
lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.size = 4

-- Parse: Sequence Number
lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.parse = TvbRange.le_int

-- Display: Sequence Number
lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Side: Side of the order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.side = {}

-- Size: Side
lseg_millennium_nativetradinggateway_ntgi_v21_3.side.size = 1

-- Parse: Side
lseg_millennium_nativetradinggateway_ntgi_v21_3.side.parse = TvbRange.uint

-- Display: Side
lseg_millennium_nativetradinggateway_ntgi_v21_3.side.labels = {
  [0] = "Side: None (0)",
  [1] = "Side: Buy (1)",
  [2] = "Side: Sell (2)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.side.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
lseg_millennium_nativetradinggateway_ntgi_v21_3.side.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.side, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Of Message: Indicates the start of the message; always the binary value 2

lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message = {}

-- Size: Start Of Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.size = 1

-- Parse: Start Of Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.parse = TvbRange.int

-- Display: Start Of Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.display = function(value)
  if value == 2 then
    return "Start Of Message: Start (2)"
  end

  return "Start Of Message: Unknown("..value..")"
end

-- Dissect: Start Of Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.start_of_message, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Stop Price: Stop price.

lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price = {}

-- Size: Stop Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.size = 8

-- Parse: Stop Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.parse = TvbRange.le_int64

-- Display: Stop Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.display = function(value)
  return "Stop Price: "..value
end

-- Translate: Stop Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Stop Price
lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.size
  local range = buffer(offset, length)
  local raw = lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.parse(range)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.translate(raw)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.stop_price, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Third Reserved 8: Reserved for Future use

lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8 = {}

-- Size: Third Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8.size = 8

-- Parse: Third Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8.parse = TvbRange.bytes

-- Display: Third Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8.display = function(value)
  return "Third Reserved 8: "..value
end

-- Dissect: Third Reserved 8
lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8.parse(range):tohex(false, " ")
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.third_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Tif: Time qualifier of the order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.tif = {}

-- Size: Tif
lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.size = 1

-- Parse: Tif
lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.parse = TvbRange.uint

-- Display: Tif
lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.labels = {
  [0] = "Tif: Day (0)",
  [3] = "Tif: Immediate Or Cancel Ioc (3)",
  [4] = "Tif: Fill Or Kill Fok (4)",
  [5] = "Tif: At The Opening Opg (5)",
  [6] = "Tif: Good Till Date Gtd (6)",
  [8] = "Tif: Good Till Time Gtt (8)",
  [10] = "Tif: At The Close Atc (10)",
  [12] = "Tif: Closing Price Cross Cpx (12)",
  [50] = "Tif: Good For Auction Gfa (50)",
  [51] = "Tif: Good For Intraday Auction Gfx (51)",
  [52] = "Tif: Good For Scheduled Auction Gfs (52)",
  [54] = "Tif: Auction Volume Discovery Avd (54)",
  [55] = "Tif: Auction Volume Close Avc (55)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.labels[value] or "Tif: Unknown("..value..")"
end

-- Dissect: Tif
lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.tif, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Liquidity Indicator: Whether the order added or removed liquidity.

lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator = {}

-- Size: Trade Liquidity Indicator
lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.size = 1

-- Parse: Trade Liquidity Indicator
lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.parse = TvbRange.string

-- Display: Trade Liquidity Indicator
lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.labels = {
  ["A"] = "Trade Liquidity Indicator: Added Liquidity (A)",
  ["R"] = "Trade Liquidity Indicator: Removed Liquidity (R)",
  ["C"] = "Trade Liquidity Indicator: Auction (C)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.labels[value] or "Trade Liquidity Indicator: Unknown("..value..")"
end

-- Dissect: Trade Liquidity Indicator
lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.trade_liquidity_indicator, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trade Match Id: Identifier of the trade.

lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id = {}

-- Size: Trade Match Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.size = 8

-- Parse: Trade Match Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.parse = TvbRange.le_uint64

-- Display: Trade Match Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.display = function(value)
  return "Trade Match Id: "..value
end

-- Dissect: Trade Match Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.trade_match_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Trader Id: Optional Trader ID that clients may submit

lseg_millennium_nativetradinggateway_ntgi_v21_3.trader_id = {}

-- Size: Trader Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.trader_id.size = 11

-- Display: Trader Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.trader_id.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Trader Id: No Value"
  end

  return "Trader Id: "..value
end

-- Dissect: Trader Id
lseg_millennium_nativetradinggateway_ntgi_v21_3.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.trader_id.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.trader_id.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "Trader Id: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.trader_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Type Of Trade: Indicates whether the executed portion of a passive order during continuous
-- trading session is visible or hidden.

lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade = {}

-- Size: Type Of Trade
lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.size = 1

-- Parse: Type Of Trade
lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.parse = TvbRange.uint

-- Display: Type Of Trade
lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.labels = {
  [0] = "Type Of Trade: Visible (0)",
  [1] = "Type Of Trade: Hidden (1)",
  [2] = "Type Of Trade: Not Specified For Aggressive Side Auction Trades And Rfq Trades (2)",
}

lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.display = function(value)
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.labels[value] or "Type Of Trade: Unknown("..value..")"
end

-- Dissect: Type Of Trade
lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.size
  local range = buffer(offset, length)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.type_of_trade, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- User Name

lseg_millennium_nativetradinggateway_ntgi_v21_3.user_name = {}

-- Size: User Name
lseg_millennium_nativetradinggateway_ntgi_v21_3.user_name.size = 25

-- Display: User Name
lseg_millennium_nativetradinggateway_ntgi_v21_3.user_name.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "User Name: No Value"
  end

  return "User Name: "..value
end

-- Dissect: User Name
lseg_millennium_nativetradinggateway_ntgi_v21_3.user_name.dissect = function(buffer, offset, packet, parent)
  local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.user_name.size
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

  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.user_name.display(value, buffer, offset, packet, parent)

  -- Holds no value when its first byte is a null character
  if range:range(0, 1):uint() == 0 then
    display = "User Name: No Value"
  end

  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.user_name, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Lseg Millennium NativeTradingGateway Ntgi 21.3
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Transact Time: Composite

lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time = {}

-- Size: Transact Time
lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.seconds.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.nanoseconds.size

-- Display: Transact Time
lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.display = function(packet, parent, value)
  -- Check null value
  if value == nil then
    return "No Value"

  end

  -- Parse unix nanosecond timestamp
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  local format = lseg_millennium_nativetradinggateway_ntgi_v21_3.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return os.date(format, seconds)..string.format("%09d", nanoseconds)
end

-- Dissect Fields: Transact Time
lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: 4 Byte Unsigned Fixed Width Integer
  index, seconds = lseg_millennium_nativetradinggateway_ntgi_v21_3.seconds.dissect(buffer, index, packet, parent)

  -- Nanoseconds: 4 Byte Unsigned Fixed Width Integer
  index, nanoseconds = lseg_millennium_nativetradinggateway_ntgi_v21_3.nanoseconds.dissect(buffer, index, packet, parent)

  -- Composite value
  local transact_time = UInt64.new(seconds) * 1000000000 + nanoseconds

  return index, transact_time
end

-- Dissect: Transact Time
lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- An absolute time item carries its value from the moment it is created,
    -- so the parts are read here rather than taken from the fields below it
    local seconds = buffer(offset, 4):le_uint()
    local nanoseconds = buffer(offset + 4, 4):le_uint()
    local length = lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.size
    -- The preference picks the field declared in its time base
    local field = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.transact_time_utc
    if lseg_millennium_nativetradinggateway_ntgi_v21_3.timestamp_format == 2 then field = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.transact_time end
    parent = tree.add(parent, field, buffer(offset, length), NSTime.new(seconds, nanoseconds))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.fields(buffer, offset, packet, parent)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Business Reject Message: Indicates that an application message could not be processed.

lseg_millennium_nativetradinggateway_ntgi_v21_3.business_reject_message = {}

-- Size: Business Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.business_reject_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.size

-- Display: Business Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.business_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Business Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.business_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- App Id: UInt8
  index, app_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.dissect(buffer, index, packet, parent)

  -- Sequence No: Int32
  index, sequence_no = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.dissect(buffer, index, packet, parent)

  -- Reject Code: Int32
  index, reject_code = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.dissect(buffer, index, packet, parent)

  -- Client Order Id: String
  index, client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: String
  index, order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.dissect(buffer, index, packet, parent)

  -- Transact Time: Struct of 2 fields
  index, transact_time = lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.dissect(buffer, index, packet, parent)

  -- Reserved 10: String
  if show.padding then
    index, reserved_10 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.size
  end

  return index
end

-- Dissect: Business Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.business_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.business_reject_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.business_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.business_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.business_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Waiver Flags: Pre-trade waiver flags

lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags = {}

-- Size: Waiver Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.size = 1

-- Parse: Waiver Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.parse = TvbRange.le_uint

-- Display: Waiver Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Ilqd flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Ilqd"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Waiver Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.bits = function(range, value, packet, parent)

  -- Reserved 02: 3 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_02, range, value)

  -- Ilqd: 1 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.ilqd, range, value)

  -- Reserved 47: 4 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_47, range, value)
end

-- Dissect: Waiver Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.size
  local range = buffer(offset, size)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.waiver_flags, range, display)

  if show.structs then
    lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Rfq Execution Report Message: Allows the system to notify the Requester and the Market Maker
-- about a trade or the status of the quote.

lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_message = {}

-- Size: Rfq Execution Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.side.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_quantity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_quantity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_firm.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_ref_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.size

-- Display: Rfq Execution Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rfq Execution Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Partition Id: UInt8
  index, partition_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: Int32
  index, sequence_number = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Execution Id: String
  index, execution_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_id.dissect(buffer, index, packet, parent)

  -- Rfq Id: String
  index, rfq_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.dissect(buffer, index, packet, parent)

  -- Order Id: String
  index, order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.dissect(buffer, index, packet, parent)

  -- Execution Type: Alpha
  index, execution_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_type.dissect(buffer, index, packet, parent)

  -- Trade Match Id: UInt64
  index, trade_match_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.dissect(buffer, index, packet, parent)

  -- Side: UInt8
  index, side = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Int32
  index, executed_quantity = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_quantity.dissect(buffer, index, packet, parent)

  -- Executed Price: Price
  index, executed_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.dissect(buffer, index, packet, parent)

  -- Transact Time: Struct of 2 fields
  index, transact_time = lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.dissect(buffer, index, packet, parent)

  -- Reserved 8: UInt64
  if show.padding then
    index, reserved_8 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.size
  end

  -- Second Reserved 8: UInt64
  if show.padding then
    index, second_reserved_8 = lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_8.size
  end

  -- Rfq Execution Report Order Status: UInt8
  index, rfq_execution_report_order_status = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_order_status.dissect(buffer, index, packet, parent)

  -- Leaves Quantity: Int32
  index, leaves_quantity = lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_quantity.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Third Reserved 8: UInt64
  if show.padding then
    index, third_reserved_8 = lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.third_reserved_8.size
  end

  -- Fourth Reserved 8: UInt64
  if show.padding then
    index, fourth_reserved_8 = lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.fourth_reserved_8.size
  end

  -- Contra Firm: String
  index, contra_firm = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_firm.dissect(buffer, index, packet, parent)

  -- Capacity: UInt8
  index, capacity = lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.dissect(buffer, index, packet, parent)

  -- Clearing Account: UInt8
  index, clearing_account = lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.dissect(buffer, index, packet, parent)

  -- Waiver Flags: Struct of 3 fields
  index, waiver_flags = lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags.dissect(buffer, index, packet, parent)

  -- Execution Report Ref Id: String
  index, execution_report_ref_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_ref_id.dissect(buffer, index, packet, parent)

  -- Contra Order Book: UInt8
  index, contra_order_book = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_order_book.dissect(buffer, index, packet, parent)

  -- Avg Px: Price
  index, avg_px = lseg_millennium_nativetradinggateway_ntgi_v21_3.avg_px.dissect(buffer, index, packet, parent)

  -- Last Market: UInt8
  index, last_market = lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.dissect(buffer, index, packet, parent)

  -- Reserved 7: String
  if show.padding then
    index, reserved_7 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.size
  end

  return index
end

-- Dissect: Rfq Execution Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_execution_report_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Response Message: Carries an RFQ response. Sent by the Requester to execute or cancel an
-- RFQ Quote, and by the server to report quote and RFQ status.

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_response_message = {}

-- Size: Quote Response Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_response_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.side.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.size

-- Display: Quote Response Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Response Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Partition Id: UInt8
  index, partition_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: Int32
  index, sequence_number = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Quote Msg Id: String
  index, quote_msg_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.dissect(buffer, index, packet, parent)

  -- Rfq Id: String
  index, rfq_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.dissect(buffer, index, packet, parent)

  -- Quote Resp Type: UInt8
  index, quote_resp_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_resp_type.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: UInt8
  index, side = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.dissect(buffer, index, packet, parent)

  -- Order Quantity: Int32
  index, order_quantity = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.dissect(buffer, index, packet, parent)

  -- Limit Price: Price
  index, limit_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.dissect(buffer, index, packet, parent)

  -- Order Book: UInt8
  index, order_book = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.dissect(buffer, index, packet, parent)

  -- Bid Id: String
  index, bid_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.dissect(buffer, index, packet, parent)

  -- Offer Id: String
  index, offer_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.dissect(buffer, index, packet, parent)

  -- Capacity: UInt8
  index, capacity = lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.dissect(buffer, index, packet, parent)

  -- Clearing Account: UInt8
  index, clearing_account = lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.dissect(buffer, index, packet, parent)

  -- Reserved 8: UInt64
  if show.padding then
    index, reserved_8 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_8.size
  end

  return index
end

-- Dissect: Quote Response Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_response_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Ack Message: Allows the server to acknowledge a new or modified RFQ Quote to the Market
-- Maker.

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_message = {}

-- Size: Quote Ack Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.size

-- Display: Quote Ack Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Ack Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Partition Id: UInt8
  index, partition_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: Int32
  index, sequence_number = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Quote Msg Id: String
  index, quote_msg_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.dissect(buffer, index, packet, parent)

  -- Rfq Id: String
  index, rfq_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.dissect(buffer, index, packet, parent)

  -- Bid Id: String
  index, bid_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.dissect(buffer, index, packet, parent)

  -- Offer Id: String
  index, offer_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.dissect(buffer, index, packet, parent)

  -- Quote Ack Status: UInt8
  index, quote_ack_status = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_status.dissect(buffer, index, packet, parent)

  -- Reject Code: Int32
  index, reject_code = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.dissect(buffer, index, packet, parent)

  -- Order Book: UInt8
  index, order_book = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Ack Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_ack_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Party Role Qualifiers: Further qualification for the Client Id, Investment Decision Maker and
-- Executing Trader identifiers

lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers = {}

-- Size: Party Role Qualifiers
lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.size = 1

-- Parse: Party Role Qualifiers
lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.parse = TvbRange.le_uint

-- Display: Party Role Qualifiers
lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.display = function(range, value, packet, parent)
  local flags = {}

  -- Client Id Qualifier: 2 Bits
  flags[#flags + 1] = "Client Id Qualifier: "..bit.rshift(bit.band(value, 0x03), 0)
  -- Investor Information Qualifier: 2 Bits
  flags[#flags + 1] = "Investor Information Qualifier: "..bit.rshift(bit.band(value, 0x0C), 2)
  -- Executing Trader Qualifier: 2 Bits
  flags[#flags + 1] = "Executing Trader Qualifier: "..bit.rshift(bit.band(value, 0x30), 4)

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Party Role Qualifiers
lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.bits = function(range, value, packet, parent)

  -- Client Id Qualifier: 2 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.client_id_qualifier, range, value)

  -- Investor Information Qualifier: 2 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.investor_information_qualifier, range, value)

  -- Executing Trader Qualifier: 2 Bit Unsigned Fixed Width Integer Enum with 4 values
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.executing_trader_qualifier, range, value)

  -- Reserved 67: 2 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_67, range, value)
end

-- Dissect: Party Role Qualifiers
lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.size
  local range = buffer(offset, size)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.party_role_qualifiers, range, display)

  if show.structs then
    lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Mi Fid Flags: Flags identifying Dea involvement, Algo and liquidity provision activity

lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags = {}

-- Size: Mi Fid Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.size = 1

-- Parse: Mi Fid Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.parse = TvbRange.le_uint

-- Display: Mi Fid Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Dea Flag flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "Dea Flag"
  end
  -- Is Liquidity Provision flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Liquidity Provision"
  end
  -- Is Algo flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Algo"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Mi Fid Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.bits = function(range, value, packet, parent)

  -- Dea Flag: 1 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.dea_flag, range, value)

  -- Liquidity Provision: 1 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.liquidity_provision, range, value)

  -- Algo: 1 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.algo, range, value)

  -- Reserved 37: 5 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_37, range, value)
end

-- Dissect: Mi Fid Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.size
  local range = buffer(offset, size)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.mi_fid_flags, range, display)

  if show.structs then
    lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Rfq Quote Message: Carries an RFQ Quote. Sent by the Market Maker to accept an RFQ, and by the
-- server to deliver the quote to the Requester.

lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_quote_message = {}

-- Size: Rfq Quote Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_quote_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_quantity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_quantity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_firm.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16.size

-- Display: Rfq Quote Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Rfq Quote Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Partition Id: UInt8
  index, partition_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: Int32
  index, sequence_number = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Quote Msg Id: String
  index, quote_msg_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.dissect(buffer, index, packet, parent)

  -- Rfq Id: String
  index, rfq_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Price: Price
  index, bid_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Quantity: Int32
  index, bid_quantity = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_quantity.dissect(buffer, index, packet, parent)

  -- Offer Price: Price
  index, offer_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_price.dissect(buffer, index, packet, parent)

  -- Offer Quantity: Int32
  index, offer_quantity = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_quantity.dissect(buffer, index, packet, parent)

  -- Auto Cancel: UInt8
  index, auto_cancel = lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.dissect(buffer, index, packet, parent)

  -- Market Maker: String
  index, market_maker = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker.dissect(buffer, index, packet, parent)

  -- Market Maker Firm: String
  index, market_maker_firm = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_firm.dissect(buffer, index, packet, parent)

  -- Bid Id: String
  index, bid_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.dissect(buffer, index, packet, parent)

  -- Offer Id: String
  index, offer_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.dissect(buffer, index, packet, parent)

  -- Capacity: UInt8
  index, capacity = lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.dissect(buffer, index, packet, parent)

  -- Clearing Account: UInt8
  index, clearing_account = lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.dissect(buffer, index, packet, parent)

  -- Client Id: UInt32
  index, client_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.dissect(buffer, index, packet, parent)

  -- Investment Decision Maker: UInt32
  index, investment_decision_maker = lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.dissect(buffer, index, packet, parent)

  -- Executing Trader: UInt32
  index, executing_trader = lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.dissect(buffer, index, packet, parent)

  -- Mi Fid Flags: Struct of 4 fields
  index, mi_fid_flags = lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.dissect(buffer, index, packet, parent)

  -- Party Role Qualifiers: Struct of 4 fields
  index, party_role_qualifiers = lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.dissect(buffer, index, packet, parent)

  -- Reserved 16: String
  if show.padding then
    index, reserved_16 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_16.size
  end

  return index
end

-- Dissect: Rfq Quote Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfq_quote_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Request Reject Message: Rejects an RFQ. Sent by the Market Maker to reject, and by the
-- server to reject or to relay a Market Maker rejection.

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_reject_message = {}

-- Size: Quote Request Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_reject_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.side.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_trader.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size

-- Display: Quote Request Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Partition Id: UInt8
  index, partition_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: Int32
  index, sequence_number = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Quote Req Id: String
  index, quote_req_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.dissect(buffer, index, packet, parent)

  -- Reject Code: Int32
  index, reject_code = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.dissect(buffer, index, packet, parent)

  -- Order Book: UInt8
  index, order_book = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: UInt8
  index, side = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.dissect(buffer, index, packet, parent)

  -- Order Quantity: Int32
  index, order_quantity = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.dissect(buffer, index, packet, parent)

  -- Market Makers: String
  index, market_makers = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.dissect(buffer, index, packet, parent)

  -- Contra Trader: String
  index, contra_trader = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_trader.dissect(buffer, index, packet, parent)

  -- Rfq Id: String
  index, rfq_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Request Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_request_reject_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Status Report Message: Allows the server to communicate the status of the RFQ to the
-- Requester.

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status_report_message = {}

-- Size: Quote Status Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status_report_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.size

-- Display: Quote Status Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Status Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Partition Id: UInt8
  index, partition_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: Int32
  index, sequence_number = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Quote Msg Id: String
  index, quote_msg_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_msg_id.dissect(buffer, index, packet, parent)

  -- Quote Req Id: String
  index, quote_req_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.dissect(buffer, index, packet, parent)

  -- Quote Status: UInt8
  index, quote_status = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status.dissect(buffer, index, packet, parent)

  -- Reject Code: Int32
  index, reject_code = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.dissect(buffer, index, packet, parent)

  -- Order Book: UInt8
  index, order_book = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.dissect(buffer, index, packet, parent)

  -- Market Makers: String
  index, market_makers = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.dissect(buffer, index, packet, parent)

  -- Rfq Id: String
  index, rfq_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.dissect(buffer, index, packet, parent)

  -- Expire Time: UInt32
  index, expire_time = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time.dissect(buffer, index, packet, parent)

  -- Bid Id: String
  index, bid_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_id.dissect(buffer, index, packet, parent)

  -- Offer Id: String
  index, offer_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.offer_id.dissect(buffer, index, packet, parent)

  -- Expire Time Milliseconds: UInt32
  index, expire_time_milliseconds = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Status Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_status_report_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Quote Request Message: Carries a Request For Quote. Sent by the Requester to submit an RFQ, and
-- by the server to deliver it to the Market Maker.

lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_message = {}

-- Size: Quote Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.side.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_trader.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_firm.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_delay.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_min_quotes.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.num_of_competitors.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_rank.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23.size

-- Display: Quote Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Partition Id: UInt8
  index, partition_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.partition_id.dissect(buffer, index, packet, parent)

  -- Sequence Number: Int32
  index, sequence_number = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Quote Req Id: String
  index, quote_req_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_req_id.dissect(buffer, index, packet, parent)

  -- Order Book: UInt8
  index, order_book = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_book.dissect(buffer, index, packet, parent)

  -- Private Quote: UInt8
  index, private_quote = lseg_millennium_nativetradinggateway_ntgi_v21_3.private_quote.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Side: UInt8
  index, side = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.dissect(buffer, index, packet, parent)

  -- Order Quantity: Int32
  index, order_quantity = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_quantity.dissect(buffer, index, packet, parent)

  -- Expire Time: UInt32
  index, expire_time = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time.dissect(buffer, index, packet, parent)

  -- Market Makers: String
  index, market_makers = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_makers.dissect(buffer, index, packet, parent)

  -- Contra Trader: String
  index, contra_trader = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_trader.dissect(buffer, index, packet, parent)

  -- Contra Firm: String
  index, contra_firm = lseg_millennium_nativetradinggateway_ntgi_v21_3.contra_firm.dissect(buffer, index, packet, parent)

  -- Rfq Id: String
  index, rfq_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.dissect(buffer, index, packet, parent)

  -- Client Id: UInt32
  index, client_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.dissect(buffer, index, packet, parent)

  -- Investment Decision Maker: UInt32
  index, investment_decision_maker = lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.dissect(buffer, index, packet, parent)

  -- Executing Trader: UInt32
  index, executing_trader = lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.dissect(buffer, index, packet, parent)

  -- Mi Fid Flags: Struct of 4 fields
  index, mi_fid_flags = lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.dissect(buffer, index, packet, parent)

  -- Party Role Qualifiers: Struct of 4 fields
  index, party_role_qualifiers = lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.dissect(buffer, index, packet, parent)

  -- Quote Request Type: UInt8
  index, quote_request_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_type.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = lseg_millennium_nativetradinggateway_ntgi_v21_3.price.dissect(buffer, index, packet, parent)

  -- Rfq Execution Delay: UInt8
  index, rfq_execution_delay = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_delay.dissect(buffer, index, packet, parent)

  -- Rfq Min Quotes: UInt8
  index, rfq_min_quotes = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_min_quotes.dissect(buffer, index, packet, parent)

  -- Account Type: UInt8
  index, account_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.account_type.dissect(buffer, index, packet, parent)

  -- Order Capacity: UInt8
  index, order_capacity = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_capacity.dissect(buffer, index, packet, parent)

  -- Rfq Disclose Side: UInt8
  index, rfq_disclose_side = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_disclose_side.dissect(buffer, index, packet, parent)

  -- Expire Time Milliseconds: UInt32
  index, expire_time_milliseconds = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_time_milliseconds.dissect(buffer, index, packet, parent)

  -- Auto Rfq Exec Strategy: UInt8
  index, auto_rfq_exec_strategy = lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_rfq_exec_strategy.dissect(buffer, index, packet, parent)

  -- Num Of Competitors: UInt8
  index, num_of_competitors = lseg_millennium_nativetradinggateway_ntgi_v21_3.num_of_competitors.dissect(buffer, index, packet, parent)

  -- Market Maker Rank: UInt8
  index, market_maker_rank = lseg_millennium_nativetradinggateway_ntgi_v21_3.market_maker_rank.dissect(buffer, index, packet, parent)

  -- Reserved 23: String
  if show.padding then
    index, reserved_23 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_23.size
  end

  return index
end

-- Dissect: Quote Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.quote_request_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Mass Cancel Report Message: Indicates that a mass order cancel request was accepted or
-- rejected.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_report_message = {}

-- Size: Order Mass Cancel Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_report_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_reject_reason.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.size

-- Display: Order Mass Cancel Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Mass Cancel Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- App Id: UInt8
  index, app_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.dissect(buffer, index, packet, parent)

  -- Sequence No: Int32
  index, sequence_no = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.dissect(buffer, index, packet, parent)

  -- Client Order Id: String
  index, client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Response: UInt8
  index, mass_cancel_response = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_response.dissect(buffer, index, packet, parent)

  -- Mass Cancel Reject Reason: Int32
  index, mass_cancel_reject_reason = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Reserved 4: Int32
  if show.padding then
    index, reserved_4 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_4.size
  end

  -- Transact Time: Struct of 2 fields
  index, transact_time = lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.dissect(buffer, index, packet, parent)

  -- Reserved 10: String
  if show.padding then
    index, reserved_10 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.size
  end

  return index
end

-- Dissect: Order Mass Cancel Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_mass_cancel_report_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Reject Message: Indicates that an order cancel request or order cancel/replace
-- request has been rejected.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_reject_message = {}

-- Size: Order Cancel Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_reject_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.cancel_reject_reason.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size

-- Display: Order Cancel Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- App Id: UInt8
  index, app_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.dissect(buffer, index, packet, parent)

  -- Sequence No: Int32
  index, sequence_no = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.dissect(buffer, index, packet, parent)

  -- Client Order Id: String
  index, client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: String
  index, order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.dissect(buffer, index, packet, parent)

  -- Cancel Reject Reason: Int32
  index, cancel_reject_reason = lseg_millennium_nativetradinggateway_ntgi_v21_3.cancel_reject_reason.dissect(buffer, index, packet, parent)

  -- Transact Time: Struct of 2 fields
  index, transact_time = lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.dissect(buffer, index, packet, parent)

  -- Rfq Id: String
  index, rfq_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_cancel_reject_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Waiver Flags Post Trade Flags: Pre-trade waiver and post trade flags

lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags = {}

-- Size: Waiver Flags Post Trade Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.size = 1

-- Parse: Waiver Flags Post Trade Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.parse = TvbRange.le_uint

-- Display: Waiver Flags Post Trade Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Clse flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "Clse"
  end
  -- Is Ilqd flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Ilqd"
  end
  -- Is Rfpt flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Rfpt"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Waiver Flags Post Trade Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.bits = function(range, value, packet, parent)

  -- Reserved Bit 0: 1 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_bit_0, range, value)

  -- Clse: 1 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.clse, range, value)

  -- Reserved Bit 2: 1 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_bit_2, range, value)

  -- Ilqd: 1 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.ilqd, range, value)

  -- Reserved Bit 4: 1 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_bit_4, range, value)

  -- Rfpt: 1 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.rfpt, range, value)

  -- Reserved 67: 2 Bit
  tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reserved_67, range, value)
end

-- Dissect: Waiver Flags Post Trade Flags
lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.dissect = function(buffer, offset, packet, parent)
  local size = lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.size
  local range = buffer(offset, size)
  local value = lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.parse(range)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.waiver_flags_post_trade_flags, range, display)

  if show.structs then
    lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-----------------------------------------------------------------------
-- Execution Report Message: Indicates order accepted, rejected, executed, expired, cancelled,
-- cancel/replaced, restated or suspended, or a trade cancel.

lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_message = {}

-- Size: Execution Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_ref_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_reject_code.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_qty.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_qty.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.restatement_reason.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.side.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.counterparty.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.public_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.size

-- Display: Execution Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- App Id: UInt8
  index, app_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.dissect(buffer, index, packet, parent)

  -- Sequence No: Int32
  index, sequence_no = lseg_millennium_nativetradinggateway_ntgi_v21_3.sequence_no.dissect(buffer, index, packet, parent)

  -- Execution Id: String
  index, execution_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_id.dissect(buffer, index, packet, parent)

  -- Client Order Id: String
  index, client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: String
  index, order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.dissect(buffer, index, packet, parent)

  -- Exec Type: Alpha
  index, exec_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.exec_type.dissect(buffer, index, packet, parent)

  -- Execution Report Ref Id: String
  index, execution_report_ref_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_ref_id.dissect(buffer, index, packet, parent)

  -- Execution Report Order Status: UInt8
  index, execution_report_order_status = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_order_status.dissect(buffer, index, packet, parent)

  -- Order Reject Code: Int32
  index, order_reject_code = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_reject_code.dissect(buffer, index, packet, parent)

  -- Executed Price: Price
  index, executed_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_price.dissect(buffer, index, packet, parent)

  -- Executed Qty: Int32
  index, executed_qty = lseg_millennium_nativetradinggateway_ntgi_v21_3.executed_qty.dissect(buffer, index, packet, parent)

  -- Leaves Qty: Int32
  index, leaves_qty = lseg_millennium_nativetradinggateway_ntgi_v21_3.leaves_qty.dissect(buffer, index, packet, parent)

  -- Waiver Flags Post Trade Flags: Struct of 7 fields
  index, waiver_flags_post_trade_flags = lseg_millennium_nativetradinggateway_ntgi_v21_3.waiver_flags_post_trade_flags.dissect(buffer, index, packet, parent)

  -- Display Qty: Int32
  index, display_qty = lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Restatement Reason: UInt8
  index, restatement_reason = lseg_millennium_nativetradinggateway_ntgi_v21_3.restatement_reason.dissect(buffer, index, packet, parent)

  -- Execution Report Pegged Exec Inst: UInt8
  index, execution_report_pegged_exec_inst = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_pegged_exec_inst.dissect(buffer, index, packet, parent)

  -- Side: UInt8
  index, side = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.dissect(buffer, index, packet, parent)

  -- Owner Type: UInt8
  index, owner_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.dissect(buffer, index, packet, parent)

  -- Reserved 7: String
  if show.padding then
    index, reserved_7 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_7.size
  end

  -- Counterparty: String
  index, counterparty = lseg_millennium_nativetradinggateway_ntgi_v21_3.counterparty.dissect(buffer, index, packet, parent)

  -- Trade Liquidity Indicator: Alpha
  index, trade_liquidity_indicator = lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_liquidity_indicator.dissect(buffer, index, packet, parent)

  -- Trade Match Id: UInt64
  index, trade_match_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.trade_match_id.dissect(buffer, index, packet, parent)

  -- Transact Time: Struct of 2 fields
  index, transact_time = lseg_millennium_nativetradinggateway_ntgi_v21_3.transact_time.dissect(buffer, index, packet, parent)

  -- Last Market: UInt8
  index, last_market = lseg_millennium_nativetradinggateway_ntgi_v21_3.last_market.dissect(buffer, index, packet, parent)

  -- Type Of Trade: UInt8
  index, type_of_trade = lseg_millennium_nativetradinggateway_ntgi_v21_3.type_of_trade.dissect(buffer, index, packet, parent)

  -- Capacity: UInt8
  index, capacity = lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.dissect(buffer, index, packet, parent)

  -- Reserved 1: Int8
  if show.padding then
    index, reserved_1 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.size
  end

  -- Public Order Id: String
  index, public_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.public_order_id.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Int32
  index, minimum_quantity = lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Report Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.execution_report_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Mass Cancel Request Message: Allows the client to mass cancel live orders, optionally
-- scoped to an instrument or a segment.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_message = {}

-- Size: Order Mass Cancel Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.segment.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.size

-- Display: Order Mass Cancel Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Mass Cancel Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: String
  index, client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect(buffer, index, packet, parent)

  -- Mass Cancel Request Type: UInt8
  index, mass_cancel_request_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.mass_cancel_request_type.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: Int8
  if show.padding then
    index, reserved_1 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.size
  end

  -- Group Id: UInt8
  index, group_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.dissect(buffer, index, packet, parent)

  -- Segment: String
  index, segment = lseg_millennium_nativetradinggateway_ntgi_v21_3.segment.dissect(buffer, index, packet, parent)

  -- Order Mass Cancel Request Order Sub Type: UInt8
  index, order_mass_cancel_request_order_sub_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_order_sub_type.dissect(buffer, index, packet, parent)

  -- Reserved 10: String
  if show.padding then
    index, reserved_10 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_10.size
  end

  return index
end

-- Dissect: Order Mass Cancel Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_mass_cancel_request_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Request Message: Allows the client to cancel a live order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_request_message = {}

-- Size: Order Cancel Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_request_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.original_client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.side.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.size

-- Display: Order Cancel Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: String
  index, client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect(buffer, index, packet, parent)

  -- Original Client Order Id: String
  index, original_client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.original_client_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: String
  index, order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: Int8
  if show.padding then
    index, reserved_1 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.size
  end

  -- Second Reserved 1: Int8
  if show.padding then
    index, second_reserved_1 = lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.size
  end

  -- Side: UInt8
  index, side = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.dissect(buffer, index, packet, parent)

  -- Rfq Id: String
  index, rfq_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_cancel_request_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Order Cancel Replace Request Message: Allows the client to cancel or replace a live order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_replace_request_message = {}

-- Size: Order Cancel Replace Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_replace_request_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.original_client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_date_time.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.account.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.side.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.size

-- Display: Order Cancel Replace Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_replace_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Replace Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_replace_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: String
  index, client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect(buffer, index, packet, parent)

  -- Original Client Order Id: String
  index, original_client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.original_client_order_id.dissect(buffer, index, packet, parent)

  -- Order Id: String
  index, order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_id.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Group Id: UInt8
  index, group_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: Int8
  if show.padding then
    index, reserved_1 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_1.size
  end

  -- Expire Date Time: UInt32
  index, expire_date_time = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_date_time.dissect(buffer, index, packet, parent)

  -- Order Qty: Int32
  index, order_qty = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.dissect(buffer, index, packet, parent)

  -- Display Qty: Int32
  index, display_qty = lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.dissect(buffer, index, packet, parent)

  -- Limit Price: Price
  index, limit_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = lseg_millennium_nativetradinggateway_ntgi_v21_3.account.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: Int8
  if show.padding then
    index, second_reserved_1 = lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.second_reserved_1.size
  end

  -- Side: UInt8
  index, side = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.dissect(buffer, index, packet, parent)

  -- Stop Price: Price
  index, stop_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.dissect(buffer, index, packet, parent)

  -- Passive Only Order: UInt8
  index, passive_only_order = lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.dissect(buffer, index, packet, parent)

  -- Offset: Int32
  index, offset = lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.dissect(buffer, index, packet, parent)

  -- Reserved 5: String
  if show.padding then
    index, reserved_5 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_5.size
  end

  -- Minimum Quantity: Int32
  index, minimum_quantity = lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Replace Request Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_replace_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.order_cancel_replace_request_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_replace_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_replace_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_replace_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Quote Message: Allows the client to submit and update a quote.

lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_message = {}

-- Size: New Quote Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.trader_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_size.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_size.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.size

-- Display: New Quote Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Quote Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: String
  index, client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect(buffer, index, packet, parent)

  -- Trader Id: String
  index, trader_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.trader_id.dissect(buffer, index, packet, parent)

  -- Clearing Account: UInt8
  index, clearing_account = lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Bid Price: Price
  index, bid_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Int32
  index, bid_size = lseg_millennium_nativetradinggateway_ntgi_v21_3.bid_size.dissect(buffer, index, packet, parent)

  -- Ask Price: Price
  index, ask_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size: Int32
  index, ask_size = lseg_millennium_nativetradinggateway_ntgi_v21_3.ask_size.dissect(buffer, index, packet, parent)

  -- Capacity: UInt8
  index, capacity = lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.dissect(buffer, index, packet, parent)

  -- Auto Cancel: UInt8
  index, auto_cancel = lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.dissect(buffer, index, packet, parent)

  -- Client Id: UInt32
  index, client_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.dissect(buffer, index, packet, parent)

  -- Investment Decision Maker: UInt32
  index, investment_decision_maker = lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.dissect(buffer, index, packet, parent)

  -- Executing Trader: UInt32
  index, executing_trader = lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.dissect(buffer, index, packet, parent)

  -- Mi Fid Flags: Struct of 4 fields
  index, mi_fid_flags = lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.dissect(buffer, index, packet, parent)

  -- Party Role Qualifiers: Struct of 4 fields
  index, party_role_qualifiers = lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.dissect(buffer, index, packet, parent)

  -- New Quote Pegged Exec Inst: UInt8
  index, new_quote_pegged_exec_inst = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_pegged_exec_inst.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: New Quote Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_quote_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- New Order Message: Allows the client to submit a new order.

lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_message = {}

-- Size: New Order Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.trader_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.account.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_date_time.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.side.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14.size

-- Display: New Order Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: New Order Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Client Order Id: String
  index, client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect(buffer, index, packet, parent)

  -- Trader Id: String
  index, trader_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.trader_id.dissect(buffer, index, packet, parent)

  -- Account: String
  index, account = lseg_millennium_nativetradinggateway_ntgi_v21_3.account.dissect(buffer, index, packet, parent)

  -- Clearing Account: UInt8
  index, clearing_account = lseg_millennium_nativetradinggateway_ntgi_v21_3.clearing_account.dissect(buffer, index, packet, parent)

  -- Instrument Id: Int32
  index, instrument_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.instrument_id.dissect(buffer, index, packet, parent)

  -- Mi Fid Flags: Struct of 4 fields
  index, mi_fid_flags = lseg_millennium_nativetradinggateway_ntgi_v21_3.mi_fid_flags.dissect(buffer, index, packet, parent)

  -- Party Role Qualifiers: Struct of 4 fields
  index, party_role_qualifiers = lseg_millennium_nativetradinggateway_ntgi_v21_3.party_role_qualifiers.dissect(buffer, index, packet, parent)

  -- Order Type: UInt8
  index, order_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_type.dissect(buffer, index, packet, parent)

  -- Tif: UInt8
  index, tif = lseg_millennium_nativetradinggateway_ntgi_v21_3.tif.dissect(buffer, index, packet, parent)

  -- Expire Date Time: UInt32
  index, expire_date_time = lseg_millennium_nativetradinggateway_ntgi_v21_3.expire_date_time.dissect(buffer, index, packet, parent)

  -- Side: UInt8
  index, side = lseg_millennium_nativetradinggateway_ntgi_v21_3.side.dissect(buffer, index, packet, parent)

  -- Order Qty: Int32
  index, order_qty = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_qty.dissect(buffer, index, packet, parent)

  -- Display Qty: Int32
  index, display_qty = lseg_millennium_nativetradinggateway_ntgi_v21_3.display_qty.dissect(buffer, index, packet, parent)

  -- Limit Price: Price
  index, limit_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.limit_price.dissect(buffer, index, packet, parent)

  -- Capacity: UInt8
  index, capacity = lseg_millennium_nativetradinggateway_ntgi_v21_3.capacity.dissect(buffer, index, packet, parent)

  -- Auto Cancel: UInt8
  index, auto_cancel = lseg_millennium_nativetradinggateway_ntgi_v21_3.auto_cancel.dissect(buffer, index, packet, parent)

  -- New Order Order Sub Type: UInt8
  index, new_order_order_sub_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_order_sub_type.dissect(buffer, index, packet, parent)

  -- Anonymity: UInt8
  index, anonymity = lseg_millennium_nativetradinggateway_ntgi_v21_3.anonymity.dissect(buffer, index, packet, parent)

  -- Stop Price: Price
  index, stop_price = lseg_millennium_nativetradinggateway_ntgi_v21_3.stop_price.dissect(buffer, index, packet, parent)

  -- Passive Only Order: UInt8
  index, passive_only_order = lseg_millennium_nativetradinggateway_ntgi_v21_3.passive_only_order.dissect(buffer, index, packet, parent)

  -- Client Id: UInt32
  index, client_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_id.dissect(buffer, index, packet, parent)

  -- Investment Decision Maker: UInt32
  index, investment_decision_maker = lseg_millennium_nativetradinggateway_ntgi_v21_3.investment_decision_maker.dissect(buffer, index, packet, parent)

  -- Group Id: UInt8
  index, group_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.group_id.dissect(buffer, index, packet, parent)

  -- Minimum Quantity: Int32
  index, minimum_quantity = lseg_millennium_nativetradinggateway_ntgi_v21_3.minimum_quantity.dissect(buffer, index, packet, parent)

  -- Executing Trader: UInt32
  index, executing_trader = lseg_millennium_nativetradinggateway_ntgi_v21_3.executing_trader.dissect(buffer, index, packet, parent)

  -- Offset: Int32
  index, offset = lseg_millennium_nativetradinggateway_ntgi_v21_3.offset.dissect(buffer, index, packet, parent)

  -- New Order Pegged Exec Inst: UInt8
  index, new_order_pegged_exec_inst = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_pegged_exec_inst.dissect(buffer, index, packet, parent)

  -- Owner Type: UInt8
  index, owner_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.owner_type.dissect(buffer, index, packet, parent)

  -- Reserved 14: String
  if show.padding then
    index, reserved_14 = lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + lseg_millennium_nativetradinggateway_ntgi_v21_3.reserved_14.size
  end

  return index
end

-- Dissect: New Order Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.new_order_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Status Message: Indicates service non availability of a partition, disseminated on the
-- recovery and realtime channels.

lseg_millennium_nativetradinggateway_ntgi_v21_3.system_status_message = {}

-- Size: System Status Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.system_status_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.size

-- Display: System Status Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.system_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Status Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.system_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- App Id: UInt8
  index, app_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_id.dissect(buffer, index, packet, parent)

  -- App Status: UInt8
  index, app_status = lseg_millennium_nativetradinggateway_ntgi_v21_3.app_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Status Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.system_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.system_status_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.system_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.system_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.system_status_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Reject Message: Used to reject a message that does not comply with the Native Trading Gateway
-- messaging protocol.

lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_message = {}

-- Size: Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_reason.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.rejected_message_type.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.size

-- Display: Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Code: Int32
  index, reject_code = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.dissect(buffer, index, packet, parent)

  -- Reject Reason: String
  index, reject_reason = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_reason.dissect(buffer, index, packet, parent)

  -- Rejected Message Type: Alpha
  index, rejected_message_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.rejected_message_type.dissect(buffer, index, packet, parent)

  -- Client Order Id: String
  index, client_order_id = lseg_millennium_nativetradinggateway_ntgi_v21_3.client_order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reject Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.reject_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Heartbeat Message: Either side keeps the connection alive

lseg_millennium_nativetradinggateway_ntgi_v21_3.heartbeat_message = {}

-- Display: Heartbeat Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.heartbeat_message.display = function(packet, parent, length)
  return "Heartbeat Message"
end


-- Dissect: Heartbeat Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.heartbeat_message.dissect = function(buffer, offset, packet, parent)
  local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.heartbeat_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Logout Message: Allows the client and server to terminate a session.

lseg_millennium_nativetradinggateway_ntgi_v21_3.logout_message = {}

-- Size: Logout Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logout_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reason.size

-- Display: Logout Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logout_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logout_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reason: String
  index, reason = lseg_millennium_nativetradinggateway_ntgi_v21_3.reason.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logout Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logout_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.logout_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.logout_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.logout_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.logout_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon Reply Message: Allows the server to acknowledge a client's Logon.

lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_reply_message = {}

-- Size: Logon Reply Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_reply_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.password_expiry_day_count.size

-- Display: Logon Reply Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_reply_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Reply Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_reply_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Code: Int32
  index, reject_code = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_code.dissect(buffer, index, packet, parent)

  -- Password Expiry Day Count: String
  index, password_expiry_day_count = lseg_millennium_nativetradinggateway_ntgi_v21_3.password_expiry_day_count.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Reply Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_reply_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.logon_reply_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_reply_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_reply_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_reply_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logon Message: Allows the client and server to establish a session.

lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_message = {}

-- Size: Logon Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_message.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.user_name.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.password.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.new_password.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.message_version.size

-- Display: Logon Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logon Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Name: String
  index, user_name = lseg_millennium_nativetradinggateway_ntgi_v21_3.user_name.dissect(buffer, index, packet, parent)

  -- Password: String
  index, password = lseg_millennium_nativetradinggateway_ntgi_v21_3.password.dissect(buffer, index, packet, parent)

  -- New Password: String
  index, new_password = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_password.dissect(buffer, index, packet, parent)

  -- Message Version: UInt8
  index, message_version = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_version.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Logon Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.logon_message, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Payload: Branch

lseg_millennium_nativetradinggateway_ntgi_v21_3.payload = {}

-- Dispatch: Payload
lseg_millennium_nativetradinggateway_ntgi_v21_3.payload.dispatch = {
  ["A"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_message.dissect,
  ["B"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.logon_reply_message.dissect,
  ["5"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.logout_message.dissect,
  ["0"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.heartbeat_message.dissect,
  ["3"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.reject_message.dissect,
  ["n"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.system_status_message.dissect,
  ["D"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_order_message.dissect,
  ["S"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.new_quote_message.dissect,
  ["G"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_replace_request_message.dissect,
  ["F"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_request_message.dissect,
  ["q"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_request_message.dissect,
  ["8"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.execution_report_message.dissect,
  ["9"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_cancel_reject_message.dissect,
  ["r"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.order_mass_cancel_report_message.dissect,
  ["a"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_message.dissect,
  ["c"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_status_report_message.dissect,
  ["b"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_request_reject_message.dissect,
  ["d"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_quote_message.dissect,
  ["e"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_ack_message.dissect,
  ["f"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.quote_response_message.dissect,
  ["g"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.rfq_execution_report_message.dissect,
  ["j"] = lseg_millennium_nativetradinggateway_ntgi_v21_3.business_reject_message.dissect,
}

-- Dissect: Payload
lseg_millennium_nativetradinggateway_ntgi_v21_3.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = lseg_millennium_nativetradinggateway_ntgi_v21_3.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Message Header: Native Trading Gateway Message Header

lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header = {}

-- Size: Message Header
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header.size =
  lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.message_length.size + 
  lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.size

-- Display: Message Header
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Of Message: Int8
  index, start_of_message = lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.dissect(buffer, index, packet, parent)

  -- Message Length: Int16
  index, message_length = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: Alpha
  index, message_type = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.message_header, buffer(offset, 0))
    local index = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Message: Native Trading Gateway Message

lseg_millennium_nativetradinggateway_ntgi_v21_3.message = {}

-- Display: Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.message.fields = function(buffer, offset, packet, parent, size_of_message)
  local index = offset

  -- Message Header: Struct of 3 fields
  index, message_header = lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 22 branches
  index = lseg_millennium_nativetradinggateway_ntgi_v21_3.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
lseg_millennium_nativetradinggateway_ntgi_v21_3.message.dissect = function(buffer, offset, packet, parent, size_of_message)
  local index = offset + size_of_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.fields.message, buffer(offset, 0))
    local decoded, failure = pcall(lseg_millennium_nativetradinggateway_ntgi_v21_3.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end
    tree.set_len(parent, size_of_message)
    local display = lseg_millennium_nativetradinggateway_ntgi_v21_3.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(lseg_millennium_nativetradinggateway_ntgi_v21_3.message.fields, bounded, offset, packet, parent, size_of_message)
    if not decoded then
      undecoded(failure, parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.experts.undecoded, "Message does not decode within its "..size_of_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message reads "..(failure - offset).." of its "..size_of_message.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Message
local message_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index + 1, 2):le_int() + 3

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Packet: Native Trading Gateway Tcp Message Block

lseg_millennium_nativetradinggateway_ntgi_v21_3.packet = {}

-- Verify required size of Tcp packet
lseg_millennium_nativetradinggateway_ntgi_v21_3.packet.requiredsize = function(buffer)
  return buffer:len() >= lseg_millennium_nativetradinggateway_ntgi_v21_3.message_header.size
end

-- Dissect Packet
lseg_millennium_nativetradinggateway_ntgi_v21_3.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Message
  local end_of_payload = buffer:len()

  -- Message: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_message = message_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_message < 4 then
      parent:add_proto_expert_info(omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.experts.message_length_too_small, "Message of "..size_of_message.." bytes ends inside its Message Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_message):tvb()
      index = lseg_millennium_nativetradinggateway_ntgi_v21_3.message.dissect(frame, index, packet, parent, size_of_message)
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
function omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.init()
end

-- Dissector for Lseg Millennium NativeTradingGateway Ntgi 21.3
function omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_lseg_millennium_nativetradinggateway_ntgi_v21_3, buffer(), omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.description, "("..buffer:len().." Bytes)")
  return lseg_millennium_nativetradinggateway_ntgi_v21_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Verify Start Of Message Field
lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.verify = function(buffer)
  -- Too short to carry the field: not this protocol
  if buffer:len() < 0 + 1 then
    return false
  end

  -- Attempt to read field
  local value = buffer(0, 1):int()

  if value == 2 then
    return true
  end

  return false
end

-- Dissector Heuristic for Lseg Millennium NativeTradingGateway Ntgi 21.3 (Tcp)
local function omi_lseg_millennium_nativetradinggateway_ntgi_v21_3_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not lseg_millennium_nativetradinggateway_ntgi_v21_3.packet.requiredsize(buffer) then return false end

  -- Verify Start Of Message
  if not lseg_millennium_nativetradinggateway_ntgi_v21_3.start_of_message.verify(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_lseg_millennium_nativetradinggateway_ntgi_v21_3
  omi_lseg_millennium_nativetradinggateway_ntgi_v21_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Lseg Millennium NativeTradingGateway Ntgi 21.3
omi_lseg_millennium_nativetradinggateway_ntgi_v21_3:register_heuristic("tcp", omi_lseg_millennium_nativetradinggateway_ntgi_v21_3_tcp_heuristic)

-- Register Lseg Millennium NativeTradingGateway Ntgi 21.3 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_lseg_millennium_nativetradinggateway_ntgi_v21_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: London Stock Exchange
--   Version: 21.3
--   Date: Tuesday, August 4, 2026
--   Specification: mit203-native-trading-gateway-issue-21-3.pdf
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
