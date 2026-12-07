-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nse NseEgr OrderEntry NnfDirect 1.3 Protocol
local omi_nse_nseegr_orderentry_nnfdirect_v1_3 = Proto("Omi.Nse.NseEgr.OrderEntry.NnfDirect.v1.3", "Nse NseEgr OrderEntry NnfDirect 1.3")

-- Protocol table
local nse_nseegr_orderentry_nnfdirect_v1_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nse NseEgr OrderEntry NnfDirect 1.3 Fields
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.account_num = ProtoField.new("Account Num", "nse.nseegr.orderentry.nnfdirect.v1.3.accountnum", ftypes.STRING, nil, nil, nil, "This field contains the Account Number or Client code")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.account_number = ProtoField.new("Account Number", "nse.nseegr.orderentry.nnfdirect.v1.3.accountnumber", ftypes.STRING, nil, nil, nil, "If the order is entered on behalf of a trader, the trader account number should be specified in this field")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.action_code = ProtoField.new("Action Code", "nse.nseegr.orderentry.nnfdirect.v1.3.actioncode", ftypes.STRING, nil, nil, nil, "This field contains the action code to indicate the action taken")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.activity_time_utc = ProtoField.new("Activity Time", "nse.nseegr.orderentry.nnfdirect.v1.3.activitytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the time when the activity took place")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.activity_time = ProtoField.new("Activity Time", "nse.nseegr.orderentry.nnfdirect.v1.3.activitytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the time when the activity took place")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.activity_type = ProtoField.new("Activity Type", "nse.nseegr.orderentry.nnfdirect.v1.3.activitytype", ftypes.STRING, nil, nil, nil, "This field contains the activity type")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.agm = ProtoField.new("Agm", "nse.nseegr.orderentry.nnfdirect.v1.3.agm", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Annual general meeting")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.algo_id = ProtoField.new("Algo Id", "nse.nseegr.orderentry.nnfdirect.v1.3.algoid", ftypes.INT32, nil, nil, nil, "For Algo order this field shall contain the Algo ID issued by the exchange")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.alpha_char = ProtoField.new("Alpha Char", "nse.nseegr.orderentry.nnfdirect.v1.3.alphachar", ftypes.STRING, nil, nil, nil, "First two characters of Symbol when the message carries one")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.aon = ProtoField.new("Aon", "nse.nseegr.orderentry.nnfdirect.v1.3.aon", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Security is eligible for all or none orders")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.ato = ProtoField.new("Ato", "nse.nseegr.orderentry.nnfdirect.v1.3.ato", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "At the open order")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auctioin_price = ProtoField.new("Auctioin Price", "nse.nseegr.orderentry.nnfdirect.v1.3.auctioinprice", ftypes.DOUBLE, nil, nil, nil, "Price at which the auction matched, in paise, which the document spells AuctioinPrice")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction = ProtoField.new("Auction", "nse.nseegr.orderentry.nnfdirect.v1.3.auction", ftypes.INT16, nil, nil, nil, "This field contains a value assigned for market status. Values are: ‘0’ if it is Preopen ‘1’ if it is Open ‘2’ if it is Closed ‘3’ if it is Preopen end")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_market = ProtoField.new("Auction Market", "nse.nseegr.orderentry.nnfdirect.v1.3.auctionmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Broker is eligible to trade in the auction market")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_market_status = ProtoField.new("Auction Market Status", "nse.nseegr.orderentry.nnfdirect.v1.3.auctionmarketstatus", ftypes.INT16, nil, nil, nil, "This field should contain the latest Auction Market status available at TWS")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_no = ProtoField.new("Auction No", "nse.nseegr.orderentry.nnfdirect.v1.3.auctionno", ftypes.INT16, nil, nil, nil, "This field should contain the auction number")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_number = ProtoField.new("Auction Number", "nse.nseegr.orderentry.nnfdirect.v1.3.auctionnumber", ftypes.INT16, nil, nil, nil, "Auction number is available when initiation of auction is broadcast (Auction Status Change Broadcast)")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_quantity = ProtoField.new("Auction Quantity", "nse.nseegr.orderentry.nnfdirect.v1.3.auctionquantity", ftypes.INT32, nil, nil, nil, "Quantity the auction matched")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_status = ProtoField.new("Auction Status", "nse.nseegr.orderentry.nnfdirect.v1.3.auctionstatus", ftypes.INT16, nil, nil, nil, "Status of the auction")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.best_buy_price = ProtoField.new("Best Buy Price", "nse.nseegr.orderentry.nnfdirect.v1.3.bestbuyprice", ftypes.DOUBLE, nil, nil, nil, "Best buy price in the auction, in paise")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.best_sell_price = ProtoField.new("Best Sell Price", "nse.nseegr.orderentry.nnfdirect.v1.3.bestsellprice", ftypes.DOUBLE, nil, nil, nil, "Best sell price in the auction, in paise")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.board_lot_quantity = ProtoField.new("Board Lot Quantity", "nse.nseegr.orderentry.nnfdirect.v1.3.boardlotquantity", ftypes.INT32, nil, nil, nil, "This field contains the board lot quantity")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.bonus = ProtoField.new("Bonus", "nse.nseegr.orderentry.nnfdirect.v1.3.bonus", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.book_closure_end_date_utc = ProtoField.new("Book Closure End Date", "nse.nseegr.orderentry.nnfdirect.v1.3.bookclosureenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date when the record books in the company for shareholder names ends")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.book_closure_end_date = ProtoField.new("Book Closure End Date", "nse.nseegr.orderentry.nnfdirect.v1.3.bookclosureenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date when the record books in the company for shareholder names ends")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.book_closure_start_date_utc = ProtoField.new("Book Closure Start Date", "nse.nseegr.orderentry.nnfdirect.v1.3.bookclosurestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date when the record books in the company for shareholder names starts")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.book_closure_start_date = ProtoField.new("Book Closure Start Date", "nse.nseegr.orderentry.nnfdirect.v1.3.bookclosurestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date when the record books in the company for shareholder names starts")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.book_type = ProtoField.new("Book Type", "nse.nseegr.orderentry.nnfdirect.v1.3.booktype", ftypes.INT16, nil, nil, nil, "This field should contain the type of order")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.books_merged = ProtoField.new("Books Merged", "nse.nseegr.orderentry.nnfdirect.v1.3.booksmerged", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Books of the security are merged")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.box_id = ProtoField.new("Box Id", "nse.nseegr.orderentry.nnfdirect.v1.3.boxid", ftypes.INT16, nil, nil, nil, "Exchange provided Box ID to be used for this connection")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch = ProtoField.new("Branch", "nse.nseegr.orderentry.nnfdirect.v1.3.branch", ftypes.INT16, nil, nil, nil, "This field should contain the branch number for which limit to be set")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_buy_value_limit = ProtoField.new("Branch Buy Value Limit", "nse.nseegr.orderentry.nnfdirect.v1.3.branchbuyvaluelimit", ftypes.DOUBLE, nil, nil, nil, "Buy value limit set for the branch")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_id = ProtoField.new("Branch Id", "nse.nseegr.orderentry.nnfdirect.v1.3.branchid", ftypes.INT16, nil, nil, nil, "This field should contain the Branch ID to which the broker belongs")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_limit = ProtoField.new("Branch Limit", "nse.nseegr.orderentry.nnfdirect.v1.3.branchlimit", ftypes.STRING, nil, nil, nil, "BRANCH_LIMIT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_sell_value_limit = ProtoField.new("Branch Sell Value Limit", "nse.nseegr.orderentry.nnfdirect.v1.3.branchsellvaluelimit", ftypes.DOUBLE, nil, nil, nil, "Sell value limit set for the branch")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_per_market = ProtoField.new("Broker Eligibility Per Market", "nse.nseegr.orderentry.nnfdirect.v1.3.brokereligibilitypermarket", ftypes.STRING, nil, nil, nil, "Flags packed into 2 bytes")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_per_market_out = ProtoField.new("Broker Eligibility Per Market Out", "nse.nseegr.orderentry.nnfdirect.v1.3.brokereligibilitypermarketout", ftypes.STRING, nil, nil, nil, "Flags packed into 2 bytes")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_eleven = ProtoField.new("Broker Eligibility Reserved Eleven", "nse.nseegr.orderentry.nnfdirect.v1.3.brokereligibilityreservedeleven", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_fifteen = ProtoField.new("Broker Eligibility Reserved Fifteen", "nse.nseegr.orderentry.nnfdirect.v1.3.brokereligibilityreservedfifteen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_fourteen = ProtoField.new("Broker Eligibility Reserved Fourteen", "nse.nseegr.orderentry.nnfdirect.v1.3.brokereligibilityreservedfourteen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_lower = ProtoField.new("Broker Eligibility Reserved Lower", "nse.nseegr.orderentry.nnfdirect.v1.3.brokereligibilityreservedlower", ftypes.UINT16, nil, base.DEC, 0x0300, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_twelve = ProtoField.new("Broker Eligibility Reserved Twelve", "nse.nseegr.orderentry.nnfdirect.v1.3.brokereligibilityreservedtwelve", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_upper = ProtoField.new("Broker Eligibility Reserved Upper", "nse.nseegr.orderentry.nnfdirect.v1.3.brokereligibilityreservedupper", ftypes.UINT16, nil, base.DEC, 0x00FE, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_id = ProtoField.new("Broker Id", "nse.nseegr.orderentry.nnfdirect.v1.3.brokerid", ftypes.STRING, nil, nil, nil, "This field should contain the trading member ID")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_name = ProtoField.new("Broker Name", "nse.nseegr.orderentry.nnfdirect.v1.3.brokername", ftypes.STRING, nil, nil, nil, "This field should be set to blank This field contains the broker’s name (trading member name)")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_status = ProtoField.new("Broker Status", "nse.nseegr.orderentry.nnfdirect.v1.3.brokerstatus", ftypes.STRING, nil, nil, nil, "This field should be set to blank")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.buy_account_number = ProtoField.new("Buy Account Number", "nse.nseegr.orderentry.nnfdirect.v1.3.buyaccountnumber", ftypes.STRING, nil, nil, nil, "This field should contain the Account Number of the trade on Buy side")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.buy_broker_id = ProtoField.new("Buy Broker Id", "nse.nseegr.orderentry.nnfdirect.v1.3.buybrokerid", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.buy_pan = ProtoField.new("Buy Pan", "nse.nseegr.orderentry.nnfdirect.v1.3.buypan", ftypes.STRING, nil, nil, nil, "This field shall contain the PAN (Permanent Account Number/PAN_EXEMPT)")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.buy_sell = ProtoField.new("Buy Sell", "nse.nseegr.orderentry.nnfdirect.v1.3.buysell", ftypes.INT16, nil, nil, nil, "This field should specify whether the order is a buy or sell")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.call_auction_1_market_status = ProtoField.new("Call Auction 1 Market Status", "nse.nseegr.orderentry.nnfdirect.v1.3.callauction1marketstatus", ftypes.INT16, nil, nil, nil, "Call Auction1 Market Status")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.call_auction_2_market_status = ProtoField.new("Call Auction 2 Market Status", "nse.nseegr.orderentry.nnfdirect.v1.3.callauction2marketstatus", ftypes.INT16, nil, nil, nil, "Call Auction2 Market Status")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.checksum = ProtoField.new("Checksum", "nse.nseegr.orderentry.nnfdirect.v1.3.checksum", ftypes.BYTES, nil, nil, nil, "Md5 digest of the plain message data, or the Gcm authentication tag under the new encryption")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.client_message_data = ProtoField.new("Client Message Data", "nse.nseegr.orderentry.nnfdirect.v1.3.clientmessagedata", ftypes.STRING, nil, nil, nil, "The message data the firm sends, a Message Header first, as every interactive message has; on an encrypting connection, what is encrypted")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.client_registration_packet = ProtoField.new("Client Registration Packet", "nse.nseegr.orderentry.nnfdirect.v1.3.clientregistrationpacket", ftypes.STRING, nil, nil, nil, "Secure Box Registration Request, the firm's first packet on the connection, never encrypted")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.client_session_packet = ProtoField.new("Client Session Packet", "nse.nseegr.orderentry.nnfdirect.v1.3.clientsessionpacket", ftypes.STRING, nil, nil, nil, "Every packet the firm sends after its registration")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.colo_user_bit = ProtoField.new("Colo User Bit", "nse.nseegr.orderentry.nnfdirect.v1.3.colouserbit", ftypes.STRING, nil, nil, nil, "This field should contain user’s COL status to be set")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.competitor_period = ProtoField.new("Competitor Period", "nse.nseegr.orderentry.nnfdirect.v1.3.competitorperiod", ftypes.INT16, nil, nil, nil, "This field contains the default competitor period for auction")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.credit_rating = ProtoField.new("Credit Rating", "nse.nseegr.orderentry.nnfdirect.v1.3.creditrating", ftypes.STRING, nil, nil, nil, "This field contains daily price range of the security")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.cryptographic_iv = ProtoField.new("Cryptographic Iv", "nse.nseegr.orderentry.nnfdirect.v1.3.cryptographiciv", ftypes.STRING, nil, nil, nil, "Cryptographic IV (Initialization Vector) for both the encryption and decryption of all messages between member application and allocated Gateway Server")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.cryptographic_key = ProtoField.new("Cryptographic Key", "nse.nseegr.orderentry.nnfdirect.v1.3.cryptographickey", ftypes.STRING, nil, nil, nil, "Cryptographic key for both the encryption and decryption of all messages between member application and allocated Gateway Server")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.data_payload = ProtoField.new("Data Payload", "nse.nseegr.orderentry.nnfdirect.v1.3.datapayload", ftypes.BYTES, nil, nil, nil, "Record body, opaque until the master change structures are transcribed")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.day = ProtoField.new("Day", "nse.nseegr.orderentry.nnfdirect.v1.3.day", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Day order")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.default_settlement_period = ProtoField.new("Default Settlement Period", "nse.nseegr.orderentry.nnfdirect.v1.3.defaultsettlementperiod", ftypes.INT16)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.delete_flag = ProtoField.new("Delete Flag", "nse.nseegr.orderentry.nnfdirect.v1.3.deleteflag", ftypes.STRING, nil, nil, nil, "This field contains the status of the security, that is, whether the security is deleted or not")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.disclosed_quantity_percent_allowed = ProtoField.new("Disclosed Quantity Percent Allowed", "nse.nseegr.orderentry.nnfdirect.v1.3.disclosedquantitypercentallowed", ftypes.INT16)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.disclosed_vol = ProtoField.new("Disclosed Vol", "nse.nseegr.orderentry.nnfdirect.v1.3.disclosedvol", ftypes.INT32, nil, nil, nil, "This field should specify the quantity that has to be disclosed to the market")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.disclosed_vol_remaining = ProtoField.new("Disclosed Vol Remaining", "nse.nseegr.orderentry.nnfdirect.v1.3.disclosedvolremaining", ftypes.INT32, nil, nil, nil, "This field contains the disclosed volume remaining from the original disclosed volume after trade(s)")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.dividend = ProtoField.new("Dividend", "nse.nseegr.orderentry.nnfdirect.v1.3.dividend", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.egm = ProtoField.new("Egm", "nse.nseegr.orderentry.nnfdirect.v1.3.egm", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Extraordinary general meeting")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligibility = ProtoField.new("Eligibility", "nse.nseegr.orderentry.nnfdirect.v1.3.eligibility", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Security is eligible to trade in this market")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligibility_reserved = ProtoField.new("Eligibility Reserved", "nse.nseegr.orderentry.nnfdirect.v1.3.eligibilityreserved", ftypes.UINT8, nil, base.DEC, 0x1F, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligibility_reserved_seven = ProtoField.new("Eligibility Reserved Seven", "nse.nseegr.orderentry.nnfdirect.v1.3.eligibilityreservedseven", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligibility_reserved_six = ProtoField.new("Eligibility Reserved Six", "nse.nseegr.orderentry.nnfdirect.v1.3.eligibilityreservedsix", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x20, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligiblity_indicator = ProtoField.new("Eligiblity Indicator", "nse.nseegr.orderentry.nnfdirect.v1.3.eligiblityindicator", ftypes.STRING, nil, nil, nil, "Flags packed into 1 byte")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligiblity_indicators = ProtoField.new("Eligiblity Indicators", "nse.nseegr.orderentry.nnfdirect.v1.3.eligiblityindicators", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.end_time_utc = ProtoField.new("End Time", "nse.nseegr.orderentry.nnfdirect.v1.3.endtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the time the markets last closed and is sent as the number of seconds since midnight of January 1, 1980")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.end_time = ProtoField.new("End Time", "nse.nseegr.orderentry.nnfdirect.v1.3.endtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the time the markets last closed and is sent as the number of seconds since midnight of January 1, 1980")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.entry_date_time_utc = ProtoField.new("Entry Date Time", "nse.nseegr.orderentry.nnfdirect.v1.3.entrydatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field should be set to zero while sending the order entry request")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.entry_date_time = ProtoField.new("Entry Date Time", "nse.nseegr.orderentry.nnfdirect.v1.3.entrydatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field should be set to zero while sending the order entry request")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.error_code = ProtoField.new("Error Code", "nse.nseegr.orderentry.nnfdirect.v1.3.errorcode", ftypes.INT16, nil, nil, nil, "Zero when the request succeeded, otherwise an Error Response follows")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.error_message = ProtoField.new("Error Message", "nse.nseegr.orderentry.nnfdirect.v1.3.errormessage", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.exec_time_stamp = ProtoField.new("Exec Time Stamp", "nse.nseegr.orderentry.nnfdirect.v1.3.exectimestamp", ftypes.DOUBLE, nil, nil, nil, "This field is used to store the time of writing to the order book")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.expiry_date_utc = ProtoField.new("Expiry Date", "nse.nseegr.orderentry.nnfdirect.v1.3.expirydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the last date of trading before any corporate action")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.expiry_date = ProtoField.new("Expiry Date", "nse.nseegr.orderentry.nnfdirect.v1.3.expirydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the last date of trading before any corporate action")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.expulsion_date_utc = ProtoField.new("Expulsion Date", "nse.nseegr.orderentry.nnfdirect.v1.3.expulsiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date of expulsion")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.expulsion_date = ProtoField.new("Expulsion Date", "nse.nseegr.orderentry.nnfdirect.v1.3.expulsiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date of expulsion")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.face_value = ProtoField.new("Face Value", "nse.nseegr.orderentry.nnfdirect.v1.3.facevalue", ftypes.INT32, nil, nil, nil, "This field contains face value of the security")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.fill_number = ProtoField.new("Fill Number", "nse.nseegr.orderentry.nnfdirect.v1.3.fillnumber", ftypes.INT32, nil, nil, nil, "This field should contain the trade number of the trade to be modified")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.fill_price = ProtoField.new("Fill Price", "nse.nseegr.orderentry.nnfdirect.v1.3.fillprice", ftypes.DOUBLE, nil, nil, nil, "This field should contain the price at which the trade took place")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.fill_qty = ProtoField.new("Fill Qty", "nse.nseegr.orderentry.nnfdirect.v1.3.fillqty", ftypes.INT32, nil, nil, nil, "This field contains the traded volume")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.filler = ProtoField.new("Filler", "nse.nseegr.orderentry.nnfdirect.v1.3.filler", ftypes.BYTES)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.filler_9 = ProtoField.new("Filler 9", "nse.nseegr.orderentry.nnfdirect.v1.3.filler9", ftypes.BYTES, nil, nil, nil, "Filler")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.freeze_percent = ProtoField.new("Freeze Percent", "nse.nseegr.orderentry.nnfdirect.v1.3.freezepercent", ftypes.INT16, nil, nil, nil, "This field will no longer be used to calculate Freeze Percent instead it will have only the default value of 10000")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.frozen = ProtoField.new("Frozen", "nse.nseegr.orderentry.nnfdirect.v1.3.frozen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Order has resulted in a freeze awaiting approval")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.good_till_date = ProtoField.new("Good Till Date", "nse.nseegr.orderentry.nnfdirect.v1.3.goodtilldate", ftypes.INT32, nil, nil, nil, "This field should contain the number of days for a GTD order")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.gtd = ProtoField.new("Gtd", "nse.nseegr.orderentry.nnfdirect.v1.3.gtd", ftypes.INT32, nil, nil, nil, "This field contains the number of days for a GTD Order")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.header_timestamp = ProtoField.new("Header Timestamp", "nse.nseegr.orderentry.nnfdirect.v1.3.headertimestamp", ftypes.INT64, nil, nil, nil, "Host end field, carrying nanoseconds since midnight 01-Jan-1980 on the transaction codes listed in the appendix")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.initiator_type = ProtoField.new("Initiator Type", "nse.nseegr.orderentry.nnfdirect.v1.3.initiatortype", ftypes.INT16, nil, nil, nil, "Whether the auction was initiated by control or by a trader")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_alpha_char = ProtoField.new("Inner Alpha Char", "nse.nseegr.orderentry.nnfdirect.v1.3.inneralphachar", ftypes.STRING, nil, nil, nil, "First two characters of Symbol when the record carries one")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_error_code = ProtoField.new("Inner Error Code", "nse.nseegr.orderentry.nnfdirect.v1.3.innererrorcode", ftypes.INT16, nil, nil, nil, "Type of error")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_header = ProtoField.new("Inner Header", "nse.nseegr.orderentry.nnfdirect.v1.3.innerheader", ftypes.STRING, nil, nil, nil, "Forty byte header prefacing each downloaded record")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_log_time_utc = ProtoField.new("Inner Log Time", "nse.nseegr.orderentry.nnfdirect.v1.3.innerlogtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was logged")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_log_time = ProtoField.new("Inner Log Time", "nse.nseegr.orderentry.nnfdirect.v1.3.innerlogtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was logged")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_message_length = ProtoField.new("Inner Message Length", "nse.nseegr.orderentry.nnfdirect.v1.3.innermessagelength", ftypes.INT16, nil, nil, nil, "Length of the record including this header")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_time_stamp_1_utc = ProtoField.new("Inner Time Stamp 1", "nse.nseegr.orderentry.nnfdirect.v1.3.innertimestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message arrives at the trading system host")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_time_stamp_1 = ProtoField.new("Inner Time Stamp 1", "nse.nseegr.orderentry.nnfdirect.v1.3.innertimestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message arrives at the trading system host")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_time_stamp_2 = ProtoField.new("Inner Time Stamp 2", "nse.nseegr.orderentry.nnfdirect.v1.3.innertimestamp2", ftypes.UINT64, nil, nil, nil, "Reserved for the host")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_timestamp = ProtoField.new("Inner Timestamp", "nse.nseegr.orderentry.nnfdirect.v1.3.innertimestamp", ftypes.INT64, nil, nil, nil, "Time stamped at the trading system")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_trader_id = ProtoField.new("Inner Trader Id", "nse.nseegr.orderentry.nnfdirect.v1.3.innertraderid", ftypes.INT32, nil, nil, nil, "User Id")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_transaction_code = ProtoField.new("Inner Transaction Code", "nse.nseegr.orderentry.nnfdirect.v1.3.innertransactioncode", ftypes.INT16, nil, nil, nil, "Transaction code naming the record carried")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inquirydata = ProtoField.new("Inquirydata", "nse.nseegr.orderentry.nnfdirect.v1.3.inquirydata", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.instrument_type = ProtoField.new("Instrument Type", "nse.nseegr.orderentry.nnfdirect.v1.3.instrumenttype", ftypes.INT16, nil, nil, nil, "This field contains the instrument type of the security. It can be one of the following: ‘0’ - EGR ‘1’ - Preference Shares ‘2’ - Debentures ‘3’ - Warrants ‘4’ - Miscellaneous")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.interest = ProtoField.new("Interest", "nse.nseegr.orderentry.nnfdirect.v1.3.interest", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.interest_payment_date_utc = ProtoField.new("Interest Payment Date", "nse.nseegr.orderentry.nnfdirect.v1.3.interestpaymentdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the interest payment date of the issue")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.interest_payment_date = ProtoField.new("Interest Payment Date", "nse.nseegr.orderentry.nnfdirect.v1.3.interestpaymentdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the interest payment date of the issue")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.ioc = ProtoField.new("Ioc", "nse.nseegr.orderentry.nnfdirect.v1.3.ioc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Immediate or cancel order")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.ip_address = ProtoField.new("Ip Address", "nse.nseegr.orderentry.nnfdirect.v1.3.ipaddress", ftypes.STRING, nil, nil, nil, "IP address assigned by exchange")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.isin_number = ProtoField.new("Isin Number", "nse.nseegr.orderentry.nnfdirect.v1.3.isinnumber", ftypes.STRING, nil, nil, nil, "This field contains ISIN number of the security")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.issue_maturity_date_utc = ProtoField.new("Issue Maturity Date", "nse.nseegr.orderentry.nnfdirect.v1.3.issuematuritydate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the maturity date")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.issue_maturity_date = ProtoField.new("Issue Maturity Date", "nse.nseegr.orderentry.nnfdirect.v1.3.issuematuritydate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the maturity date")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.issue_start_date_utc = ProtoField.new("Issue Start Date", "nse.nseegr.orderentry.nnfdirect.v1.3.issuestartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date of issue of the security")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.issue_start_date = ProtoField.new("Issue Start Date", "nse.nseegr.orderentry.nnfdirect.v1.3.issuestartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date of issue of the security")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.issued_capital = ProtoField.new("Issued Capital", "nse.nseegr.orderentry.nnfdirect.v1.3.issuedcapital", ftypes.DOUBLE, nil, nil, nil, "This field will be no longer applicable and will contain a predefined default value as 999999999999")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_activity_reference = ProtoField.new("Last Activity Reference", "nse.nseegr.orderentry.nnfdirect.v1.3.lastactivityreference", ftypes.INT64, nil, nil, nil, "This field should be set to zero while sending the order entry request")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_modified_utc = ProtoField.new("Last Modified", "nse.nseegr.orderentry.nnfdirect.v1.3.lastmodified.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "If the order has been modified, this field contains the time when the order was last modified")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_modified = ProtoField.new("Last Modified", "nse.nseegr.orderentry.nnfdirect.v1.3.lastmodified", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "If the order has been modified, this field contains the time when the order was last modified")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_password_change_date_utc = ProtoField.new("Last Password Change Date", "nse.nseegr.orderentry.nnfdirect.v1.3.lastpasswordchangedate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_password_change_date = ProtoField.new("Last Password Change Date", "nse.nseegr.orderentry.nnfdirect.v1.3.lastpasswordchangedate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_password_change_date_time_utc = ProtoField.new("Last Password Change Date Time", "nse.nseegr.orderentry.nnfdirect.v1.3.lastpasswordchangedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_password_change_date_time = ProtoField.new("Last Password Change Date Time", "nse.nseegr.orderentry.nnfdirect.v1.3.lastpasswordchangedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_update_participant_time_utc = ProtoField.new("Last Update Participant Time", "nse.nseegr.orderentry.nnfdirect.v1.3.lastupdateparticipanttime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_update_participant_time = ProtoField.new("Last Update Participant Time", "nse.nseegr.orderentry.nnfdirect.v1.3.lastupdateparticipanttime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_update_security_time_utc = ProtoField.new("Last Update Security Time", "nse.nseegr.orderentry.nnfdirect.v1.3.lastupdatesecuritytime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field should contain the time when the security information was last updated")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_update_security_time = ProtoField.new("Last Update Security Time", "nse.nseegr.orderentry.nnfdirect.v1.3.lastupdatesecuritytime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field should contain the time when the security information was last updated")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.listing_date_utc = ProtoField.new("Listing Date", "nse.nseegr.orderentry.nnfdirect.v1.3.listingdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date of listing")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.listing_date = ProtoField.new("Listing Date", "nse.nseegr.orderentry.nnfdirect.v1.3.listingdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date of listing")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.local_database_data = ProtoField.new("Local Database Data", "nse.nseegr.orderentry.nnfdirect.v1.3.localdatabasedata", ftypes.STRING, nil, nil, nil, "Record body selected by Inner Transaction Code")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.local_update_date_time_utc = ProtoField.new("Local Update Date Time", "nse.nseegr.orderentry.nnfdirect.v1.3.localupdatedatetime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the local database update date and time")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.local_update_date_time = ProtoField.new("Local Update Date Time", "nse.nseegr.orderentry.nnfdirect.v1.3.localupdatedatetime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the local database update date and time")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.log_time_utc = ProtoField.new("Log Time", "nse.nseegr.orderentry.nnfdirect.v1.3.logtime.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message was generated by the trading system")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.log_time = ProtoField.new("Log Time", "nse.nseegr.orderentry.nnfdirect.v1.3.logtime", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message was generated by the trading system")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.market_index = ProtoField.new("Market Index", "nse.nseegr.orderentry.nnfdirect.v1.3.marketindex", ftypes.INT32, nil, nil, nil, "This field contains the current market index")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.market_type = ProtoField.new("Market Type", "nse.nseegr.orderentry.nnfdirect.v1.3.markettype", ftypes.INT16, nil, nil, nil, "This field should contain the value to denote the type of market, • ‘1’ for Normal Market")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.maximum_gtc_days = ProtoField.new("Maximum Gtc Days", "nse.nseegr.orderentry.nnfdirect.v1.3.maximumgtcdays", ftypes.INT16)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.message_download_data = ProtoField.new("Message Download Data", "nse.nseegr.orderentry.nnfdirect.v1.3.messagedownloaddata", ftypes.STRING, nil, nil, nil, "Record body selected by Inner Transaction Code")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.message_length = ProtoField.new("Message Length", "nse.nseegr.orderentry.nnfdirect.v1.3.messagelength", ftypes.INT16, nil, nil, nil, "Length of the message including the message header, twenty two less than Packet Length")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.min_fill_aon = ProtoField.new("Min Fill Aon", "nse.nseegr.orderentry.nnfdirect.v1.3.minfillaon", ftypes.INT32)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.minimum_fill = ProtoField.new("Minimum Fill", "nse.nseegr.orderentry.nnfdirect.v1.3.minimumfill", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40, "Security is eligible for minimum fill orders")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.mkt = ProtoField.new("Mkt", "nse.nseegr.orderentry.nnfdirect.v1.3.mkt", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Market order")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.mod_cxl_by = ProtoField.new("Mod Cxl By", "nse.nseegr.orderentry.nnfdirect.v1.3.modcxlby", ftypes.STRING, nil, nil, nil, "This field denotes which person has modified or cancelled a particular order")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.modified = ProtoField.new("Modified", "nse.nseegr.orderentry.nnfdirect.v1.3.modified", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Order has been modified")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.msg = ProtoField.new("Msg", "nse.nseegr.orderentry.nnfdirect.v1.3.msg", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.msg_length = ProtoField.new("Msg Length", "nse.nseegr.orderentry.nnfdirect.v1.3.msglength", ftypes.INT16)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.name = ProtoField.new("Name", "nse.nseegr.orderentry.nnfdirect.v1.3.name", ftypes.STRING, nil, nil, nil, "This field contains the security name")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.new_password = ProtoField.new("New Password", "nse.nseegr.orderentry.nnfdirect.v1.3.newpassword", ftypes.STRING, nil, nil, nil, "This field should contain the new password entered by the user")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.new_volume = ProtoField.new("New Volume", "nse.nseegr.orderentry.nnfdirect.v1.3.newvolume", ftypes.INT32, nil, nil, nil, "This field value should be same as that of FillQuantity")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.nnf_field = ProtoField.new("Nnf Field", "nse.nseegr.orderentry.nnfdirect.v1.3.nnffield", ftypes.DOUBLE, nil, nil, nil, "This field should contain a 15 digit a unique identifier for various products deployed as per Exchange circular download ref no")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.no_delivery_end_date_utc = ProtoField.new("No Delivery End Date", "nse.nseegr.orderentry.nnfdirect.v1.3.nodeliveryenddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date from when physical delivery of share certificates starts after book closure")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.no_delivery_end_date = ProtoField.new("No Delivery End Date", "nse.nseegr.orderentry.nnfdirect.v1.3.nodeliveryenddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date from when physical delivery of share certificates starts after book closure")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.no_delivery_start_date_utc = ProtoField.new("No Delivery Start Date", "nse.nseegr.orderentry.nnfdirect.v1.3.nodeliverystartdate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date from when physical delivery of share certificates is stopped for book closure")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.no_delivery_start_date = ProtoField.new("No Delivery Start Date", "nse.nseegr.orderentry.nnfdirect.v1.3.nodeliverystartdate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date from when physical delivery of share certificates is stopped for book closure")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.normal = ProtoField.new("Normal", "nse.nseegr.orderentry.nnfdirect.v1.3.normal", ftypes.INT16, nil, nil, nil, "This field contains a value assigned for market status. Values are: ‘0’ if it is Preopen ‘1’ if it is Open ‘2’ if it is Closed ‘3’ if it is Preopen end")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.normal_market = ProtoField.new("Normal Market", "nse.nseegr.orderentry.nnfdirect.v1.3.normalmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x8000, "Broker is eligible to trade in the normal market")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.normal_market_status = ProtoField.new("Normal Market Status", "nse.nseegr.orderentry.nnfdirect.v1.3.normalmarketstatus", ftypes.INT16, nil, nil, nil, "This field should contain the latest Normal Market status available at TWS")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.number_of_records = ProtoField.new("Number Of Records", "nse.nseegr.orderentry.nnfdirect.v1.3.numberofrecords", ftypes.INT16, nil, nil, nil, "This field contains the number of markets for which Market Statistics is being sent")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.odd_lot_market_status = ProtoField.new("Odd Lot Market Status", "nse.nseegr.orderentry.nnfdirect.v1.3.oddlotmarketstatus", ftypes.INT16, nil, nil, nil, "This field should contain the latest Odd Lot Market status available at TWS")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.oddlot = ProtoField.new("Oddlot", "nse.nseegr.orderentry.nnfdirect.v1.3.oddlot", ftypes.INT16, nil, nil, nil, "This field contains a value assigned for market status. Values are: ‘0’ if it is Preopen ‘1’ if it is Open ‘2’ if it is Closed ‘3’ if it is Preopen end")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.oddlot_market = ProtoField.new("Oddlot Market", "nse.nseegr.orderentry.nnfdirect.v1.3.oddlotmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x4000, "Odd lot market eligibility, as Table 8.2 prints it. Table 8.1 reserves this bit and EGR has no odd lot market")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.oe_remarks = ProtoField.new("Oe Remarks", "nse.nseegr.orderentry.nnfdirect.v1.3.oeremarks", ftypes.STRING, nil, nil, nil, "This field may contain any remarks that the dealer can enter about the order in this field")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.on_stop = ProtoField.new("On Stop", "nse.nseegr.orderentry.nnfdirect.v1.3.onstop", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Stop loss order")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.op_broker_id = ProtoField.new("Op Broker Id", "nse.nseegr.orderentry.nnfdirect.v1.3.opbrokerid", ftypes.STRING, nil, nil, nil, "This field will always be blank")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.op_order_number = ProtoField.new("Op Order Number", "nse.nseegr.orderentry.nnfdirect.v1.3.opordernumber", ftypes.DOUBLE, nil, nil, nil, "This field will always be blank")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_eight = ProtoField.new("Order Flags Reserved Eight", "nse.nseegr.orderentry.nnfdirect.v1.3.orderflagsreservedeight", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0080, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_nine = ProtoField.new("Order Flags Reserved Nine", "nse.nseegr.orderentry.nnfdirect.v1.3.orderflagsreservednine", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0100, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_one = ProtoField.new("Order Flags Reserved One", "nse.nseegr.orderentry.nnfdirect.v1.3.orderflagsreservedone", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_ten = ProtoField.new("Order Flags Reserved Ten", "nse.nseegr.orderentry.nnfdirect.v1.3.orderflagsreservedten", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0200, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_three = ProtoField.new("Order Flags Reserved Three", "nse.nseegr.orderentry.nnfdirect.v1.3.orderflagsreservedthree", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_twelve = ProtoField.new("Order Flags Reserved Twelve", "nse.nseegr.orderentry.nnfdirect.v1.3.orderflagsreservedtwelve", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_number = ProtoField.new("Order Number", "nse.nseegr.orderentry.nnfdirect.v1.3.ordernumber", ftypes.DOUBLE, nil, nil, nil, "This field contains an Order Number assigned to the order")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_qty_limit = ProtoField.new("Order Qty Limit", "nse.nseegr.orderentry.nnfdirect.v1.3.orderqtylimit", ftypes.DOUBLE)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_val_limit = ProtoField.new("Order Val Limit", "nse.nseegr.orderentry.nnfdirect.v1.3.ordervallimit", ftypes.DOUBLE, nil, nil, nil, "This field should contain Order Limit to be Set in lakhs Valid values: 0 to 9999999.99 This is to be multiplied by (100000*100) before sending to the trading system host")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.original_vol = ProtoField.new("Original Vol", "nse.nseegr.orderentry.nnfdirect.v1.3.originalvol", ftypes.INT32, nil, nil, nil, "This field contains the Original traded volume")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.packet_length = ProtoField.new("Packet Length", "nse.nseegr.orderentry.nnfdirect.v1.3.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the entire packet including this field, capped at 1024 bytes")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.packet_sequence_number = ProtoField.new("Packet Sequence Number", "nse.nseegr.orderentry.nnfdirect.v1.3.packetsequencenumber", ftypes.UINT32, nil, nil, nil, "Echoed back on responses to order related requests, zero on a non encrypting connection")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.page_indicator = ProtoField.new("Page Indicator", "nse.nseegr.orderentry.nnfdirect.v1.3.pageindicator", ftypes.STRING, nil, nil, nil, "This field is to help the user browse through various pages of information")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.pan = ProtoField.new("Pan", "nse.nseegr.orderentry.nnfdirect.v1.3.pan", ftypes.STRING, nil, nil, nil, "This field shall contain the PAN (Permanent Account Number / PAN_EXEMPT) - This field shall be mandatory for all orders (client / participant / PRO orders)")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.participant_type = ProtoField.new("Participant Type", "nse.nseegr.orderentry.nnfdirect.v1.3.participanttype", ftypes.STRING, nil, nil, nil, "Since only exchange can initiate the auction, this field should not be set to ‘I’ for initiator")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.participate_in_market_index = ProtoField.new("Participate In Market Index", "nse.nseegr.orderentry.nnfdirect.v1.3.participateinmarketindex", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x80, "Security participates in the market index")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.password = ProtoField.new("Password", "nse.nseegr.orderentry.nnfdirect.v1.3.password", ftypes.STRING, nil, nil, nil, "This field should contain the password entered by the user")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.permitted_to_trade = ProtoField.new("Permitted To Trade", "nse.nseegr.orderentry.nnfdirect.v1.3.permittedtotrade", ftypes.INT16, nil, nil, nil, "This field contains one of the following values: ‘0’ - Listed but not permitted to trade ‘1’ - Permitted to trade ‘2’ - BSE listed (BSE exclusive security will be available, however trading on the same will be allowed only in case of outage at BSE)")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.port = ProtoField.new("Port", "nse.nseegr.orderentry.nnfdirect.v1.3.port", ftypes.INT32, nil, nil, nil, "Port Number given by exchange")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.preopen = ProtoField.new("Preopen", "nse.nseegr.orderentry.nnfdirect.v1.3.preopen", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Order belongs to the pre open session")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.price = ProtoField.new("Price", "nse.nseegr.orderentry.nnfdirect.v1.3.price", ftypes.DOUBLE, nil, nil, nil, "This field should contain the price at which the order is placed")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.pro_client = ProtoField.new("Pro Client", "nse.nseegr.orderentry.nnfdirect.v1.3.proclient", ftypes.INT16, nil, nil, nil, "This field should contain one of the following values based on the order entering is on behalf of the broker or a trader")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.purpose = ProtoField.new("Purpose", "nse.nseegr.orderentry.nnfdirect.v1.3.purpose", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.purpose_indicator = ProtoField.new("Purpose Indicator", "nse.nseegr.orderentry.nnfdirect.v1.3.purposeindicator", ftypes.STRING, nil, nil, nil, "Flags packed into 1 byte")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.purpose_reserved = ProtoField.new("Purpose Reserved", "nse.nseegr.orderentry.nnfdirect.v1.3.purposereserved", ftypes.UINT8, nil, base.DEC, 0x03, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.re_admission_date_utc = ProtoField.new("Re Admission Date", "nse.nseegr.orderentry.nnfdirect.v1.3.readmissiondate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date of readmission")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.re_admission_date = ProtoField.new("Re Admission Date", "nse.nseegr.orderentry.nnfdirect.v1.3.readmissiondate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date of readmission")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reason_code = ProtoField.new("Reason Code", "nse.nseegr.orderentry.nnfdirect.v1.3.reasoncode", ftypes.INT16, nil, nil, nil, "This field contains the reason code for a particular order request rejection or order being frozen")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.record_date_utc = ProtoField.new("Record Date", "nse.nseegr.orderentry.nnfdirect.v1.3.recorddate.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "This field contains the date of record changed")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.record_date = ProtoField.new("Record Date", "nse.nseegr.orderentry.nnfdirect.v1.3.recorddate", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "This field contains the date of record changed")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.registration_checksum = ProtoField.new("Registration Checksum", "nse.nseegr.orderentry.nnfdirect.v1.3.registrationchecksum", ftypes.BYTES, nil, nil, nil, "Md5 digest of the registration's message data, which is never encrypted")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.remaining_vol = ProtoField.new("Remaining Vol", "nse.nseegr.orderentry.nnfdirect.v1.3.remainingvol", ftypes.INT32, nil, nil, nil, "This field contains the volume remaining after trade(s)")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.remark = ProtoField.new("Remark", "nse.nseegr.orderentry.nnfdirect.v1.3.remark", ftypes.STRING, nil, nil, nil, "This field contains remarks")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.request_for_open_orders = ProtoField.new("Request For Open Orders", "nse.nseegr.orderentry.nnfdirect.v1.3.requestforopenorders", ftypes.STRING, nil, nil, nil, "This field should be set to ‘G’ if GTC and GTD orders are to be downloaded")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.requested_by = ProtoField.new("Requested By", "nse.nseegr.orderentry.nnfdirect.v1.3.requestedby", ftypes.INT16, nil, nil, nil, "This field indicates which side (Buy/Sell) of the trade is to be modified/cancelled")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_1 = ProtoField.new("Reserved 1", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_10 = ProtoField.new("Reserved 10", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved10", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_14 = ProtoField.new("Reserved 14", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved14", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_16 = ProtoField.new("Reserved 16", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_2 = ProtoField.new("Reserved 2", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved2", ftypes.BYTES, nil, nil, nil, "This field is reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_24 = ProtoField.new("Reserved 24", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved24", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_25 = ProtoField.new("Reserved 25", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved25", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_26 = ProtoField.new("Reserved 26", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved26", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_4 = ProtoField.new("Reserved 4", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_5 = ProtoField.new("Reserved 5", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved5", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_52 = ProtoField.new("Reserved 52", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved52", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_56 = ProtoField.new("Reserved 56", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved56", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_6 = ProtoField.new("Reserved 6", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved6", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_60 = ProtoField.new("Reserved 60", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved60", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_7 = ProtoField.new("Reserved 7", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved7", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_8 = ProtoField.new("Reserved 8", "nse.nseegr.orderentry.nnfdirect.v1.3.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.response_order_number = ProtoField.new("Response Order Number", "nse.nseegr.orderentry.nnfdirect.v1.3.responseordernumber", ftypes.DOUBLE)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.rights = ProtoField.new("Rights", "nse.nseegr.orderentry.nnfdirect.v1.3.rights", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x40)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sec_info = ProtoField.new("Sec Info", "nse.nseegr.orderentry.nnfdirect.v1.3.secinfo", ftypes.STRING, nil, nil, nil, "SEC_INFO")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_default_settlement_period = ProtoField.new("Second Default Settlement Period", "nse.nseegr.orderentry.nnfdirect.v1.3.seconddefaultsettlementperiod", ftypes.INT16, nil, nil, nil, "Default Settlement Period")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_reserved_1 = ProtoField.new("Second Reserved 1", "nse.nseegr.orderentry.nnfdirect.v1.3.secondreserved1", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_reserved_16 = ProtoField.new("Second Reserved 16", "nse.nseegr.orderentry.nnfdirect.v1.3.secondreserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_reserved_2 = ProtoField.new("Second Reserved 2", "nse.nseegr.orderentry.nnfdirect.v1.3.secondreserved2", ftypes.BYTES, nil, nil, nil, "This field is reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_reserved_4 = ProtoField.new("Second Reserved 4", "nse.nseegr.orderentry.nnfdirect.v1.3.secondreserved4", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_reserved_8 = ProtoField.new("Second Reserved 8", "nse.nseegr.orderentry.nnfdirect.v1.3.secondreserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.secuirity_eligibility_per_market = ProtoField.new("Secuirity Eligibility Per Market", "nse.nseegr.orderentry.nnfdirect.v1.3.secuirityeligibilitypermarket", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_eligibility_indicator = ProtoField.new("Security Eligibility Indicator", "nse.nseegr.orderentry.nnfdirect.v1.3.securityeligibilityindicator", ftypes.STRING, nil, nil, nil, "Flags packed into 1 byte")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_eligibility_reserved = ProtoField.new("Security Eligibility Reserved", "nse.nseegr.orderentry.nnfdirect.v1.3.securityeligibilityreserved", ftypes.UINT8, nil, base.DEC, 0x7F, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_eligible_indicator = ProtoField.new("Security Eligible Indicator", "nse.nseegr.orderentry.nnfdirect.v1.3.securityeligibleindicator", ftypes.STRING, nil, nil, nil, "Flags packed into 1 byte")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_eligible_indicators = ProtoField.new("Security Eligible Indicators", "nse.nseegr.orderentry.nnfdirect.v1.3.securityeligibleindicators", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_eligible_reserved = ProtoField.new("Security Eligible Reserved", "nse.nseegr.orderentry.nnfdirect.v1.3.securityeligiblereserved", ftypes.UINT8, nil, base.DEC, 0x1F, "Reserved")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_status_per_market = ProtoField.new("Security Status Per Market", "nse.nseegr.orderentry.nnfdirect.v1.3.securitystatuspermarket", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sell_account_number = ProtoField.new("Sell Account Number", "nse.nseegr.orderentry.nnfdirect.v1.3.sellaccountnumber", ftypes.STRING, nil, nil, nil, "This field should contain the Account Number of the trade on Sell side")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sell_broker_id = ProtoField.new("Sell Broker Id", "nse.nseegr.orderentry.nnfdirect.v1.3.sellbrokerid", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sell_pan = ProtoField.new("Sell Pan", "nse.nseegr.orderentry.nnfdirect.v1.3.sellpan", ftypes.STRING, nil, nil, nil, "This field shall contain the PAN (Permanent Account Number/PAN_EXEMPT)")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sequence_number = ProtoField.new("Sequence Number", "nse.nseegr.orderentry.nnfdirect.v1.3.sequencenumber", ftypes.DOUBLE, nil, nil, nil, "This field should be set to numerical zero while sending the request to host")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.series = ProtoField.new("Series", "nse.nseegr.orderentry.nnfdirect.v1.3.series", ftypes.STRING, nil, nil, nil, "Series of the security")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.server_message_data = ProtoField.new("Server Message Data", "nse.nseegr.orderentry.nnfdirect.v1.3.servermessagedata", ftypes.STRING, nil, nil, nil, "The message data the exchange sends, a Message Header first, as every interactive message has; on an encrypting connection, what is encrypted")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.server_registration_packet = ProtoField.new("Server Registration Packet", "nse.nseegr.orderentry.nnfdirect.v1.3.serverregistrationpacket", ftypes.STRING, nil, nil, nil, "Secure Box Registration Response, the exchange's first packet on the connection, never encrypted")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.server_session_packet = ProtoField.new("Server Session Packet", "nse.nseegr.orderentry.nnfdirect.v1.3.serversessionpacket", ftypes.STRING, nil, nil, nil, "Every packet the exchange sends after its registration response")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.session_key = ProtoField.new("Session Key", "nse.nseegr.orderentry.nnfdirect.v1.3.sessionkey", ftypes.STRING, nil, nil, nil, "Session key received in GR_RESPONSE(2401)")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.settlement_period = ProtoField.new("Settlement Period", "nse.nseegr.orderentry.nnfdirect.v1.3.settlementperiod", ftypes.INT16, nil, nil, nil, "Settlement period of the security")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.settlement_type = ProtoField.new("Settlement Type", "nse.nseegr.orderentry.nnfdirect.v1.3.settlementtype", ftypes.INT16, nil, nil, nil, "This field contains the settlement type")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.settlor = ProtoField.new("Settlor", "nse.nseegr.orderentry.nnfdirect.v1.3.settlor", ftypes.STRING, nil, nil, nil, "This field contains the ID of the participants who are responsible for settling the trades through the custodians")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.show_index = ProtoField.new("Show Index", "nse.nseegr.orderentry.nnfdirect.v1.3.showindex", ftypes.STRING, nil, nil, nil, "‘T’ = to use Trimmed-NNF protocol with Total Traded Quantity and Value Data Type Change. Note: Only Trimmed-NNF protocol is supported by Direct Interface")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.solicitor_period = ProtoField.new("Solicitor Period", "nse.nseegr.orderentry.nnfdirect.v1.3.solicitorperiod", ftypes.INT16, nil, nil, nil, "This field contains the default solicitor period for auction")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.spot = ProtoField.new("Spot", "nse.nseegr.orderentry.nnfdirect.v1.3.spot", ftypes.INT16, nil, nil, nil, "This field contains a value assigned for market status. Values are: ‘0’ if it is Preopen ‘1’ if it is Open ‘2’ if it is Closed ‘3’ if it is Preopen end")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.spot_market = ProtoField.new("Spot Market", "nse.nseegr.orderentry.nnfdirect.v1.3.spotmarket", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x2000, "Spot market eligibility, as Table 8.2 prints it. Table 8.1 reserves this bit and EGR has no spot market")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.spot_market_status = ProtoField.new("Spot Market Status", "nse.nseegr.orderentry.nnfdirect.v1.3.spotmarketstatus", ftypes.INT16, nil, nil, nil, "This field should contain the latest Spot Market status available at TWS")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.st_order_flags = ProtoField.new("St Order Flags", "nse.nseegr.orderentry.nnfdirect.v1.3.storderflags", ftypes.STRING, nil, nil, nil, "Flags packed into 2 bytes")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.status = ProtoField.new("Status", "nse.nseegr.orderentry.nnfdirect.v1.3.status", ftypes.INT16, nil, nil, nil, "Status of the security in one market")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.stpc = ProtoField.new("Stpc", "nse.nseegr.orderentry.nnfdirect.v1.3.stpc", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Self trade prevention check")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.surv_ind = ProtoField.new("Surv Ind", "nse.nseegr.orderentry.nnfdirect.v1.3.survind", ftypes.INT16, nil, nil, nil, "Indicator for security in Surveillance Measure")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.suspended = ProtoField.new("Suspended", "nse.nseegr.orderentry.nnfdirect.v1.3.suspended", ftypes.STRING, nil, nil, nil, "This field specifies whether the security is suspended or not")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.symbol = ProtoField.new("Symbol", "nse.nseegr.orderentry.nnfdirect.v1.3.symbol", ftypes.STRING, nil, nil, nil, "Symbol of the security")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.terminal_idle_time = ProtoField.new("Terminal Idle Time", "nse.nseegr.orderentry.nnfdirect.v1.3.terminalidletime", ftypes.INT16, nil, nil, nil, "This field contains the idle time of the TWS terminal")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.third_default_settlement_period = ProtoField.new("Third Default Settlement Period", "nse.nseegr.orderentry.nnfdirect.v1.3.thirddefaultsettlementperiod", ftypes.INT16, nil, nil, nil, "Default Settlement Period")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.third_reserved_16 = ProtoField.new("Third Reserved 16", "nse.nseegr.orderentry.nnfdirect.v1.3.thirdreserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.third_reserved_2 = ProtoField.new("Third Reserved 2", "nse.nseegr.orderentry.nnfdirect.v1.3.thirdreserved2", ftypes.BYTES, nil, nil, nil, "This field is reserved for future use")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.tick_size = ProtoField.new("Tick Size", "nse.nseegr.orderentry.nnfdirect.v1.3.ticksize", ftypes.DOUBLE, nil, nil, nil, "This field contains the Tick size")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.time_stamp_1_utc = ProtoField.new("Time Stamp 1", "nse.nseegr.orderentry.nnfdirect.v1.3.timestamp1.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Time the message arrived at the trading system host, in jiffies; zero when sent to the host")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.time_stamp_1 = ProtoField.new("Time Stamp 1", "nse.nseegr.orderentry.nnfdirect.v1.3.timestamp1", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Time the message arrived at the trading system host, in jiffies; zero when sent to the host")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.time_stamp_2 = ProtoField.new("Time Stamp 2", "nse.nseegr.orderentry.nnfdirect.v1.3.timestamp2", ftypes.UINT64, nil, nil, nil, "Set by the host: the number of the machine the packet comes from on an order entry connection, the stream number on a drop copy one; zero when sent to the host")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.token = ProtoField.new("Token", "nse.nseegr.orderentry.nnfdirect.v1.3.token", ftypes.INT32, nil, nil, nil, "This field contains the token number of the security being updated")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.token_and_eligibility = ProtoField.new("Token And Eligibility", "nse.nseegr.orderentry.nnfdirect.v1.3.tokenandeligibility", ftypes.STRING)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.total_buy = ProtoField.new("Total Buy", "nse.nseegr.orderentry.nnfdirect.v1.3.totalbuy", ftypes.INT32, nil, nil, nil, "Total buy quantity in the auction")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.total_sell = ProtoField.new("Total Sell", "nse.nseegr.orderentry.nnfdirect.v1.3.totalsell", ftypes.INT32, nil, nil, nil, "Total sell quantity in the auction")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.total_vol_remaining = ProtoField.new("Total Vol Remaining", "nse.nseegr.orderentry.nnfdirect.v1.3.totalvolremaining", ftypes.INT32, nil, nil, nil, "This field specifies the total quantity remaining from the original quantity after trade(s)")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.traded = ProtoField.new("Traded", "nse.nseegr.orderentry.nnfdirect.v1.3.traded", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0040, "Order has traded at least partly")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trader_id = ProtoField.new("Trader Id", "nse.nseegr.orderentry.nnfdirect.v1.3.traderid", ftypes.INT32, nil, nil, nil, "This field should contain the user ID")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trader_name = ProtoField.new("Trader Name", "nse.nseegr.orderentry.nnfdirect.v1.3.tradername", ftypes.STRING, nil, nil, nil, "This field when received from the host contains the user’s name")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trader_num = ProtoField.new("Trader Num", "nse.nseegr.orderentry.nnfdirect.v1.3.tradernum", ftypes.INT32, nil, nil, nil, "This field contains the trader’s or user ID")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.transaction_code = ProtoField.new("Transaction Code", "nse.nseegr.orderentry.nnfdirect.v1.3.transactioncode", ftypes.INT16, nil, nil, nil, "Type of message sent or received")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trd_mod_cxl_bit = ProtoField.new("Trd Mod Cxl Bit", "nse.nseegr.orderentry.nnfdirect.v1.3.trdmodcxlbit", ftypes.STRING, nil, nil, nil, "This field should contain user’s Trade Cancellation Status to be set")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trigger_price = ProtoField.new("Trigger Price", "nse.nseegr.orderentry.nnfdirect.v1.3.triggerprice", ftypes.DOUBLE, nil, nil, nil, "This field is applicable only for a Stop Loss order and should be a multiple of the tick size")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_id = ProtoField.new("User Id", "nse.nseegr.orderentry.nnfdirect.v1.3.userid", ftypes.INT32, nil, nil, nil, "This field should contain User ID of user/broker")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_limits = ProtoField.new("User Limits", "nse.nseegr.orderentry.nnfdirect.v1.3.userlimits", ftypes.STRING, nil, nil, nil, "USER_LIMITS")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_order_buy_value_limit = ProtoField.new("User Order Buy Value Limit", "nse.nseegr.orderentry.nnfdirect.v1.3.userorderbuyvaluelimit", ftypes.DOUBLE, nil, nil, nil, "Buy value limit set for the user")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_order_sell_value_limit = ProtoField.new("User Order Sell Value Limit", "nse.nseegr.orderentry.nnfdirect.v1.3.userordersellvaluelimit", ftypes.DOUBLE, nil, nil, nil, "Sell value limit set for the user")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_type = ProtoField.new("User Type", "nse.nseegr.orderentry.nnfdirect.v1.3.usertype", ftypes.INT16, nil, nil, nil, "This field indicates the type of user")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.version_number = ProtoField.new("Version Number", "nse.nseegr.orderentry.nnfdirect.v1.3.versionnumber", ftypes.INT32, nil, nil, nil, "This field should contain the version number of the trading system")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.vol_filled_today = ProtoField.new("Vol Filled Today", "nse.nseegr.orderentry.nnfdirect.v1.3.volfilledtoday", ftypes.INT32, nil, nil, nil, "This field contains the quantity traded today")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.volume = ProtoField.new("Volume", "nse.nseegr.orderentry.nnfdirect.v1.3.volume", ftypes.INT32, nil, nil, nil, "This field should specify the quantity of the order placed")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.volume_filled_today = ProtoField.new("Volume Filled Today", "nse.nseegr.orderentry.nnfdirect.v1.3.volumefilledtoday", ftypes.INT32, nil, nil, nil, "This field contains the total quantity traded in a day")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.volume_freeze_percent = ProtoField.new("Volume Freeze Percent", "nse.nseegr.orderentry.nnfdirect.v1.3.volumefreezepercent", ftypes.INT16, nil, nil, nil, "This field will be no longer applicable")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.warning_percent = ProtoField.new("Warning Percent", "nse.nseegr.orderentry.nnfdirect.v1.3.warningpercent", ftypes.INT16, nil, nil, nil, "This field contains the warning percentage")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.workstation_number = ProtoField.new("Workstation Number", "nse.nseegr.orderentry.nnfdirect.v1.3.workstationnumber", ftypes.STRING)

-- Nse NseEgr OrderEntry NnfDirect 1.3 Framing
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.client_direct_packet = ProtoField.new("Client Direct Packet", "nse.nseegr.orderentry.nnfdirect.v1.3.clientdirectpacket", ftypes.STRING, nil, nil, nil, "One framed interactive message sent by the firm")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.client_packet = ProtoField.new("Client Packet", "nse.nseegr.orderentry.nnfdirect.v1.3.clientpacket", ftypes.STRING, nil, nil, nil, "Nnf direct interface Tcp block of one or more packets sent by the firm")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.message_header = ProtoField.new("Message Header", "nse.nseegr.orderentry.nnfdirect.v1.3.messageheader", ftypes.STRING, nil, nil, nil, "MESSAGE_HEADER")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.packet_header = ProtoField.new("Packet Header", "nse.nseegr.orderentry.nnfdirect.v1.3.packetheader", ftypes.STRING, nil, nil, nil, "Packet Length and Sequence number, the first six bytes of the direct interface's twenty two byte packet header; its last sixteen open each packet body branch")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.server_direct_packet = ProtoField.new("Server Direct Packet", "nse.nseegr.orderentry.nnfdirect.v1.3.serverdirectpacket", ftypes.STRING, nil, nil, nil, "One framed interactive message sent by the exchange")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.server_packet = ProtoField.new("Server Packet", "nse.nseegr.orderentry.nnfdirect.v1.3.serverpacket", ftypes.STRING, nil, nil, nil, "Nnf direct interface Tcp block of one or more packets sent by the exchange")

-- Nse NseEgr OrderEntry 1.3 Application Messages
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_inquiry_request_message = ProtoField.new("Auction Inquiry Request Message", "nse.nseegr.orderentry.nnfdirect.v1.3.auctioninquiryrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as AUCTION_INQUIRY_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_inquiry_response_message = ProtoField.new("Auction Inquiry Response Message", "nse.nseegr.orderentry.nnfdirect.v1.3.auctioninquiryresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as AUCTION_INQUIRY_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.box_sign_off_message = ProtoField.new("Box Sign Off Message", "nse.nseegr.orderentry.nnfdirect.v1.3.boxsignoffmessage", ftypes.STRING, nil, nil, nil, "Sent as BOX_SIGN_OFF")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.box_sign_on_request_message = ProtoField.new("Box Sign On Request Message", "nse.nseegr.orderentry.nnfdirect.v1.3.boxsignonrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as BOX_SIGN_ON_REQUEST_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.box_sign_on_response_message = ProtoField.new("Box Sign On Response Message", "nse.nseegr.orderentry.nnfdirect.v1.3.boxsignonresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as BOX_SIGN_ON_REQUEST_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_order_value_limit_update_in_message = ProtoField.new("Branch Order Value Limit Update In Message", "nse.nseegr.orderentry.nnfdirect.v1.3.branchordervaluelimitupdateinmessage", ftypes.STRING, nil, nil, nil, "Sent as BRANCH_ORDER_LIMIT_UPDATE_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_order_value_limit_update_out_message = ProtoField.new("Branch Order Value Limit Update Out Message", "nse.nseegr.orderentry.nnfdirect.v1.3.branchordervaluelimitupdateoutmessage", ftypes.STRING, nil, nil, nil, "Sent as BRANCH_ORDER_LIMIT_UPDATE_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.cancel_on_logout_status_request_message = ProtoField.new("Cancel On Logout Status Request Message", "nse.nseegr.orderentry.nnfdirect.v1.3.cancelonlogoutstatusrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as COL_USER_STATUS_CHANGE _IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.cancel_on_logout_status_response_message = ProtoField.new("Cancel On Logout Status Response Message", "nse.nseegr.orderentry.nnfdirect.v1.3.cancelonlogoutstatusresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as COL_USER_STATUS_CHANGE _OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.control_message_to_trader_message = ProtoField.new("Control Message To Trader Message", "nse.nseegr.orderentry.nnfdirect.v1.3.controlmessagetotradermessage", ftypes.STRING, nil, nil, nil, "Sent as CTRL_MSG_TO_TRADER")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.error_response_message = ProtoField.new("Error Response Message", "nse.nseegr.orderentry.nnfdirect.v1.3.errorresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as ERROR_RESPONSE_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.gateway_router_request_message = ProtoField.new("Gateway Router Request Message", "nse.nseegr.orderentry.nnfdirect.v1.3.gatewayrouterrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as GR_REQUEST")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.gateway_router_response_message = ProtoField.new("Gateway Router Response Message", "nse.nseegr.orderentry.nnfdirect.v1.3.gatewayrouterresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as GR_RESPONSE")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.message_download_request_message = ProtoField.new("Message Download Request Message", "nse.nseegr.orderentry.nnfdirect.v1.3.messagedownloadrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as DOWNLOAD_REQUEST")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.message_record_message = ProtoField.new("Message Record Message", "nse.nseegr.orderentry.nnfdirect.v1.3.messagerecordmessage", ftypes.STRING, nil, nil, nil, "Carries one message download record wrapped in an inner header (Table 18). The list of transaction codes sizes MESSAGE_RECORD at 40 bytes, the header alone; Table 18 prints 80 to 512 bytes with a Data field after the header, and its fields are transcribed")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_entry_in_message = ProtoField.new("Order Entry In Message", "nse.nseegr.orderentry.nnfdirect.v1.3.orderentryinmessage", ftypes.STRING, nil, nil, nil, "Sent as BOARD_LOT_IN, ORDER_MOD_IN, KILL_SWITCH_IN, ORDER_CANCEL_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_entry_out_message = ProtoField.new("Order Entry Out Message", "nse.nseegr.orderentry.nnfdirect.v1.3.orderentryoutmessage", ftypes.STRING, nil, nil, nil, "Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT, ORDER_CANCEL_REJECT, and others")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_entry_short_message = ProtoField.new("Order Entry Short Message", "nse.nseegr.orderentry.nnfdirect.v1.3.orderentryshortmessage", ftypes.STRING, nil, nil, nil, "Sent as BOARD_LOT_OUT, ORDER_CANCEL_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_limit_update_in_message = ProtoField.new("Order Limit Update In Message", "nse.nseegr.orderentry.nnfdirect.v1.3.orderlimitupdateinmessage", ftypes.STRING, nil, nil, nil, "Sent as DEALER_LIMIT_UPDATE_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_limit_update_out_message = ProtoField.new("Order Limit Update Out Message", "nse.nseegr.orderentry.nnfdirect.v1.3.orderlimitupdateoutmessage", ftypes.STRING, nil, nil, nil, "Sent as DEALER_LIMIT_UPDATE_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.password_reset_in_message = ProtoField.new("Password Reset In Message", "nse.nseegr.orderentry.nnfdirect.v1.3.passwordresetinmessage", ftypes.STRING, nil, nil, nil, "Sent as RESET_PASSWORD_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.password_reset_out_message = ProtoField.new("Password Reset Out Message", "nse.nseegr.orderentry.nnfdirect.v1.3.passwordresetoutmessage", ftypes.STRING, nil, nil, nil, "Sent as RESET_PASSWORD_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.secure_box_registration_request_message = ProtoField.new("Secure Box Registration Request Message", "nse.nseegr.orderentry.nnfdirect.v1.3.secureboxregistrationrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as SECURE_BOX_REGISTRATION_REQUE")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_master_change_message = ProtoField.new("Security Master Change Message", "nse.nseegr.orderentry.nnfdirect.v1.3.securitymasterchangemessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_SECURITY_MSTR_CHG")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_status_change_message = ProtoField.new("Security Status Change Message", "nse.nseegr.orderentry.nnfdirect.v1.3.securitystatuschangemessage", ftypes.STRING, nil, nil, nil, "Sent as BCAST_SECURITY_STATUS_CHG, BCAST_SECURITY_STATUS_CHG_PREO")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sign_on_request_in_message = ProtoField.new("Sign On Request In Message", "nse.nseegr.orderentry.nnfdirect.v1.3.signonrequestinmessage", ftypes.STRING, nil, nil, nil, "Sent as SIGN_ON_REQUEST_IN, SIGN_OFF_TRADER_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sign_on_request_out_message = ProtoField.new("Sign On Request Out Message", "nse.nseegr.orderentry.nnfdirect.v1.3.signonrequestoutmessage", ftypes.STRING, nil, nil, nil, "Sent as SIGN_OFF_TRADER_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sign_on_response_message = ProtoField.new("Sign On Response Message", "nse.nseegr.orderentry.nnfdirect.v1.3.signonresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as SIGN_ON_REQUEST_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.system_information_message = ProtoField.new("System Information Message", "nse.nseegr.orderentry.nnfdirect.v1.3.systeminformationmessage", ftypes.STRING, nil, nil, nil, "Sent as SYSTEM_INFORMATION_OUT, PARTIAL_SYSTEM_INFORMATION")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trade_confirmation_message = ProtoField.new("Trade Confirmation Message", "nse.nseegr.orderentry.nnfdirect.v1.3.tradeconfirmationmessage", ftypes.STRING, nil, nil, nil, "Sent as ON_STOP_NOTIFICATION, TRADE_CONFIRMATION, TRADE_CANCEL_CONFIRM, TRADE_CANCEL_REJECT, and others")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trade_inquiry_in_message = ProtoField.new("Trade Inquiry In Message", "nse.nseegr.orderentry.nnfdirect.v1.3.tradeinquiryinmessage", ftypes.STRING, nil, nil, nil, "Sent as TRADE_CANCEL_IN, TRADE_MOD_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trade_inquiry_out_message = ProtoField.new("Trade Inquiry Out Message", "nse.nseegr.orderentry.nnfdirect.v1.3.tradeinquiryoutmessage", ftypes.STRING, nil, nil, nil, "Sent as TRADE_ERROR, TRADE_CANCEL_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trade_modification_cancellation_status_request_message = ProtoField.new("Trade Modification Cancellation Status Request Message", "nse.nseegr.orderentry.nnfdirect.v1.3.trademodificationcancellationstatusrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as TRD_MOD_CXL_STATUS_CHANGE _IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trade_modification_cancellation_status_response_message = ProtoField.new("Trade Modification Cancellation Status Response Message", "nse.nseegr.orderentry.nnfdirect.v1.3.trademodificationcancellationstatusresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as TRD_MOD_CXL_STATUS_CHANGE _OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.update_local_database_data_message = ProtoField.new("Update Local Database Data Message", "nse.nseegr.orderentry.nnfdirect.v1.3.updatelocaldatabasedatamessage", ftypes.STRING, nil, nil, nil, "Carries one local database record wrapped in an inner header")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.update_local_database_header_message = ProtoField.new("Update Local Database Header Message", "nse.nseegr.orderentry.nnfdirect.v1.3.updatelocaldatabaseheadermessage", ftypes.STRING, nil, nil, nil, "Sent as UPDATE_LOCALDB_HEADER")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.update_local_database_request_message = ProtoField.new("Update Local Database Request Message", "nse.nseegr.orderentry.nnfdirect.v1.3.updatelocaldatabaserequestmessage", ftypes.STRING, nil, nil, nil, "Sent as UPDATE_LOCALDB_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.update_local_database_trailer_message = ProtoField.new("Update Local Database Trailer Message", "nse.nseegr.orderentry.nnfdirect.v1.3.updatelocaldatabasetrailermessage", ftypes.STRING, nil, nil, nil, "Sent as UPDATE_LOCALDB_TRAILER")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_order_value_limit_update_in_message = ProtoField.new("User Order Value Limit Update In Message", "nse.nseegr.orderentry.nnfdirect.v1.3.userordervaluelimitupdateinmessage", ftypes.STRING, nil, nil, nil, "Sent as USER_ORDER_LIMIT_UPDATE_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_order_value_limit_update_out_message = ProtoField.new("User Order Value Limit Update Out Message", "nse.nseegr.orderentry.nnfdirect.v1.3.userordervaluelimitupdateoutmessage", ftypes.STRING, nil, nil, nil, "Sent as USER_ORDER_LIMIT_UPDATE_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_unlock_approval_rejection_message = ProtoField.new("User Unlock Approval Rejection Message", "nse.nseegr.orderentry.nnfdirect.v1.3.userunlockapprovalrejectionmessage", ftypes.STRING, nil, nil, nil, "Sent as USER_ADDR_UNLOCK_APPROVE_OUT, USER_ADDR_UNLOCK_REJECT_OUT")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_unlock_request_message = ProtoField.new("User Unlock Request Message", "nse.nseegr.orderentry.nnfdirect.v1.3.userunlockrequestmessage", ftypes.STRING, nil, nil, nil, "Sent as USER_ADDR_UNLOCK_IN")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_unlock_requested_response_message = ProtoField.new("User Unlock Requested Response Message", "nse.nseegr.orderentry.nnfdirect.v1.3.userunlockrequestedresponsemessage", ftypes.STRING, nil, nil, nil, "Sent as USER_ADDR_UNLOCK_OUT")

-- Nse NseEgr OrderEntry 1.3 Session Messages
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.header_record_message = ProtoField.new("Header Record Message", "nse.nseegr.orderentry.nnfdirect.v1.3.headerrecordmessage", ftypes.BYTES, nil, nil, nil, "Opens the message download for a stream")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.secure_box_registration_response_message = ProtoField.new("Secure Box Registration Response Message", "nse.nseegr.orderentry.nnfdirect.v1.3.secureboxregistrationresponsemessage", ftypes.BYTES, nil, nil, nil, "The trading system answers a secure box registration")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sign_off_confirmation_message = ProtoField.new("Sign Off Confirmation Message", "nse.nseegr.orderentry.nnfdirect.v1.3.signoffconfirmationmessage", ftypes.BYTES, nil, nil, nil, "The trading system confirms the trader is signed off")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.system_information_request_message = ProtoField.new("System Information Request Message", "nse.nseegr.orderentry.nnfdirect.v1.3.systeminformationrequestmessage", ftypes.BYTES, nil, nil, nil, "A trader asks the trading system for its system information")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trailer_record_message = ProtoField.new("Trailer Record Message", "nse.nseegr.orderentry.nnfdirect.v1.3.trailerrecordmessage", ftypes.BYTES, nil, nil, nil, "Signals the message download is complete for a stream")

-- Nse NseEgr OrderEntry NnfDirect 1.3 Generated Fields
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inquirydata_index = ProtoField.new("Inquirydata Index", "nse.nseegr.orderentry.nnfdirect.v1.3.inquirydataindex", ftypes.UINT16)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.secuirity_eligibility_per_market_index = ProtoField.new("Secuirity Eligibility Per Market Index", "nse.nseegr.orderentry.nnfdirect.v1.3.secuirityeligibilitypermarketindex", ftypes.UINT16)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_status_per_market_index = ProtoField.new("Security Status Per Market Index", "nse.nseegr.orderentry.nnfdirect.v1.3.securitystatuspermarketindex", ftypes.UINT16)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.token_and_eligibility_index = ProtoField.new("Token And Eligibility Index", "nse.nseegr.orderentry.nnfdirect.v1.3.tokenandeligibilityindex", ftypes.UINT16)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.undecoded = ProtoExpert.new("nse.nseegr.orderentry.nnfdirect.v1.3.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.trailing_bytes = ProtoExpert.new("nse.nseegr.orderentry.nnfdirect.v1.3.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.packet_length_too_small = ProtoExpert.new("nse.nseegr.orderentry.nnfdirect.v1.3.packetlengthtoosmall", "Packet Length too small to reach the end of its Packet Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.checksum_incorrect = ProtoExpert.new("nse.nseegr.orderentry.nnfdirect.v1.3.checksumincorrect", "Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.registration_checksum_incorrect = ProtoExpert.new("nse.nseegr.orderentry.nnfdirect.v1.3.registrationchecksumincorrect", "Registration Checksum incorrect: not the checksum of the bytes it covers", expert.group.CHECKSUM, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nse NseEgr OrderEntry NnfDirect 1.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "DateTime Local", 2 },
  { 2, "DateTime Utc", 3 },
  { 3, "DateTime Asia/Kolkata", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset = 0

-- Checksums are verified only where the reader asks
nse_nseegr_orderentry_nnfdirect_v1_3.verify_checksums = false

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

-- Nse NseEgr OrderEntry NnfDirect 1.3 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true

-- Register Nse NseEgr OrderEntry NnfDirect 1.3 Show Options
omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")

omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.zone_offset = Pref.string("Asia/Kolkata Utc Offset", "", "Offset of Asia/Kolkata from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.verify_checksums = Pref.bool("Verify Checksums", false, "Compute each checksum the protocol carries and compare it with the one sent. Off by default: a capture taken on the sending host often holds checksums filled in after it was captured")

-- Handle changed preferences
function omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_application_messages then
    show.application_messages = omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_application_messages
  end
  if show.headers ~= omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_headers then
    show.headers = omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_headers
  end
  if show.padding ~= omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_padding then
    show.padding = omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_padding
  end
  if show.structs ~= omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_structs then
    show.structs = omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_structs
  end
  if show.indexes ~= omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_indexes then
    show.indexes = omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.show_indexes
  end
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format ~= omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.timestamp_format then
    nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format = omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset = 0

  if hours then
    nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset = -nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset
  end
  if nse_nseegr_orderentry_nnfdirect_v1_3.verify_checksums ~= omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.verify_checksums then
    nse_nseegr_orderentry_nnfdirect_v1_3.verify_checksums = omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.verify_checksums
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


-- Md5 digest constants (RFC 1321): the integer part of 2^32 times abs(sin(i)), and each step's rotation
local md5_sines = {}
for index = 1, 64 do
  md5_sines[index] = math.floor(math.abs(math.sin(index)) * 4294967296) & 0xFFFFFFFF
end
local md5_shifts = {
  7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22, 7, 12, 17, 22,
  5, 9, 14, 20, 5, 9, 14, 20, 5, 9, 14, 20, 5, 9, 14, 20,
  4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23, 4, 11, 16, 23,
  6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21, 6, 10, 15, 21
}

-- Md5 digest: the range hashed, the checksum's own bytes left out or counted as zeros
local function digest_md5(range, skip, length, zeroed)
  local covered = range:raw()
  local message = covered:sub(1, skip)..(zeroed and string.rep("\0", length) or "")..covered:sub(skip + length + 1)
  local size = #message

  message = message.."\128"..string.rep("\0", (55 - size) % 64)..string.pack("<I8", size * 8)

  local h0, h1, h2, h3 = 0x67452301, 0xEFCDAB89, 0x98BADCFE, 0x10325476

  for chunk = 1, #message, 64 do
    local words = { string.unpack("<I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4I4", message, chunk) }
    local a, b, c, d = h0, h1, h2, h3

    for step = 0, 63 do
      local f, g
      if step < 16 then
        f = (b & c) | (~b & d)
        g = step
      elseif step < 32 then
        f = (d & b) | (~d & c)
        g = (5 * step + 1) % 16
      elseif step < 48 then
        f = b ~ c ~ d
        g = (3 * step + 5) % 16
      else
        f = c ~ (b | ~d)
        g = (7 * step) % 16
      end

      f = (f + a + md5_sines[step + 1] + words[g + 1]) & 0xFFFFFFFF
      local shift = md5_shifts[step + 1]
      a, d, c = d, c, b
      b = (b + (((f << shift) | (f >> (32 - shift))) & 0xFFFFFFFF)) & 0xFFFFFFFF
    end

    h0 = (h0 + a) & 0xFFFFFFFF
    h1 = (h1 + b) & 0xFFFFFFFF
    h2 = (h2 + c) & 0xFFFFFFFF
    h3 = (h3 + d) & 0xFFFFFFFF
  end

  local digest = string.pack("<I4I4I4I4", h0, h1, h2, h3)
  local spelled = {}

  for index = 1, #digest do
    spelled[index] = string.format("%02X", digest:byte(index))
  end

  return table.concat(spelled, " ")
end
-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Nse NseEgr OrderEntry NnfDirect 1.3 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Account Num: This field contains the Account Number or Client code

nse_nseegr_orderentry_nnfdirect_v1_3.account_num = {}

-- Size: Account Num
nse_nseegr_orderentry_nnfdirect_v1_3.account_num.size = 10

-- Display: Account Num
nse_nseegr_orderentry_nnfdirect_v1_3.account_num.display = function(value)
  return "Account Num: "..value
end

-- Dissect: Account Num
nse_nseegr_orderentry_nnfdirect_v1_3.account_num.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.account_num.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.account_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.account_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Account Number: If the order is entered on behalf of a trader, the trader account number should
-- be specified in this field

nse_nseegr_orderentry_nnfdirect_v1_3.account_number = {}

-- Size: Account Number
nse_nseegr_orderentry_nnfdirect_v1_3.account_number.size = 10

-- Display: Account Number
nse_nseegr_orderentry_nnfdirect_v1_3.account_number.display = function(value)
  return "Account Number: "..value
end

-- Dissect: Account Number
nse_nseegr_orderentry_nnfdirect_v1_3.account_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.account_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.account_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Action Code: This field contains the action code to indicate the action taken

nse_nseegr_orderentry_nnfdirect_v1_3.action_code = {}

-- Size: Action Code
nse_nseegr_orderentry_nnfdirect_v1_3.action_code.size = 3

-- Display: Action Code
nse_nseegr_orderentry_nnfdirect_v1_3.action_code.display = function(value)
  return "Action Code: "..value
end

-- Dissect: Action Code
nse_nseegr_orderentry_nnfdirect_v1_3.action_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.action_code.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.action_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.action_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Activity Time: This field contains the time when the activity took place

nse_nseegr_orderentry_nnfdirect_v1_3.activity_time = {}

-- Size: Activity Time
nse_nseegr_orderentry_nnfdirect_v1_3.activity_time.size = 4

-- Parse: Activity Time
nse_nseegr_orderentry_nnfdirect_v1_3.activity_time.parse = TvbRange.int

-- Dissect: Activity Time
nse_nseegr_orderentry_nnfdirect_v1_3.activity_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.activity_time.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.activity_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.activity_time
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.activity_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Activity Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Activity Type: This field contains the activity type

nse_nseegr_orderentry_nnfdirect_v1_3.activity_type = {}

-- Size: Activity Type
nse_nseegr_orderentry_nnfdirect_v1_3.activity_type.size = 2

-- Display: Activity Type
nse_nseegr_orderentry_nnfdirect_v1_3.activity_type.labels = {
  ["1"] = "Activity Type: Original Order (1)",
  ["2"] = "Activity Type: Activity Trade (2)",
  ["3"] = "Activity Type: Activity Order Cancel (3)",
  ["4"] = "Activity Type: Activity Order Modify (4)",
  ["5"] = "Activity Type: Activity Trade Mod (5)",
  ["6"] = "Activity Type: Activity Trade Cxl 1 (6)",
  ["7"] = "Activity Type: Activity Trade Cxl 2 (7)",
  ["8"] = "Activity Type: Activity Batch Order Cancel (8)",
}

nse_nseegr_orderentry_nnfdirect_v1_3.activity_type.display = function(value)
  return nse_nseegr_orderentry_nnfdirect_v1_3.activity_type.labels[value] or "Activity Type: Unknown("..value..")"
end

-- Dissect: Activity Type
nse_nseegr_orderentry_nnfdirect_v1_3.activity_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.activity_type.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.activity_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.activity_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Algo Id: For Algo order this field shall contain the Algo ID issued by the exchange

nse_nseegr_orderentry_nnfdirect_v1_3.algo_id = {}

-- Size: Algo Id
nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.size = 4

-- Parse: Algo Id
nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.parse = TvbRange.int

-- Display: Algo Id
nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.display = function(value)
  return "Algo Id: "..value
end

-- Dissect: Algo Id
nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.algo_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Alpha Char: First two characters of Symbol when the message carries one

nse_nseegr_orderentry_nnfdirect_v1_3.alpha_char = {}

-- Size: Alpha Char
nse_nseegr_orderentry_nnfdirect_v1_3.alpha_char.size = 2

-- Display: Alpha Char
nse_nseegr_orderentry_nnfdirect_v1_3.alpha_char.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Alpha Char: No Value"
  end

  return "Alpha Char: "..value
end

-- Dissect: Alpha Char
nse_nseegr_orderentry_nnfdirect_v1_3.alpha_char.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.alpha_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.alpha_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.alpha_char, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auctioin Price: Price at which the auction matched, in paise, which the document spells
-- AuctioinPrice

nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price = {}

-- Size: Auctioin Price
nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.size = 4

-- Parse: Auctioin Price
nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.parse = TvbRange.int

-- Display: Auctioin Price
nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.display = function(value)
  return "Auctioin Price: "..value
end

-- Translate: Auctioin Price
nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.translate = function(raw)
  return raw/100
end

-- Dissect: Auctioin Price
nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auctioin_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction: This field contains a value assigned for market status. Values are: ‘0’ if it is Preopen
-- ‘1’ if it is Open ‘2’ if it is Closed ‘3’ if it is Preopen end

nse_nseegr_orderentry_nnfdirect_v1_3.auction = {}

-- Size: Auction
nse_nseegr_orderentry_nnfdirect_v1_3.auction.size = 2

-- Parse: Auction
nse_nseegr_orderentry_nnfdirect_v1_3.auction.parse = TvbRange.int

-- Display: Auction
nse_nseegr_orderentry_nnfdirect_v1_3.auction.display = function(value)
  return "Auction: "..value
end

-- Dissect: Auction
nse_nseegr_orderentry_nnfdirect_v1_3.auction.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.auction.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.auction.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.auction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Market Status: This field should contain the latest Auction Market status available at
-- TWS

nse_nseegr_orderentry_nnfdirect_v1_3.auction_market_status = {}

-- Size: Auction Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.auction_market_status.size = 2

-- Parse: Auction Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.auction_market_status.parse = TvbRange.int

-- Display: Auction Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.auction_market_status.display = function(value)
  return "Auction Market Status: "..value
end

-- Dissect: Auction Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.auction_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.auction_market_status.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.auction_market_status.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.auction_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_market_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction No: This field should contain the auction number

nse_nseegr_orderentry_nnfdirect_v1_3.auction_no = {}

-- Size: Auction No
nse_nseegr_orderentry_nnfdirect_v1_3.auction_no.size = 2

-- Parse: Auction No
nse_nseegr_orderentry_nnfdirect_v1_3.auction_no.parse = TvbRange.int

-- Display: Auction No
nse_nseegr_orderentry_nnfdirect_v1_3.auction_no.display = function(value)
  return "Auction No: "..value
end

-- Dissect: Auction No
nse_nseegr_orderentry_nnfdirect_v1_3.auction_no.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.auction_no.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.auction_no.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.auction_no.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_no, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Number: Auction number is available when initiation of auction is broadcast (Auction
-- Status Change Broadcast)

nse_nseegr_orderentry_nnfdirect_v1_3.auction_number = {}

-- Size: Auction Number
nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.size = 2

-- Parse: Auction Number
nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.parse = TvbRange.int

-- Display: Auction Number
nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.display = function(value)
  return "Auction Number: "..value
end

-- Dissect: Auction Number
nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Quantity: Quantity the auction matched

nse_nseegr_orderentry_nnfdirect_v1_3.auction_quantity = {}

-- Size: Auction Quantity
nse_nseegr_orderentry_nnfdirect_v1_3.auction_quantity.size = 4

-- Parse: Auction Quantity
nse_nseegr_orderentry_nnfdirect_v1_3.auction_quantity.parse = TvbRange.int

-- Display: Auction Quantity
nse_nseegr_orderentry_nnfdirect_v1_3.auction_quantity.display = function(value)
  return "Auction Quantity: "..value
end

-- Dissect: Auction Quantity
nse_nseegr_orderentry_nnfdirect_v1_3.auction_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.auction_quantity.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.auction_quantity.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.auction_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Status: Status of the auction

nse_nseegr_orderentry_nnfdirect_v1_3.auction_status = {}

-- Size: Auction Status
nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.size = 2

-- Parse: Auction Status
nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.parse = TvbRange.int

-- Display: Auction Status
nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.labels = {
  [1] = "Auction Status: Auction Pending Approval (1)",
  [2] = "Auction Status: Auction Pending (2)",
  [3] = "Auction Status: Open Competitor Period (3)",
  [4] = "Auction Status: Open Solicitor Period (4)",
  [5] = "Auction Status: Auction Matching (5)",
  [6] = "Auction Status: Auction Finished (6)",
  [7] = "Auction Status: Auction Cancelled (7)",
}

nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.display = function(value)
  return nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.labels[value] or "Auction Status: Unknown("..value..")"
end

-- Dissect: Auction Status
nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Buy Price: Best buy price in the auction, in paise

nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price = {}

-- Size: Best Buy Price
nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.size = 4

-- Parse: Best Buy Price
nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.parse = TvbRange.int

-- Display: Best Buy Price
nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.display = function(value)
  return "Best Buy Price: "..value
end

-- Translate: Best Buy Price
nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.translate = function(raw)
  return raw/100
end

-- Dissect: Best Buy Price
nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.best_buy_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Best Sell Price: Best sell price in the auction, in paise

nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price = {}

-- Size: Best Sell Price
nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.size = 4

-- Parse: Best Sell Price
nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.parse = TvbRange.int

-- Display: Best Sell Price
nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.display = function(value)
  return "Best Sell Price: "..value
end

-- Translate: Best Sell Price
nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.translate = function(raw)
  return raw/100
end

-- Dissect: Best Sell Price
nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.best_sell_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Board Lot Quantity: This field contains the board lot quantity

nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity = {}

-- Size: Board Lot Quantity
nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.size = 4

-- Parse: Board Lot Quantity
nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.parse = TvbRange.int

-- Display: Board Lot Quantity
nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.display = function(value)
  return "Board Lot Quantity: "..value
end

-- Dissect: Board Lot Quantity
nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.board_lot_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Book Closure End Date: This field contains the date when the record books in the company for
-- shareholder names ends

nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_end_date = {}

-- Size: Book Closure End Date
nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_end_date.size = 4

-- Parse: Book Closure End Date
nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_end_date.parse = TvbRange.int

-- Dissect: Book Closure End Date
nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_end_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.book_closure_end_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.book_closure_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Book Closure Start Date: This field contains the date when the record books in the company for
-- shareholder names starts

nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_start_date = {}

-- Size: Book Closure Start Date
nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_start_date.size = 4

-- Parse: Book Closure Start Date
nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_start_date.parse = TvbRange.int

-- Dissect: Book Closure Start Date
nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_start_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.book_closure_start_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.book_closure_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Book Closure Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Book Type: This field should contain the type of order

nse_nseegr_orderentry_nnfdirect_v1_3.book_type = {}

-- Size: Book Type
nse_nseegr_orderentry_nnfdirect_v1_3.book_type.size = 2

-- Parse: Book Type
nse_nseegr_orderentry_nnfdirect_v1_3.book_type.parse = TvbRange.int

-- Display: Book Type
nse_nseegr_orderentry_nnfdirect_v1_3.book_type.labels = {
  [1] = "Book Type: Regular Lot Order (1)",
  [2] = "Book Type: Special Terms Order (2)",
  [3] = "Book Type: Stop Loss Order (3)",
  [7] = "Book Type: Auction Order (7)",
}

nse_nseegr_orderentry_nnfdirect_v1_3.book_type.display = function(value)
  return nse_nseegr_orderentry_nnfdirect_v1_3.book_type.labels[value] or "Book Type: Unknown("..value..")"
end

-- Dissect: Book Type
nse_nseegr_orderentry_nnfdirect_v1_3.book_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.book_type.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.book_type.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.book_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.book_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Box Id: Exchange provided Box ID to be used for this connection

nse_nseegr_orderentry_nnfdirect_v1_3.box_id = {}

-- Size: Box Id
nse_nseegr_orderentry_nnfdirect_v1_3.box_id.size = 2

-- Parse: Box Id
nse_nseegr_orderentry_nnfdirect_v1_3.box_id.parse = TvbRange.int

-- Display: Box Id
nse_nseegr_orderentry_nnfdirect_v1_3.box_id.display = function(value)
  return "Box Id: "..value
end

-- Dissect: Box Id
nse_nseegr_orderentry_nnfdirect_v1_3.box_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.box_id.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.box_id.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.box_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.box_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Branch: This field should contain the branch number for which limit to be set

nse_nseegr_orderentry_nnfdirect_v1_3.branch = {}

-- Size: Branch
nse_nseegr_orderentry_nnfdirect_v1_3.branch.size = 2

-- Parse: Branch
nse_nseegr_orderentry_nnfdirect_v1_3.branch.parse = TvbRange.int

-- Display: Branch
nse_nseegr_orderentry_nnfdirect_v1_3.branch.display = function(value)
  return "Branch: "..value
end

-- Dissect: Branch
nse_nseegr_orderentry_nnfdirect_v1_3.branch.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.branch.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.branch.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.branch.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Branch Buy Value Limit: Buy value limit set for the branch

nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit = {}

-- Size: Branch Buy Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.size = 8

-- Parse: Branch Buy Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.parse = TvbRange.float

-- Display: Branch Buy Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.display = function(value)
  return "Branch Buy Value Limit: "..value
end

-- Translate: Branch Buy Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.translate = function(raw)
  return raw/10000000
end

-- Dissect: Branch Buy Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_buy_value_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Branch Id: This field should contain the Branch ID to which the broker belongs

nse_nseegr_orderentry_nnfdirect_v1_3.branch_id = {}

-- Size: Branch Id
nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.size = 2

-- Parse: Branch Id
nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.parse = TvbRange.int

-- Display: Branch Id
nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.display = function(value)
  return "Branch Id: "..value
end

-- Dissect: Branch Id
nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Branch Sell Value Limit: Sell value limit set for the branch

nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit = {}

-- Size: Branch Sell Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.size = 8

-- Parse: Branch Sell Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.parse = TvbRange.float

-- Display: Branch Sell Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.display = function(value)
  return "Branch Sell Value Limit: "..value
end

-- Translate: Branch Sell Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.translate = function(raw)
  return raw/10000000
end

-- Dissect: Branch Sell Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_sell_value_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broker Id: This field should contain the trading member ID

nse_nseegr_orderentry_nnfdirect_v1_3.broker_id = {}

-- Size: Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size = 5

-- Display: Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.display = function(value)
  return "Broker Id: "..value
end

-- Dissect: Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broker Name: This field should be set to blank This field contains the broker’s name (trading
-- member name)

nse_nseegr_orderentry_nnfdirect_v1_3.broker_name = {}

-- Size: Broker Name
nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.size = 26

-- Display: Broker Name
nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.display = function(value)
  return "Broker Name: "..value
end

-- Dissect: Broker Name
nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Broker Status: This field should be set to blank

nse_nseegr_orderentry_nnfdirect_v1_3.broker_status = {}

-- Size: Broker Status
nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.size = 1

-- Parse: Broker Status
nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.parse = TvbRange.string

-- Display: Broker Status
nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.display = function(value)
  return "Broker Status: "..value
end

-- Dissect: Broker Status
nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Account Number: This field should contain the Account Number of the trade on Buy side

nse_nseegr_orderentry_nnfdirect_v1_3.buy_account_number = {}

-- Size: Buy Account Number
nse_nseegr_orderentry_nnfdirect_v1_3.buy_account_number.size = 10

-- Display: Buy Account Number
nse_nseegr_orderentry_nnfdirect_v1_3.buy_account_number.display = function(value)
  return "Buy Account Number: "..value
end

-- Dissect: Buy Account Number
nse_nseegr_orderentry_nnfdirect_v1_3.buy_account_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.buy_account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.buy_account_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.buy_account_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Broker Id

nse_nseegr_orderentry_nnfdirect_v1_3.buy_broker_id = {}

-- Size: Buy Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.buy_broker_id.size = 5

-- Display: Buy Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.buy_broker_id.display = function(value)
  return "Buy Broker Id: "..value
end

-- Dissect: Buy Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.buy_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.buy_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.buy_broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.buy_broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Pan: This field shall contain the PAN (Permanent Account Number/PAN_EXEMPT)

nse_nseegr_orderentry_nnfdirect_v1_3.buy_pan = {}

-- Size: Buy Pan
nse_nseegr_orderentry_nnfdirect_v1_3.buy_pan.size = 10

-- Display: Buy Pan
nse_nseegr_orderentry_nnfdirect_v1_3.buy_pan.display = function(value)
  return "Buy Pan: "..value
end

-- Dissect: Buy Pan
nse_nseegr_orderentry_nnfdirect_v1_3.buy_pan.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.buy_pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.buy_pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.buy_pan, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell: This field should specify whether the order is a buy or sell

nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell = {}

-- Size: Buy Sell
nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.size = 2

-- Parse: Buy Sell
nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.parse = TvbRange.int

-- Display: Buy Sell
nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.display = function(value)
  return "Buy Sell: "..value
end

-- Dissect: Buy Sell
nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.buy_sell, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Call Auction 1 Market Status

nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_1_market_status = {}

-- Size: Call Auction 1 Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_1_market_status.size = 2

-- Parse: Call Auction 1 Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_1_market_status.parse = TvbRange.int

-- Display: Call Auction 1 Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_1_market_status.display = function(value)
  return "Call Auction 1 Market Status: "..value
end

-- Dissect: Call Auction 1 Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_1_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_1_market_status.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_1_market_status.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_1_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.call_auction_1_market_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Call Auction 2 Market Status

nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_2_market_status = {}

-- Size: Call Auction 2 Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_2_market_status.size = 2

-- Parse: Call Auction 2 Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_2_market_status.parse = TvbRange.int

-- Display: Call Auction 2 Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_2_market_status.display = function(value)
  return "Call Auction 2 Market Status: "..value
end

-- Dissect: Call Auction 2 Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_2_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_2_market_status.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_2_market_status.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_2_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.call_auction_2_market_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Checksum: Md5 digest of the plain message data, or the Gcm authentication tag under the new
-- encryption

nse_nseegr_orderentry_nnfdirect_v1_3.checksum = {}

-- Size: Checksum
nse_nseegr_orderentry_nnfdirect_v1_3.checksum.size = 16

-- Parse: Checksum
nse_nseegr_orderentry_nnfdirect_v1_3.checksum.parse = TvbRange.bytes

-- Display: Checksum
nse_nseegr_orderentry_nnfdirect_v1_3.checksum.display = function(value)
  return "Checksum: "..value
end

-- Dissect: Checksum
nse_nseegr_orderentry_nnfdirect_v1_3.checksum.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.checksum.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.checksum.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.checksum, range, range:raw(), display)

  -- Verified only where the reader asks: the Md5 of the bytes covered, its own left out
  if nse_nseegr_orderentry_nnfdirect_v1_3.verify_checksums then
    local start = offset
    local computed = digest_md5(buffer(start, buffer:len() - start), offset - start, length, false)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.checksum_incorrect, "Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Colo User Bit: This field should contain user’s COL status to be set

nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit = {}

-- Size: Colo User Bit
nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.size = 1

-- Parse: Colo User Bit
nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.parse = TvbRange.string

-- Display: Colo User Bit
nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.display = function(value)
  return "Colo User Bit: "..value
end

-- Dissect: Colo User Bit
nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.colo_user_bit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Competitor Period: This field contains the default competitor period for auction

nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period = {}

-- Size: Competitor Period
nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.size = 2

-- Parse: Competitor Period
nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.parse = TvbRange.int

-- Display: Competitor Period
nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.display = function(value)
  return "Competitor Period: "..value
end

-- Dissect: Competitor Period
nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.competitor_period, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Credit Rating: This field contains daily price range of the security

nse_nseegr_orderentry_nnfdirect_v1_3.credit_rating = {}

-- Size: Credit Rating
nse_nseegr_orderentry_nnfdirect_v1_3.credit_rating.size = 23

-- Display: Credit Rating
nse_nseegr_orderentry_nnfdirect_v1_3.credit_rating.display = function(value)
  return "Credit Rating: "..value
end

-- Dissect: Credit Rating
nse_nseegr_orderentry_nnfdirect_v1_3.credit_rating.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.credit_rating.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.credit_rating.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.credit_rating, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cryptographic Iv: Cryptographic IV (Initialization Vector) for both the encryption and decryption
-- of all messages between member application and allocated Gateway Server

nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_iv = {}

-- Size: Cryptographic Iv
nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_iv.size = 16

-- Display: Cryptographic Iv
nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_iv.display = function(value)
  return "Cryptographic Iv: "..value
end

-- Dissect: Cryptographic Iv
nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_iv.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_iv.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_iv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.cryptographic_iv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cryptographic Key: Cryptographic key for both the encryption and decryption of all messages
-- between member application and allocated Gateway Server

nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_key = {}

-- Size: Cryptographic Key
nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_key.size = 32

-- Display: Cryptographic Key
nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_key.display = function(value)
  return "Cryptographic Key: "..value
end

-- Dissect: Cryptographic Key
nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_key.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_key.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_key.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.cryptographic_key, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Data Payload: Record body, opaque until the master change structures are transcribed

nse_nseegr_orderentry_nnfdirect_v1_3.data_payload = {}

-- Display: Data Payload
nse_nseegr_orderentry_nnfdirect_v1_3.data_payload.display = function(value)
  return "Data Payload: "..value
end

-- Dissect runtime sized field: Data Payload
nse_nseegr_orderentry_nnfdirect_v1_3.data_payload.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.data_payload.display(value, packet, parent, size)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.data_payload, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Default Settlement Period

nse_nseegr_orderentry_nnfdirect_v1_3.default_settlement_period = {}

-- Size: Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.default_settlement_period.size = 2

-- Parse: Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.default_settlement_period.parse = TvbRange.int

-- Display: Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.default_settlement_period.display = function(value)
  return "Default Settlement Period: "..value
end

-- Dissect: Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.default_settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.default_settlement_period.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.default_settlement_period.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.default_settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.default_settlement_period, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Delete Flag: This field contains the status of the security, that is, whether the security is
-- deleted or not

nse_nseegr_orderentry_nnfdirect_v1_3.delete_flag = {}

-- Size: Delete Flag
nse_nseegr_orderentry_nnfdirect_v1_3.delete_flag.size = 1

-- Parse: Delete Flag
nse_nseegr_orderentry_nnfdirect_v1_3.delete_flag.parse = TvbRange.string

-- Display: Delete Flag
nse_nseegr_orderentry_nnfdirect_v1_3.delete_flag.display = function(value)
  return "Delete Flag: "..value
end

-- Dissect: Delete Flag
nse_nseegr_orderentry_nnfdirect_v1_3.delete_flag.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.delete_flag.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.delete_flag.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.delete_flag.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.delete_flag, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Disclosed Quantity Percent Allowed

nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_quantity_percent_allowed = {}

-- Size: Disclosed Quantity Percent Allowed
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_quantity_percent_allowed.size = 2

-- Parse: Disclosed Quantity Percent Allowed
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_quantity_percent_allowed.parse = TvbRange.int

-- Display: Disclosed Quantity Percent Allowed
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_quantity_percent_allowed.display = function(value)
  return "Disclosed Quantity Percent Allowed: "..value
end

-- Dissect: Disclosed Quantity Percent Allowed
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_quantity_percent_allowed.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_quantity_percent_allowed.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_quantity_percent_allowed.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_quantity_percent_allowed.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.disclosed_quantity_percent_allowed, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Disclosed Vol: This field should specify the quantity that has to be disclosed to the market

nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol = {}

-- Size: Disclosed Vol
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.size = 4

-- Parse: Disclosed Vol
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.parse = TvbRange.int

-- Display: Disclosed Vol
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.display = function(value)
  return "Disclosed Vol: "..value
end

-- Dissect: Disclosed Vol
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.disclosed_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Disclosed Vol Remaining: This field contains the disclosed volume remaining from the original
-- disclosed volume after trade(s)

nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining = {}

-- Size: Disclosed Vol Remaining
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.size = 4

-- Parse: Disclosed Vol Remaining
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.parse = TvbRange.int

-- Display: Disclosed Vol Remaining
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.display = function(value)
  return "Disclosed Vol Remaining: "..value
end

-- Dissect: Disclosed Vol Remaining
nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.disclosed_vol_remaining, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- End Time: This field contains the time the markets last closed and is sent as the number of
-- seconds since midnight of January 1, 1980

nse_nseegr_orderentry_nnfdirect_v1_3.end_time = {}

-- Size: End Time
nse_nseegr_orderentry_nnfdirect_v1_3.end_time.size = 4

-- Parse: End Time
nse_nseegr_orderentry_nnfdirect_v1_3.end_time.parse = TvbRange.int

-- Dissect: End Time
nse_nseegr_orderentry_nnfdirect_v1_3.end_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.end_time.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.end_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.end_time
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.end_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("End Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Entry Date Time: This field should be set to zero while sending the order entry request

nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time = {}

-- Size: Entry Date Time
nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.size = 4

-- Parse: Entry Date Time
nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.parse = TvbRange.int

-- Dissect: Entry Date Time
nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.entry_date_time
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.entry_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Entry Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Error Code: Zero when the request succeeded, otherwise an Error Response follows

nse_nseegr_orderentry_nnfdirect_v1_3.error_code = {}

-- Size: Error Code
nse_nseegr_orderentry_nnfdirect_v1_3.error_code.size = 2

-- Parse: Error Code
nse_nseegr_orderentry_nnfdirect_v1_3.error_code.parse = TvbRange.int

-- Display: Error Code
nse_nseegr_orderentry_nnfdirect_v1_3.error_code.display = function(value)
  -- Check if field has value
  if value == 0 then
    return "Error Code: No Error"
  end

  return "Error Code: "..value
end

-- Dissect: Error Code
nse_nseegr_orderentry_nnfdirect_v1_3.error_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.error_code.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.error_code.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.error_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Error Message

nse_nseegr_orderentry_nnfdirect_v1_3.error_message = {}

-- Size: Error Message
nse_nseegr_orderentry_nnfdirect_v1_3.error_message.size = 128

-- Display: Error Message
nse_nseegr_orderentry_nnfdirect_v1_3.error_message.display = function(value)
  return "Error Message: "..value
end

-- Dissect: Error Message
nse_nseegr_orderentry_nnfdirect_v1_3.error_message.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.error_message.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.error_message.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.error_message, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Exec Time Stamp: This field is used to store the time of writing to the order book

nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp = {}

-- Size: Exec Time Stamp
nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.size = 8

-- Parse: Exec Time Stamp
nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.parse = TvbRange.float

-- Display: Exec Time Stamp
nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.display = function(value)
  return "Exec Time Stamp: "..string.format("%.0f", value)
end

-- Dissect: Exec Time Stamp
nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.exec_time_stamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiry Date: This field contains the last date of trading before any corporate action

nse_nseegr_orderentry_nnfdirect_v1_3.expiry_date = {}

-- Size: Expiry Date
nse_nseegr_orderentry_nnfdirect_v1_3.expiry_date.size = 4

-- Parse: Expiry Date
nse_nseegr_orderentry_nnfdirect_v1_3.expiry_date.parse = TvbRange.int

-- Dissect: Expiry Date
nse_nseegr_orderentry_nnfdirect_v1_3.expiry_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.expiry_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.expiry_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.expiry_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.expiry_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expiry Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Expulsion Date: This field contains the date of expulsion

nse_nseegr_orderentry_nnfdirect_v1_3.expulsion_date = {}

-- Size: Expulsion Date
nse_nseegr_orderentry_nnfdirect_v1_3.expulsion_date.size = 4

-- Parse: Expulsion Date
nse_nseegr_orderentry_nnfdirect_v1_3.expulsion_date.parse = TvbRange.int

-- Dissect: Expulsion Date
nse_nseegr_orderentry_nnfdirect_v1_3.expulsion_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.expulsion_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.expulsion_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.expulsion_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.expulsion_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Expulsion Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Face Value: This field contains face value of the security

nse_nseegr_orderentry_nnfdirect_v1_3.face_value = {}

-- Size: Face Value
nse_nseegr_orderentry_nnfdirect_v1_3.face_value.size = 4

-- Parse: Face Value
nse_nseegr_orderentry_nnfdirect_v1_3.face_value.parse = TvbRange.int

-- Display: Face Value
nse_nseegr_orderentry_nnfdirect_v1_3.face_value.display = function(value)
  return "Face Value: "..value
end

-- Dissect: Face Value
nse_nseegr_orderentry_nnfdirect_v1_3.face_value.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.face_value.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.face_value.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.face_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.face_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Number: This field should contain the trade number of the trade to be modified

nse_nseegr_orderentry_nnfdirect_v1_3.fill_number = {}

-- Size: Fill Number
nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.size = 4

-- Parse: Fill Number
nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.parse = TvbRange.int

-- Display: Fill Number
nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.display = function(value)
  return "Fill Number: "..value
end

-- Dissect: Fill Number
nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.fill_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Price: This field should contain the price at which the trade took place

nse_nseegr_orderentry_nnfdirect_v1_3.fill_price = {}

-- Size: Fill Price
nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.size = 4

-- Parse: Fill Price
nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.parse = TvbRange.int

-- Display: Fill Price
nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.display = function(value)
  return "Fill Price: "..value
end

-- Translate: Fill Price
nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.translate = function(raw)
  return raw/100
end

-- Dissect: Fill Price
nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.fill_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fill Qty: This field contains the traded volume

nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty = {}

-- Size: Fill Qty
nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.size = 4

-- Parse: Fill Qty
nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.parse = TvbRange.int

-- Display: Fill Qty
nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.display = function(value)
  return "Fill Qty: "..value
end

-- Dissect: Fill Qty
nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.fill_qty, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler

nse_nseegr_orderentry_nnfdirect_v1_3.filler = {}

-- Size: Filler
nse_nseegr_orderentry_nnfdirect_v1_3.filler.size = 1

-- Parse: Filler
nse_nseegr_orderentry_nnfdirect_v1_3.filler.parse = TvbRange.bytes

-- Display: Filler
nse_nseegr_orderentry_nnfdirect_v1_3.filler.display = function(value)
  return "Filler: "..value
end

-- Dissect: Filler
nse_nseegr_orderentry_nnfdirect_v1_3.filler.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.filler.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.filler.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.filler.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.filler, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Filler 9: Filler

nse_nseegr_orderentry_nnfdirect_v1_3.filler_9 = {}

-- Size: Filler 9
nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.size = 1

-- Parse: Filler 9
nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.parse = TvbRange.bytes

-- Display: Filler 9
nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.display = function(value)
  return "Filler 9: "..value
end

-- Dissect: Filler 9
nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.filler_9, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Freeze Percent: This field will no longer be used to calculate Freeze Percent instead it will
-- have only the default value of 10000

nse_nseegr_orderentry_nnfdirect_v1_3.freeze_percent = {}

-- Size: Freeze Percent
nse_nseegr_orderentry_nnfdirect_v1_3.freeze_percent.size = 2

-- Parse: Freeze Percent
nse_nseegr_orderentry_nnfdirect_v1_3.freeze_percent.parse = TvbRange.int

-- Display: Freeze Percent
nse_nseegr_orderentry_nnfdirect_v1_3.freeze_percent.display = function(value)
  return "Freeze Percent: "..value
end

-- Dissect: Freeze Percent
nse_nseegr_orderentry_nnfdirect_v1_3.freeze_percent.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.freeze_percent.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.freeze_percent.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.freeze_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.freeze_percent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Good Till Date: This field should contain the number of days for a GTD order

nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date = {}

-- Size: Good Till Date
nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.size = 4

-- Parse: Good Till Date
nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.parse = TvbRange.int

-- Display: Good Till Date
nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.display = function(value)
  return "Good Till Date: "..value
end

-- Dissect: Good Till Date
nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.good_till_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Gtd: This field contains the number of days for a GTD Order

nse_nseegr_orderentry_nnfdirect_v1_3.gtd = {}

-- Size: Gtd
nse_nseegr_orderentry_nnfdirect_v1_3.gtd.size = 4

-- Parse: Gtd
nse_nseegr_orderentry_nnfdirect_v1_3.gtd.parse = TvbRange.int

-- Display: Gtd
nse_nseegr_orderentry_nnfdirect_v1_3.gtd.display = function(value)
  return "Gtd: "..value
end

-- Dissect: Gtd
nse_nseegr_orderentry_nnfdirect_v1_3.gtd.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.gtd.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.gtd.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.gtd.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.gtd, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Header Timestamp: Host end field, carrying nanoseconds since midnight 01-Jan-1980 on the
-- transaction codes listed in the appendix

nse_nseegr_orderentry_nnfdirect_v1_3.header_timestamp = {}

-- Size: Header Timestamp
nse_nseegr_orderentry_nnfdirect_v1_3.header_timestamp.size = 8

-- Parse: Header Timestamp
nse_nseegr_orderentry_nnfdirect_v1_3.header_timestamp.parse = TvbRange.int64

-- Display: Header Timestamp
nse_nseegr_orderentry_nnfdirect_v1_3.header_timestamp.display = function(value)
  return "Header Timestamp: "..value
end

-- Dissect: Header Timestamp
nse_nseegr_orderentry_nnfdirect_v1_3.header_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.header_timestamp.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.header_timestamp.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.header_timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.header_timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Initiator Type: Whether the auction was initiated by control or by a trader

nse_nseegr_orderentry_nnfdirect_v1_3.initiator_type = {}

-- Size: Initiator Type
nse_nseegr_orderentry_nnfdirect_v1_3.initiator_type.size = 2

-- Parse: Initiator Type
nse_nseegr_orderentry_nnfdirect_v1_3.initiator_type.parse = TvbRange.int

-- Display: Initiator Type
nse_nseegr_orderentry_nnfdirect_v1_3.initiator_type.display = function(value)
  return "Initiator Type: "..value
end

-- Dissect: Initiator Type
nse_nseegr_orderentry_nnfdirect_v1_3.initiator_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.initiator_type.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.initiator_type.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.initiator_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.initiator_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inner Alpha Char: First two characters of Symbol when the record carries one

nse_nseegr_orderentry_nnfdirect_v1_3.inner_alpha_char = {}

-- Size: Inner Alpha Char
nse_nseegr_orderentry_nnfdirect_v1_3.inner_alpha_char.size = 2

-- Display: Inner Alpha Char
nse_nseegr_orderentry_nnfdirect_v1_3.inner_alpha_char.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Inner Alpha Char: No Value"
  end

  return "Inner Alpha Char: "..value
end

-- Dissect: Inner Alpha Char
nse_nseegr_orderentry_nnfdirect_v1_3.inner_alpha_char.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.inner_alpha_char.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.inner_alpha_char.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_alpha_char, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inner Error Code: Type of error

nse_nseegr_orderentry_nnfdirect_v1_3.inner_error_code = {}

-- Size: Inner Error Code
nse_nseegr_orderentry_nnfdirect_v1_3.inner_error_code.size = 2

-- Parse: Inner Error Code
nse_nseegr_orderentry_nnfdirect_v1_3.inner_error_code.parse = TvbRange.int

-- Display: Inner Error Code
nse_nseegr_orderentry_nnfdirect_v1_3.inner_error_code.display = function(value)
  return "Inner Error Code: "..value
end

-- Dissect: Inner Error Code
nse_nseegr_orderentry_nnfdirect_v1_3.inner_error_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.inner_error_code.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.inner_error_code.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.inner_error_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_error_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inner Log Time: Time the message was logged

nse_nseegr_orderentry_nnfdirect_v1_3.inner_log_time = {}

-- Size: Inner Log Time
nse_nseegr_orderentry_nnfdirect_v1_3.inner_log_time.size = 4

-- Parse: Inner Log Time
nse_nseegr_orderentry_nnfdirect_v1_3.inner_log_time.parse = TvbRange.int

-- Dissect: Inner Log Time
nse_nseegr_orderentry_nnfdirect_v1_3.inner_log_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.inner_log_time.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.inner_log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_log_time
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_log_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Inner Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Inner Message Length: Length of the record including this header

nse_nseegr_orderentry_nnfdirect_v1_3.inner_message_length = {}

-- Size: Inner Message Length
nse_nseegr_orderentry_nnfdirect_v1_3.inner_message_length.size = 2

-- Parse: Inner Message Length
nse_nseegr_orderentry_nnfdirect_v1_3.inner_message_length.parse = TvbRange.int

-- Display: Inner Message Length
nse_nseegr_orderentry_nnfdirect_v1_3.inner_message_length.display = function(value)
  return "Inner Message Length: "..value
end

-- Dissect: Inner Message Length
nse_nseegr_orderentry_nnfdirect_v1_3.inner_message_length.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.inner_message_length.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.inner_message_length.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.inner_message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inner Time Stamp 1: Time the message arrives at the trading system host

nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_1 = {}

-- Size: Inner Time Stamp 1
nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_1.size = 8

-- Parse: Inner Time Stamp 1
nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_1.parse = TvbRange.uint64

-- Dissect: Inner Time Stamp 1
nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_1.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_time_stamp_1
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_time_stamp_1_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Inner Time Stamp 1: No Value")
    return offset + length, value
  end

  if value == UInt64(0x30303030, 0x30303030) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Inner Time Stamp 1: Zero Digits")
    return offset + length, value
  end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one;
  -- a jiffy is a 65536th of a second, its remainder scaled to nanoseconds
  local seconds = (value / 65536):tonumber() + 315532800
  local nanos = math.floor((value % 65536):tonumber() * 1000000000 / 65536)

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Inner Time Stamp 1: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Inner Time Stamp 2: Reserved for the host

nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_2 = {}

-- Size: Inner Time Stamp 2
nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_2.size = 8

-- Parse: Inner Time Stamp 2
nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_2.parse = TvbRange.uint64

-- Display: Inner Time Stamp 2
nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_2.display = function(value)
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
nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_2.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_2.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_time_stamp_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inner Timestamp: Time stamped at the trading system

nse_nseegr_orderentry_nnfdirect_v1_3.inner_timestamp = {}

-- Size: Inner Timestamp
nse_nseegr_orderentry_nnfdirect_v1_3.inner_timestamp.size = 8

-- Parse: Inner Timestamp
nse_nseegr_orderentry_nnfdirect_v1_3.inner_timestamp.parse = TvbRange.int64

-- Display: Inner Timestamp
nse_nseegr_orderentry_nnfdirect_v1_3.inner_timestamp.display = function(value)
  return "Inner Timestamp: "..value
end

-- Dissect: Inner Timestamp
nse_nseegr_orderentry_nnfdirect_v1_3.inner_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.inner_timestamp.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.inner_timestamp.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.inner_timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inner Trader Id: User Id

nse_nseegr_orderentry_nnfdirect_v1_3.inner_trader_id = {}

-- Size: Inner Trader Id
nse_nseegr_orderentry_nnfdirect_v1_3.inner_trader_id.size = 4

-- Parse: Inner Trader Id
nse_nseegr_orderentry_nnfdirect_v1_3.inner_trader_id.parse = TvbRange.int

-- Display: Inner Trader Id
nse_nseegr_orderentry_nnfdirect_v1_3.inner_trader_id.display = function(value)
  return "Inner Trader Id: "..value
end

-- Dissect: Inner Trader Id
nse_nseegr_orderentry_nnfdirect_v1_3.inner_trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.inner_trader_id.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.inner_trader_id.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.inner_trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_trader_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Inner Transaction Code: Transaction code naming the record carried

nse_nseegr_orderentry_nnfdirect_v1_3.inner_transaction_code = {}

-- Size: Inner Transaction Code
nse_nseegr_orderentry_nnfdirect_v1_3.inner_transaction_code.size = 2

-- Parse: Inner Transaction Code
nse_nseegr_orderentry_nnfdirect_v1_3.inner_transaction_code.parse = TvbRange.int

-- Display: Inner Transaction Code
nse_nseegr_orderentry_nnfdirect_v1_3.inner_transaction_code.display = function(value)
  return "Inner Transaction Code: "..value
end

-- Dissect: Inner Transaction Code
nse_nseegr_orderentry_nnfdirect_v1_3.inner_transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.inner_transaction_code.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.inner_transaction_code.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.inner_transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_transaction_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Type: This field contains the instrument type of the security. It can be one of the
-- following: ‘0’ - EGR ‘1’ - Preference Shares ‘2’ - Debentures ‘3’ - Warrants ‘4’ - Miscellaneous

nse_nseegr_orderentry_nnfdirect_v1_3.instrument_type = {}

-- Size: Instrument Type
nse_nseegr_orderentry_nnfdirect_v1_3.instrument_type.size = 2

-- Parse: Instrument Type
nse_nseegr_orderentry_nnfdirect_v1_3.instrument_type.parse = TvbRange.int

-- Display: Instrument Type
nse_nseegr_orderentry_nnfdirect_v1_3.instrument_type.display = function(value)
  return "Instrument Type: "..value
end

-- Dissect: Instrument Type
nse_nseegr_orderentry_nnfdirect_v1_3.instrument_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.instrument_type.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.instrument_type.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.instrument_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.instrument_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Interest Payment Date: This field contains the interest payment date of the issue

nse_nseegr_orderentry_nnfdirect_v1_3.interest_payment_date = {}

-- Size: Interest Payment Date
nse_nseegr_orderentry_nnfdirect_v1_3.interest_payment_date.size = 4

-- Parse: Interest Payment Date
nse_nseegr_orderentry_nnfdirect_v1_3.interest_payment_date.parse = TvbRange.int

-- Dissect: Interest Payment Date
nse_nseegr_orderentry_nnfdirect_v1_3.interest_payment_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.interest_payment_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.interest_payment_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.interest_payment_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.interest_payment_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Interest Payment Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Ip Address: IP address assigned by exchange

nse_nseegr_orderentry_nnfdirect_v1_3.ip_address = {}

-- Size: Ip Address
nse_nseegr_orderentry_nnfdirect_v1_3.ip_address.size = 16

-- Display: Ip Address
nse_nseegr_orderentry_nnfdirect_v1_3.ip_address.display = function(value)
  return "Ip Address: "..value
end

-- Dissect: Ip Address
nse_nseegr_orderentry_nnfdirect_v1_3.ip_address.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.ip_address.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.ip_address.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.ip_address, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin Number: This field contains ISIN number of the security

nse_nseegr_orderentry_nnfdirect_v1_3.isin_number = {}

-- Size: Isin Number
nse_nseegr_orderentry_nnfdirect_v1_3.isin_number.size = 12

-- Display: Isin Number
nse_nseegr_orderentry_nnfdirect_v1_3.isin_number.display = function(value)
  return "Isin Number: "..value
end

-- Dissect: Isin Number
nse_nseegr_orderentry_nnfdirect_v1_3.isin_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.isin_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.isin_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.isin_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue Maturity Date: This field contains the maturity date

nse_nseegr_orderentry_nnfdirect_v1_3.issue_maturity_date = {}

-- Size: Issue Maturity Date
nse_nseegr_orderentry_nnfdirect_v1_3.issue_maturity_date.size = 4

-- Parse: Issue Maturity Date
nse_nseegr_orderentry_nnfdirect_v1_3.issue_maturity_date.parse = TvbRange.int

-- Dissect: Issue Maturity Date
nse_nseegr_orderentry_nnfdirect_v1_3.issue_maturity_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.issue_maturity_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.issue_maturity_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.issue_maturity_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.issue_maturity_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Maturity Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Issue Start Date: This field contains the date of issue of the security

nse_nseegr_orderentry_nnfdirect_v1_3.issue_start_date = {}

-- Size: Issue Start Date
nse_nseegr_orderentry_nnfdirect_v1_3.issue_start_date.size = 4

-- Parse: Issue Start Date
nse_nseegr_orderentry_nnfdirect_v1_3.issue_start_date.parse = TvbRange.int

-- Dissect: Issue Start Date
nse_nseegr_orderentry_nnfdirect_v1_3.issue_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.issue_start_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.issue_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.issue_start_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.issue_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Issue Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Issued Capital: This field will be no longer applicable and will contain a predefined default
-- value as 999999999999

nse_nseegr_orderentry_nnfdirect_v1_3.issued_capital = {}

-- Size: Issued Capital
nse_nseegr_orderentry_nnfdirect_v1_3.issued_capital.size = 8

-- Parse: Issued Capital
nse_nseegr_orderentry_nnfdirect_v1_3.issued_capital.parse = TvbRange.float

-- Display: Issued Capital
nse_nseegr_orderentry_nnfdirect_v1_3.issued_capital.display = function(value)
  return "Issued Capital: "..string.format("%.0f", value)
end

-- Dissect: Issued Capital
nse_nseegr_orderentry_nnfdirect_v1_3.issued_capital.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.issued_capital.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.issued_capital.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.issued_capital.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.issued_capital, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Activity Reference: This field should be set to zero while sending the order entry request

nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference = {}

-- Size: Last Activity Reference
nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.size = 8

-- Parse: Last Activity Reference
nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.parse = TvbRange.int64

-- Display: Last Activity Reference
nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.display = function(value)
  return "Last Activity Reference: "..value
end

-- Dissect: Last Activity Reference
nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_activity_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Last Modified: If the order has been modified, this field contains the time when the order was
-- last modified

nse_nseegr_orderentry_nnfdirect_v1_3.last_modified = {}

-- Size: Last Modified
nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.size = 4

-- Parse: Last Modified
nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.parse = TvbRange.int

-- Dissect: Last Modified
nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_modified
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_modified_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Modified: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Last Password Change Date

nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date = {}

-- Size: Last Password Change Date
nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date.size = 4

-- Parse: Last Password Change Date
nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date.parse = TvbRange.int

-- Dissect: Last Password Change Date
nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_password_change_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_password_change_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Password Change Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Last Password Change Date Time

nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date_time = {}

-- Size: Last Password Change Date Time
nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date_time.size = 4

-- Parse: Last Password Change Date Time
nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date_time.parse = TvbRange.int

-- Dissect: Last Password Change Date Time
nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date_time.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_password_change_date_time
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_password_change_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Password Change Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Last Update Participant Time

nse_nseegr_orderentry_nnfdirect_v1_3.last_update_participant_time = {}

-- Size: Last Update Participant Time
nse_nseegr_orderentry_nnfdirect_v1_3.last_update_participant_time.size = 4

-- Parse: Last Update Participant Time
nse_nseegr_orderentry_nnfdirect_v1_3.last_update_participant_time.parse = TvbRange.int

-- Dissect: Last Update Participant Time
nse_nseegr_orderentry_nnfdirect_v1_3.last_update_participant_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.last_update_participant_time.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.last_update_participant_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_update_participant_time
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_update_participant_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Participant Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Last Update Security Time: This field should contain the time when the security information was
-- last updated

nse_nseegr_orderentry_nnfdirect_v1_3.last_update_security_time = {}

-- Size: Last Update Security Time
nse_nseegr_orderentry_nnfdirect_v1_3.last_update_security_time.size = 4

-- Parse: Last Update Security Time
nse_nseegr_orderentry_nnfdirect_v1_3.last_update_security_time.parse = TvbRange.int

-- Dissect: Last Update Security Time
nse_nseegr_orderentry_nnfdirect_v1_3.last_update_security_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.last_update_security_time.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.last_update_security_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_update_security_time
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.last_update_security_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Last Update Security Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Listing Date: This field contains the date of listing

nse_nseegr_orderentry_nnfdirect_v1_3.listing_date = {}

-- Size: Listing Date
nse_nseegr_orderentry_nnfdirect_v1_3.listing_date.size = 4

-- Parse: Listing Date
nse_nseegr_orderentry_nnfdirect_v1_3.listing_date.parse = TvbRange.int

-- Dissect: Listing Date
nse_nseegr_orderentry_nnfdirect_v1_3.listing_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.listing_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.listing_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.listing_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.listing_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Listing Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Local Update Date Time: This field contains the local database update date and time

nse_nseegr_orderentry_nnfdirect_v1_3.local_update_date_time = {}

-- Size: Local Update Date Time
nse_nseegr_orderentry_nnfdirect_v1_3.local_update_date_time.size = 4

-- Parse: Local Update Date Time
nse_nseegr_orderentry_nnfdirect_v1_3.local_update_date_time.parse = TvbRange.int

-- Dissect: Local Update Date Time
nse_nseegr_orderentry_nnfdirect_v1_3.local_update_date_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.local_update_date_time.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.local_update_date_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.local_update_date_time
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.local_update_date_time_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Local Update Date Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Log Time: Time the message was generated by the trading system

nse_nseegr_orderentry_nnfdirect_v1_3.log_time = {}

-- Size: Log Time
nse_nseegr_orderentry_nnfdirect_v1_3.log_time.size = 4

-- Parse: Log Time
nse_nseegr_orderentry_nnfdirect_v1_3.log_time.parse = TvbRange.int

-- Dissect: Log Time
nse_nseegr_orderentry_nnfdirect_v1_3.log_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.log_time.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.log_time.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.log_time
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.log_time_utc end

  if value == 0 then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Log Time: No Value")
    return offset + length, value
  end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Log Time: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Market Index: This field contains the current market index

nse_nseegr_orderentry_nnfdirect_v1_3.market_index = {}

-- Size: Market Index
nse_nseegr_orderentry_nnfdirect_v1_3.market_index.size = 4

-- Parse: Market Index
nse_nseegr_orderentry_nnfdirect_v1_3.market_index.parse = TvbRange.int

-- Display: Market Index
nse_nseegr_orderentry_nnfdirect_v1_3.market_index.display = function(value)
  return "Market Index: "..value
end

-- Dissect: Market Index
nse_nseegr_orderentry_nnfdirect_v1_3.market_index.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.market_index.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.market_index.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.market_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.market_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Type: This field should contain the value to denote the type of market, • ‘1’ for Normal
-- Market

nse_nseegr_orderentry_nnfdirect_v1_3.market_type = {}

-- Size: Market Type
nse_nseegr_orderentry_nnfdirect_v1_3.market_type.size = 2

-- Parse: Market Type
nse_nseegr_orderentry_nnfdirect_v1_3.market_type.parse = TvbRange.int

-- Display: Market Type
nse_nseegr_orderentry_nnfdirect_v1_3.market_type.labels = {
  [1] = "Market Type: Normal Market (1)",
  [4] = "Market Type: Auction Market (4)",
}

nse_nseegr_orderentry_nnfdirect_v1_3.market_type.display = function(value)
  return nse_nseegr_orderentry_nnfdirect_v1_3.market_type.labels[value] or "Market Type: Unknown("..value..")"
end

-- Dissect: Market Type
nse_nseegr_orderentry_nnfdirect_v1_3.market_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.market_type.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.market_type.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.market_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.market_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Maximum Gtc Days

nse_nseegr_orderentry_nnfdirect_v1_3.maximum_gtc_days = {}

-- Size: Maximum Gtc Days
nse_nseegr_orderentry_nnfdirect_v1_3.maximum_gtc_days.size = 2

-- Parse: Maximum Gtc Days
nse_nseegr_orderentry_nnfdirect_v1_3.maximum_gtc_days.parse = TvbRange.int

-- Display: Maximum Gtc Days
nse_nseegr_orderentry_nnfdirect_v1_3.maximum_gtc_days.display = function(value)
  return "Maximum Gtc Days: "..value
end

-- Dissect: Maximum Gtc Days
nse_nseegr_orderentry_nnfdirect_v1_3.maximum_gtc_days.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.maximum_gtc_days.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.maximum_gtc_days.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.maximum_gtc_days.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.maximum_gtc_days, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of the message including the message header, twenty two less than Packet
-- Length

nse_nseegr_orderentry_nnfdirect_v1_3.message_length = {}

-- Size: Message Length
nse_nseegr_orderentry_nnfdirect_v1_3.message_length.size = 2

-- Parse: Message Length
nse_nseegr_orderentry_nnfdirect_v1_3.message_length.parse = TvbRange.int

-- Display: Message Length
nse_nseegr_orderentry_nnfdirect_v1_3.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nse_nseegr_orderentry_nnfdirect_v1_3.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.message_length.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.message_length.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Min Fill Aon

nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon = {}

-- Size: Min Fill Aon
nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.size = 4

-- Parse: Min Fill Aon
nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.parse = TvbRange.int

-- Display: Min Fill Aon
nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.display = function(value)
  return "Min Fill Aon: "..value
end

-- Dissect: Min Fill Aon
nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.min_fill_aon, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mod Cxl By: This field denotes which person has modified or cancelled a particular order

nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by = {}

-- Size: Mod Cxl By
nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.size = 1

-- Parse: Mod Cxl By
nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.parse = TvbRange.string

-- Display: Mod Cxl By
nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.display = function(value)
  return "Mod Cxl By: "..value
end

-- Dissect: Mod Cxl By
nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.mod_cxl_by, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg

nse_nseegr_orderentry_nnfdirect_v1_3.msg = {}

-- Size: Msg
nse_nseegr_orderentry_nnfdirect_v1_3.msg.size = 240

-- Display: Msg
nse_nseegr_orderentry_nnfdirect_v1_3.msg.display = function(value)
  return "Msg: "..value
end

-- Dissect: Msg
nse_nseegr_orderentry_nnfdirect_v1_3.msg.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.msg.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.msg.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.msg, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Msg Length

nse_nseegr_orderentry_nnfdirect_v1_3.msg_length = {}

-- Size: Msg Length
nse_nseegr_orderentry_nnfdirect_v1_3.msg_length.size = 2

-- Parse: Msg Length
nse_nseegr_orderentry_nnfdirect_v1_3.msg_length.parse = TvbRange.int

-- Display: Msg Length
nse_nseegr_orderentry_nnfdirect_v1_3.msg_length.display = function(value)
  return "Msg Length: "..value
end

-- Dissect: Msg Length
nse_nseegr_orderentry_nnfdirect_v1_3.msg_length.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.msg_length.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.msg_length.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.msg_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.msg_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Name: This field contains the security name

nse_nseegr_orderentry_nnfdirect_v1_3.name = {}

-- Size: Name
nse_nseegr_orderentry_nnfdirect_v1_3.name.size = 25

-- Display: Name
nse_nseegr_orderentry_nnfdirect_v1_3.name.display = function(value)
  return "Name: "..value
end

-- Dissect: Name
nse_nseegr_orderentry_nnfdirect_v1_3.name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Password: This field should contain the new password entered by the user

nse_nseegr_orderentry_nnfdirect_v1_3.new_password = {}

-- Size: New Password
nse_nseegr_orderentry_nnfdirect_v1_3.new_password.size = 8

-- Display: New Password
nse_nseegr_orderentry_nnfdirect_v1_3.new_password.display = function(value)
  return "New Password: "..value
end

-- Dissect: New Password
nse_nseegr_orderentry_nnfdirect_v1_3.new_password.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.new_password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.new_password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.new_password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Volume: This field value should be same as that of FillQuantity

nse_nseegr_orderentry_nnfdirect_v1_3.new_volume = {}

-- Size: New Volume
nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.size = 4

-- Parse: New Volume
nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.parse = TvbRange.int

-- Display: New Volume
nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.display = function(value)
  return "New Volume: "..value
end

-- Dissect: New Volume
nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.new_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nnf Field: This field should contain a 15 digit a unique identifier for various products deployed
-- as per Exchange circular download ref no

nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field = {}

-- Size: Nnf Field
nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.size = 8

-- Parse: Nnf Field
nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.parse = TvbRange.float

-- Display: Nnf Field
nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.display = function(value)
  return "Nnf Field: "..string.format("%.0f", value)
end

-- Dissect: Nnf Field
nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.nnf_field, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- No Delivery End Date: This field contains the date from when physical delivery of share
-- certificates starts after book closure

nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_end_date = {}

-- Size: No Delivery End Date
nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_end_date.size = 4

-- Parse: No Delivery End Date
nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_end_date.parse = TvbRange.int

-- Dissect: No Delivery End Date
nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_end_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_end_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_end_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.no_delivery_end_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.no_delivery_end_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery End Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- No Delivery Start Date: This field contains the date from when physical delivery of share
-- certificates is stopped for book closure

nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_start_date = {}

-- Size: No Delivery Start Date
nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_start_date.size = 4

-- Parse: No Delivery Start Date
nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_start_date.parse = TvbRange.int

-- Dissect: No Delivery Start Date
nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_start_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_start_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_start_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.no_delivery_start_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.no_delivery_start_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("No Delivery Start Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Normal: This field contains a value assigned for market status. Values are: ‘0’ if it is Preopen
-- ‘1’ if it is Open ‘2’ if it is Closed ‘3’ if it is Preopen end

nse_nseegr_orderentry_nnfdirect_v1_3.normal = {}

-- Size: Normal
nse_nseegr_orderentry_nnfdirect_v1_3.normal.size = 2

-- Parse: Normal
nse_nseegr_orderentry_nnfdirect_v1_3.normal.parse = TvbRange.int

-- Display: Normal
nse_nseegr_orderentry_nnfdirect_v1_3.normal.display = function(value)
  return "Normal: "..value
end

-- Dissect: Normal
nse_nseegr_orderentry_nnfdirect_v1_3.normal.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.normal.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.normal.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.normal.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.normal, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Normal Market Status: This field should contain the latest Normal Market status available at TWS

nse_nseegr_orderentry_nnfdirect_v1_3.normal_market_status = {}

-- Size: Normal Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.normal_market_status.size = 2

-- Parse: Normal Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.normal_market_status.parse = TvbRange.int

-- Display: Normal Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.normal_market_status.display = function(value)
  return "Normal Market Status: "..value
end

-- Dissect: Normal Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.normal_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.normal_market_status.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.normal_market_status.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.normal_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.normal_market_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Records: This field contains the number of markets for which Market Statistics is being
-- sent

nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records = {}

-- Size: Number Of Records
nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.size = 2

-- Parse: Number Of Records
nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.parse = TvbRange.int

-- Display: Number Of Records
nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.display = function(value)
  return "Number Of Records: "..value
end

-- Dissect: Number Of Records
nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.number_of_records, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Market Status: This field should contain the latest Odd Lot Market status available at
-- TWS

nse_nseegr_orderentry_nnfdirect_v1_3.odd_lot_market_status = {}

-- Size: Odd Lot Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.odd_lot_market_status.size = 2

-- Parse: Odd Lot Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.odd_lot_market_status.parse = TvbRange.int

-- Display: Odd Lot Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.odd_lot_market_status.display = function(value)
  return "Odd Lot Market Status: "..value
end

-- Dissect: Odd Lot Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.odd_lot_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.odd_lot_market_status.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.odd_lot_market_status.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.odd_lot_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.odd_lot_market_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Oddlot: This field contains a value assigned for market status. Values are: ‘0’ if it is Preopen
-- ‘1’ if it is Open ‘2’ if it is Closed ‘3’ if it is Preopen end

nse_nseegr_orderentry_nnfdirect_v1_3.oddlot = {}

-- Size: Oddlot
nse_nseegr_orderentry_nnfdirect_v1_3.oddlot.size = 2

-- Parse: Oddlot
nse_nseegr_orderentry_nnfdirect_v1_3.oddlot.parse = TvbRange.int

-- Display: Oddlot
nse_nseegr_orderentry_nnfdirect_v1_3.oddlot.display = function(value)
  return "Oddlot: "..value
end

-- Dissect: Oddlot
nse_nseegr_orderentry_nnfdirect_v1_3.oddlot.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.oddlot.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.oddlot.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.oddlot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.oddlot, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Oe Remarks: This field may contain any remarks that the dealer can enter about the order in this
-- field

nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks = {}

-- Size: Oe Remarks
nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.size = 25

-- Display: Oe Remarks
nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.display = function(value)
  return "Oe Remarks: "..value
end

-- Dissect: Oe Remarks
nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.oe_remarks, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Op Broker Id: This field will always be blank

nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id = {}

-- Size: Op Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.size = 5

-- Display: Op Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.display = function(value)
  return "Op Broker Id: "..value
end

-- Dissect: Op Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.op_broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Op Order Number: This field will always be blank

nse_nseegr_orderentry_nnfdirect_v1_3.op_order_number = {}

-- Size: Op Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.op_order_number.size = 8

-- Parse: Op Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.op_order_number.parse = TvbRange.float

-- Display: Op Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.op_order_number.display = function(value)
  return "Op Order Number: "..string.format("%.0f", value)
end

-- Dissect: Op Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.op_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.op_order_number.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.op_order_number.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.op_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.op_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Number: This field contains an Order Number assigned to the order

nse_nseegr_orderentry_nnfdirect_v1_3.order_number = {}

-- Size: Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.order_number.size = 8

-- Parse: Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.order_number.parse = TvbRange.float

-- Display: Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.order_number.display = function(value)
  return "Order Number: "..string.format("%.0f", value)
end

-- Dissect: Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.order_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.order_number.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.order_number.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Qty Limit

nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit = {}

-- Size: Order Qty Limit
nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.size = 8

-- Parse: Order Qty Limit
nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.parse = TvbRange.float

-- Display: Order Qty Limit
nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.display = function(value)
  return "Order Qty Limit: "..string.format("%.0f", value)
end

-- Dissect: Order Qty Limit
nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_qty_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Val Limit: This field should contain Order Limit to be Set in lakhs Valid values: 0 to
-- 9999999.99 This is to be multiplied by (100000*100) before sending to the trading system host

nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit = {}

-- Size: Order Val Limit
nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.size = 8

-- Parse: Order Val Limit
nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.parse = TvbRange.float

-- Display: Order Val Limit
nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.display = function(value)
  return "Order Val Limit: "..value
end

-- Translate: Order Val Limit
nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.translate = function(raw)
  return raw/10000000
end

-- Dissect: Order Val Limit
nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_val_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Vol: This field contains the Original traded volume

nse_nseegr_orderentry_nnfdirect_v1_3.original_vol = {}

-- Size: Original Vol
nse_nseegr_orderentry_nnfdirect_v1_3.original_vol.size = 4

-- Parse: Original Vol
nse_nseegr_orderentry_nnfdirect_v1_3.original_vol.parse = TvbRange.int

-- Display: Original Vol
nse_nseegr_orderentry_nnfdirect_v1_3.original_vol.display = function(value)
  return "Original Vol: "..value
end

-- Dissect: Original Vol
nse_nseegr_orderentry_nnfdirect_v1_3.original_vol.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.original_vol.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.original_vol.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.original_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.original_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of the entire packet including this field, capped at 1024 bytes

nse_nseegr_orderentry_nnfdirect_v1_3.packet_length = {}

-- Size: Packet Length
nse_nseegr_orderentry_nnfdirect_v1_3.packet_length.size = 2

-- Parse: Packet Length
nse_nseegr_orderentry_nnfdirect_v1_3.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nse_nseegr_orderentry_nnfdirect_v1_3.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nse_nseegr_orderentry_nnfdirect_v1_3.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.packet_length.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.packet_length.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Sequence Number: Echoed back on responses to order related requests, zero on a non
-- encrypting connection

nse_nseegr_orderentry_nnfdirect_v1_3.packet_sequence_number = {}

-- Size: Packet Sequence Number
nse_nseegr_orderentry_nnfdirect_v1_3.packet_sequence_number.size = 4

-- Parse: Packet Sequence Number
nse_nseegr_orderentry_nnfdirect_v1_3.packet_sequence_number.parse = TvbRange.uint

-- Display: Packet Sequence Number
nse_nseegr_orderentry_nnfdirect_v1_3.packet_sequence_number.display = function(value)
  return "Packet Sequence Number: "..value
end

-- Dissect: Packet Sequence Number
nse_nseegr_orderentry_nnfdirect_v1_3.packet_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.packet_sequence_number.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.packet_sequence_number.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.packet_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.packet_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Page Indicator: This field is to help the user browse through various pages of information

nse_nseegr_orderentry_nnfdirect_v1_3.page_indicator = {}

-- Size: Page Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.page_indicator.size = 1

-- Parse: Page Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.page_indicator.parse = TvbRange.string

-- Display: Page Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.page_indicator.display = function(value)
  return "Page Indicator: "..value
end

-- Dissect: Page Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.page_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.page_indicator.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.page_indicator.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.page_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.page_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pan: This field shall contain the PAN (Permanent Account Number / PAN_EXEMPT) - This field shall
-- be mandatory for all orders (client / participant / PRO orders)

nse_nseegr_orderentry_nnfdirect_v1_3.pan = {}

-- Size: Pan
nse_nseegr_orderentry_nnfdirect_v1_3.pan.size = 10

-- Display: Pan
nse_nseegr_orderentry_nnfdirect_v1_3.pan.display = function(value)
  return "Pan: "..value
end

-- Dissect: Pan
nse_nseegr_orderentry_nnfdirect_v1_3.pan.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.pan, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Type: Since only exchange can initiate the auction, this field should not be set to
-- ‘I’ for initiator

nse_nseegr_orderentry_nnfdirect_v1_3.participant_type = {}

-- Size: Participant Type
nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.size = 1

-- Parse: Participant Type
nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.parse = TvbRange.string

-- Display: Participant Type
nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.display = function(value)
  return "Participant Type: "..value
end

-- Dissect: Participant Type
nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.participant_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: This field should contain the password entered by the user

nse_nseegr_orderentry_nnfdirect_v1_3.password = {}

-- Size: Password
nse_nseegr_orderentry_nnfdirect_v1_3.password.size = 8

-- Display: Password
nse_nseegr_orderentry_nnfdirect_v1_3.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nse_nseegr_orderentry_nnfdirect_v1_3.password.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Permitted To Trade: This field contains one of the following values: ‘0’ - Listed but not
-- permitted to trade ‘1’ - Permitted to trade ‘2’ - BSE listed (BSE exclusive security will be
-- available, however trading on the same will be allowed only in case of outage at BSE)

nse_nseegr_orderentry_nnfdirect_v1_3.permitted_to_trade = {}

-- Size: Permitted To Trade
nse_nseegr_orderentry_nnfdirect_v1_3.permitted_to_trade.size = 2

-- Parse: Permitted To Trade
nse_nseegr_orderentry_nnfdirect_v1_3.permitted_to_trade.parse = TvbRange.int

-- Display: Permitted To Trade
nse_nseegr_orderentry_nnfdirect_v1_3.permitted_to_trade.display = function(value)
  return "Permitted To Trade: "..value
end

-- Dissect: Permitted To Trade
nse_nseegr_orderentry_nnfdirect_v1_3.permitted_to_trade.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.permitted_to_trade.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.permitted_to_trade.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.permitted_to_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.permitted_to_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Port: Port Number given by exchange

nse_nseegr_orderentry_nnfdirect_v1_3.port = {}

-- Size: Port
nse_nseegr_orderentry_nnfdirect_v1_3.port.size = 4

-- Parse: Port
nse_nseegr_orderentry_nnfdirect_v1_3.port.parse = TvbRange.int

-- Display: Port
nse_nseegr_orderentry_nnfdirect_v1_3.port.display = function(value)
  return "Port: "..value
end

-- Dissect: Port
nse_nseegr_orderentry_nnfdirect_v1_3.port.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.port.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.port.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.port.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.port, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: This field should contain the price at which the order is placed

nse_nseegr_orderentry_nnfdirect_v1_3.price = {}

-- Size: Price
nse_nseegr_orderentry_nnfdirect_v1_3.price.size = 4

-- Parse: Price
nse_nseegr_orderentry_nnfdirect_v1_3.price.parse = TvbRange.int

-- Display: Price
nse_nseegr_orderentry_nnfdirect_v1_3.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nse_nseegr_orderentry_nnfdirect_v1_3.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nse_nseegr_orderentry_nnfdirect_v1_3.price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.price.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.price.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.price.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Pro Client: This field should contain one of the following values based on the order entering is
-- on behalf of the broker or a trader

nse_nseegr_orderentry_nnfdirect_v1_3.pro_client = {}

-- Size: Pro Client
nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.size = 2

-- Parse: Pro Client
nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.parse = TvbRange.int

-- Display: Pro Client
nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.display = function(value)
  return "Pro Client: "..value
end

-- Dissect: Pro Client
nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.pro_client, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Re Admission Date: This field contains the date of readmission

nse_nseegr_orderentry_nnfdirect_v1_3.re_admission_date = {}

-- Size: Re Admission Date
nse_nseegr_orderentry_nnfdirect_v1_3.re_admission_date.size = 4

-- Parse: Re Admission Date
nse_nseegr_orderentry_nnfdirect_v1_3.re_admission_date.parse = TvbRange.int

-- Dissect: Re Admission Date
nse_nseegr_orderentry_nnfdirect_v1_3.re_admission_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.re_admission_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.re_admission_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.re_admission_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.re_admission_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Re Admission Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Reason Code: This field contains the reason code for a particular order request rejection or
-- order being frozen

nse_nseegr_orderentry_nnfdirect_v1_3.reason_code = {}

-- Size: Reason Code
nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.size = 2

-- Parse: Reason Code
nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.parse = TvbRange.int

-- Display: Reason Code
nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.display = function(value)
  return "Reason Code: "..value
end

-- Dissect: Reason Code
nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Record Date: This field contains the date of record changed

nse_nseegr_orderentry_nnfdirect_v1_3.record_date = {}

-- Size: Record Date
nse_nseegr_orderentry_nnfdirect_v1_3.record_date.size = 4

-- Parse: Record Date
nse_nseegr_orderentry_nnfdirect_v1_3.record_date.parse = TvbRange.int

-- Dissect: Record Date
nse_nseegr_orderentry_nnfdirect_v1_3.record_date.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.record_date.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.record_date.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.record_date
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.record_date_utc end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one
  local seconds = value + 315532800

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Record Date: "..os.date("!%Y-%m-%d %H:%M:%S", seconds).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Registration Checksum: Md5 digest of the registration's message data, which is never encrypted

nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum = {}

-- Size: Registration Checksum
nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.size = 16

-- Parse: Registration Checksum
nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.parse = TvbRange.bytes

-- Display: Registration Checksum
nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.display = function(value)
  return "Registration Checksum: "..value
end

-- Dissect: Registration Checksum
nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.display(value, buffer, offset, packet, parent)

  local item = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.registration_checksum, range, range:raw(), display)

  -- Verified only where the reader asks: the Md5 of the bytes covered, its own left out
  if nse_nseegr_orderentry_nnfdirect_v1_3.verify_checksums then
    local start = offset
    local computed = digest_md5(buffer(start, buffer:len() - start), offset - start, length, false)

    if computed == nil then
      tree.append_text(item, " [unverified]")
    elseif computed == value then
      tree.append_text(item, " [correct]")
    else
      tree.append_text(item, " [incorrect, should be "..computed.."]")
      item:add_proto_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.registration_checksum_incorrect, "Registration Checksum incorrect: "..value..", should be "..computed)
    end
  else
    tree.append_text(item, " [unverified]")
  end

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Vol: This field contains the volume remaining after trade(s)

nse_nseegr_orderentry_nnfdirect_v1_3.remaining_vol = {}

-- Size: Remaining Vol
nse_nseegr_orderentry_nnfdirect_v1_3.remaining_vol.size = 4

-- Parse: Remaining Vol
nse_nseegr_orderentry_nnfdirect_v1_3.remaining_vol.parse = TvbRange.int

-- Display: Remaining Vol
nse_nseegr_orderentry_nnfdirect_v1_3.remaining_vol.display = function(value)
  return "Remaining Vol: "..value
end

-- Dissect: Remaining Vol
nse_nseegr_orderentry_nnfdirect_v1_3.remaining_vol.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.remaining_vol.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.remaining_vol.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.remaining_vol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.remaining_vol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remark: This field contains remarks

nse_nseegr_orderentry_nnfdirect_v1_3.remark = {}

-- Size: Remark
nse_nseegr_orderentry_nnfdirect_v1_3.remark.size = 25

-- Display: Remark
nse_nseegr_orderentry_nnfdirect_v1_3.remark.display = function(value)
  return "Remark: "..value
end

-- Dissect: Remark
nse_nseegr_orderentry_nnfdirect_v1_3.remark.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.remark.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.remark.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.remark, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Request For Open Orders: This field should be set to ‘G’ if GTC and GTD orders are to be
-- downloaded

nse_nseegr_orderentry_nnfdirect_v1_3.request_for_open_orders = {}

-- Size: Request For Open Orders
nse_nseegr_orderentry_nnfdirect_v1_3.request_for_open_orders.size = 1

-- Parse: Request For Open Orders
nse_nseegr_orderentry_nnfdirect_v1_3.request_for_open_orders.parse = TvbRange.string

-- Display: Request For Open Orders
nse_nseegr_orderentry_nnfdirect_v1_3.request_for_open_orders.display = function(value)
  return "Request For Open Orders: "..value
end

-- Dissect: Request For Open Orders
nse_nseegr_orderentry_nnfdirect_v1_3.request_for_open_orders.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.request_for_open_orders.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.request_for_open_orders.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.request_for_open_orders.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.request_for_open_orders, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested By: This field indicates which side (Buy/Sell) of the trade is to be modified/cancelled

nse_nseegr_orderentry_nnfdirect_v1_3.requested_by = {}

-- Size: Requested By
nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.size = 2

-- Parse: Requested By
nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.parse = TvbRange.int

-- Display: Requested By
nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.display = function(value)
  return "Requested By: "..value
end

-- Dissect: Requested By
nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.requested_by, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 1: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1 = {}

-- Size: Reserved 1
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size = 1

-- Parse: Reserved 1
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.parse = TvbRange.bytes

-- Display: Reserved 1
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.display = function(value)
  return "Reserved 1: "..value
end

-- Dissect: Reserved 1
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 10: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10 = {}

-- Size: Reserved 10
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10.size = 10

-- Parse: Reserved 10
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10.parse = TvbRange.bytes

-- Display: Reserved 10
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10.display = function(value)
  return "Reserved 10: "..value
end

-- Dissect: Reserved 10
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_10, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 14: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14 = {}

-- Size: Reserved 14
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.size = 14

-- Parse: Reserved 14
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.parse = TvbRange.bytes

-- Display: Reserved 14
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.display = function(value)
  return "Reserved 14: "..value
end

-- Dissect: Reserved 14
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_14, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 16: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16 = {}

-- Size: Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.size = 16

-- Parse: Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: This field is reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2 = {}

-- Size: Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size = 2

-- Parse: Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 24: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24 = {}

-- Size: Reserved 24
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.size = 24

-- Parse: Reserved 24
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.parse = TvbRange.bytes

-- Display: Reserved 24
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.display = function(value)
  return "Reserved 24: "..value
end

-- Dissect: Reserved 24
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_24, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 25: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25 = {}

-- Size: Reserved 25
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.size = 25

-- Parse: Reserved 25
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.parse = TvbRange.bytes

-- Display: Reserved 25
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.display = function(value)
  return "Reserved 25: "..value
end

-- Dissect: Reserved 25
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_25, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 26: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26 = {}

-- Size: Reserved 26
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.size = 26

-- Parse: Reserved 26
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.parse = TvbRange.bytes

-- Display: Reserved 26
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.display = function(value)
  return "Reserved 26: "..value
end

-- Dissect: Reserved 26
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_26, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 4: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4 = {}

-- Size: Reserved 4
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.size = 4

-- Parse: Reserved 4
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.parse = TvbRange.bytes

-- Display: Reserved 4
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.display = function(value)
  return "Reserved 4: "..value
end

-- Dissect: Reserved 4
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 5: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5 = {}

-- Size: Reserved 5
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5.size = 5

-- Parse: Reserved 5
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5.parse = TvbRange.bytes

-- Display: Reserved 5
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5.display = function(value)
  return "Reserved 5: "..value
end

-- Dissect: Reserved 5
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_5, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 52: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52 = {}

-- Size: Reserved 52
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.size = 52

-- Parse: Reserved 52
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.parse = TvbRange.bytes

-- Display: Reserved 52
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.display = function(value)
  return "Reserved 52: "..value
end

-- Dissect: Reserved 52
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_52, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 56: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56 = {}

-- Size: Reserved 56
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.size = 56

-- Parse: Reserved 56
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.parse = TvbRange.bytes

-- Display: Reserved 56
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.display = function(value)
  return "Reserved 56: "..value
end

-- Dissect: Reserved 56
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_56, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 6: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6 = {}

-- Size: Reserved 6
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6.size = 6

-- Parse: Reserved 6
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6.parse = TvbRange.bytes

-- Display: Reserved 6
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6.display = function(value)
  return "Reserved 6: "..value
end

-- Dissect: Reserved 6
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_6, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 60: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60 = {}

-- Size: Reserved 60
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.size = 60

-- Parse: Reserved 60
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.parse = TvbRange.bytes

-- Display: Reserved 60
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.display = function(value)
  return "Reserved 60: "..value
end

-- Dissect: Reserved 60
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_60, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 7: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7 = {}

-- Size: Reserved 7
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.size = 7

-- Parse: Reserved 7
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.parse = TvbRange.bytes

-- Display: Reserved 7
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.display = function(value)
  return "Reserved 7: "..value
end

-- Dissect: Reserved 7
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_7, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 8: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8 = {}

-- Size: Reserved 8
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size = 8

-- Parse: Reserved 8
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Response Order Number

nse_nseegr_orderentry_nnfdirect_v1_3.response_order_number = {}

-- Size: Response Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.response_order_number.size = 8

-- Parse: Response Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.response_order_number.parse = TvbRange.float

-- Display: Response Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.response_order_number.display = function(value)
  return "Response Order Number: "..string.format("%.0f", value)
end

-- Dissect: Response Order Number
nse_nseegr_orderentry_nnfdirect_v1_3.response_order_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.response_order_number.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.response_order_number.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.response_order_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.response_order_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Default Settlement Period: Default Settlement Period

nse_nseegr_orderentry_nnfdirect_v1_3.second_default_settlement_period = {}

-- Size: Second Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.second_default_settlement_period.size = 2

-- Parse: Second Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.second_default_settlement_period.parse = TvbRange.int

-- Display: Second Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.second_default_settlement_period.display = function(value)
  return "Second Default Settlement Period: "..value
end

-- Dissect: Second Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.second_default_settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.second_default_settlement_period.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.second_default_settlement_period.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.second_default_settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_default_settlement_period, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 1: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1 = {}

-- Size: Second Reserved 1
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.size = 1

-- Parse: Second Reserved 1
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.parse = TvbRange.bytes

-- Display: Second Reserved 1
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.display = function(value)
  return "Second Reserved 1: "..value
end

-- Dissect: Second Reserved 1
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_reserved_1, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 16: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16 = {}

-- Size: Second Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.size = 16

-- Parse: Second Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.parse = TvbRange.bytes

-- Display: Second Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.display = function(value)
  return "Second Reserved 16: "..value
end

-- Dissect: Second Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 2: This field is reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2 = {}

-- Size: Second Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2.size = 2

-- Parse: Second Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2.parse = TvbRange.bytes

-- Display: Second Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2.display = function(value)
  return "Second Reserved 2: "..value
end

-- Dissect: Second Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 4: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4 = {}

-- Size: Second Reserved 4
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.size = 4

-- Parse: Second Reserved 4
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.parse = TvbRange.bytes

-- Display: Second Reserved 4
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.display = function(value)
  return "Second Reserved 4: "..value
end

-- Dissect: Second Reserved 4
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_reserved_4, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second Reserved 8: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8 = {}

-- Size: Second Reserved 8
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.size = 8

-- Parse: Second Reserved 8
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.parse = TvbRange.bytes

-- Display: Second Reserved 8
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.display = function(value)
  return "Second Reserved 8: "..value
end

-- Dissect: Second Reserved 8
nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.second_reserved_8, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Account Number: This field should contain the Account Number of the trade on Sell side

nse_nseegr_orderentry_nnfdirect_v1_3.sell_account_number = {}

-- Size: Sell Account Number
nse_nseegr_orderentry_nnfdirect_v1_3.sell_account_number.size = 10

-- Display: Sell Account Number
nse_nseegr_orderentry_nnfdirect_v1_3.sell_account_number.display = function(value)
  return "Sell Account Number: "..value
end

-- Dissect: Sell Account Number
nse_nseegr_orderentry_nnfdirect_v1_3.sell_account_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.sell_account_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.sell_account_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sell_account_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Broker Id

nse_nseegr_orderentry_nnfdirect_v1_3.sell_broker_id = {}

-- Size: Sell Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.sell_broker_id.size = 5

-- Display: Sell Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.sell_broker_id.display = function(value)
  return "Sell Broker Id: "..value
end

-- Dissect: Sell Broker Id
nse_nseegr_orderentry_nnfdirect_v1_3.sell_broker_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.sell_broker_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.sell_broker_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sell_broker_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Pan: This field shall contain the PAN (Permanent Account Number/PAN_EXEMPT)

nse_nseegr_orderentry_nnfdirect_v1_3.sell_pan = {}

-- Size: Sell Pan
nse_nseegr_orderentry_nnfdirect_v1_3.sell_pan.size = 10

-- Display: Sell Pan
nse_nseegr_orderentry_nnfdirect_v1_3.sell_pan.display = function(value)
  return "Sell Pan: "..value
end

-- Dissect: Sell Pan
nse_nseegr_orderentry_nnfdirect_v1_3.sell_pan.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.sell_pan.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.sell_pan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sell_pan, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: This field should be set to numerical zero while sending the request to host

nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number = {}

-- Size: Sequence Number
nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.size = 8

-- Parse: Sequence Number
nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.parse = TvbRange.float

-- Display: Sequence Number
nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.display = function(value)
  return "Sequence Number: "..string.format("%.0f", value)
end

-- Dissect: Sequence Number
nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Series: Series of the security

nse_nseegr_orderentry_nnfdirect_v1_3.series = {}

-- Size: Series
nse_nseegr_orderentry_nnfdirect_v1_3.series.size = 2

-- Display: Series
nse_nseegr_orderentry_nnfdirect_v1_3.series.display = function(value)
  return "Series: "..value
end

-- Dissect: Series
nse_nseegr_orderentry_nnfdirect_v1_3.series.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.series.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.series.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.series, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session Key: Session key received in GR_RESPONSE(2401)

nse_nseegr_orderentry_nnfdirect_v1_3.session_key = {}

-- Size: Session Key
nse_nseegr_orderentry_nnfdirect_v1_3.session_key.size = 8

-- Display: Session Key
nse_nseegr_orderentry_nnfdirect_v1_3.session_key.display = function(value)
  return "Session Key: "..value
end

-- Dissect: Session Key
nse_nseegr_orderentry_nnfdirect_v1_3.session_key.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.session_key.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.session_key.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.session_key, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Period: Settlement period of the security

nse_nseegr_orderentry_nnfdirect_v1_3.settlement_period = {}

-- Size: Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.settlement_period.size = 2

-- Parse: Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.settlement_period.parse = TvbRange.int

-- Display: Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.settlement_period.display = function(value)
  return "Settlement Period: "..value
end

-- Dissect: Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_period.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_period.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.settlement_period, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Type: This field contains the settlement type

nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type = {}

-- Size: Settlement Type
nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.size = 2

-- Parse: Settlement Type
nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.parse = TvbRange.int

-- Display: Settlement Type
nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.display = function(value)
  return "Settlement Type: "..value
end

-- Dissect: Settlement Type
nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.settlement_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlor: This field contains the ID of the participants who are responsible for settling the
-- trades through the custodians

nse_nseegr_orderentry_nnfdirect_v1_3.settlor = {}

-- Size: Settlor
nse_nseegr_orderentry_nnfdirect_v1_3.settlor.size = 12

-- Display: Settlor
nse_nseegr_orderentry_nnfdirect_v1_3.settlor.display = function(value)
  return "Settlor: "..value
end

-- Dissect: Settlor
nse_nseegr_orderentry_nnfdirect_v1_3.settlor.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.settlor.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.settlor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.settlor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Show Index: ‘T’ = to use Trimmed-NNF protocol with Total Traded Quantity and Value Data Type
-- Change. Note: Only Trimmed-NNF protocol is supported by Direct Interface

nse_nseegr_orderentry_nnfdirect_v1_3.show_index = {}

-- Size: Show Index
nse_nseegr_orderentry_nnfdirect_v1_3.show_index.size = 1

-- Parse: Show Index
nse_nseegr_orderentry_nnfdirect_v1_3.show_index.parse = TvbRange.string

-- Display: Show Index
nse_nseegr_orderentry_nnfdirect_v1_3.show_index.display = function(value)
  return "Show Index: "..value
end

-- Dissect: Show Index
nse_nseegr_orderentry_nnfdirect_v1_3.show_index.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.show_index.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.show_index.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.show_index.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.show_index, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Solicitor Period: This field contains the default solicitor period for auction

nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period = {}

-- Size: Solicitor Period
nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.size = 2

-- Parse: Solicitor Period
nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.parse = TvbRange.int

-- Display: Solicitor Period
nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.display = function(value)
  return "Solicitor Period: "..value
end

-- Dissect: Solicitor Period
nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.solicitor_period, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spot: This field contains a value assigned for market status. Values are: ‘0’ if it is Preopen
-- ‘1’ if it is Open ‘2’ if it is Closed ‘3’ if it is Preopen end

nse_nseegr_orderentry_nnfdirect_v1_3.spot = {}

-- Size: Spot
nse_nseegr_orderentry_nnfdirect_v1_3.spot.size = 2

-- Parse: Spot
nse_nseegr_orderentry_nnfdirect_v1_3.spot.parse = TvbRange.int

-- Display: Spot
nse_nseegr_orderentry_nnfdirect_v1_3.spot.display = function(value)
  return "Spot: "..value
end

-- Dissect: Spot
nse_nseegr_orderentry_nnfdirect_v1_3.spot.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.spot.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.spot.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.spot.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.spot, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Spot Market Status: This field should contain the latest Spot Market status available at TWS

nse_nseegr_orderentry_nnfdirect_v1_3.spot_market_status = {}

-- Size: Spot Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.spot_market_status.size = 2

-- Parse: Spot Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.spot_market_status.parse = TvbRange.int

-- Display: Spot Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.spot_market_status.display = function(value)
  return "Spot Market Status: "..value
end

-- Dissect: Spot Market Status
nse_nseegr_orderentry_nnfdirect_v1_3.spot_market_status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.spot_market_status.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.spot_market_status.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.spot_market_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.spot_market_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Status of the security in one market

nse_nseegr_orderentry_nnfdirect_v1_3.status = {}

-- Size: Status
nse_nseegr_orderentry_nnfdirect_v1_3.status.size = 2

-- Parse: Status
nse_nseegr_orderentry_nnfdirect_v1_3.status.parse = TvbRange.int

-- Display: Status
nse_nseegr_orderentry_nnfdirect_v1_3.status.labels = {
  [1] = "Status: Preopen (1)",
  [2] = "Status: Open (2)",
  [3] = "Status: Suspended (3)",
  [4] = "Status: Preopen Extended (4)",
  [6] = "Status: Price Discovery (6)",
}

nse_nseegr_orderentry_nnfdirect_v1_3.status.display = function(value)
  return nse_nseegr_orderentry_nnfdirect_v1_3.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
nse_nseegr_orderentry_nnfdirect_v1_3.status.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.status.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.status.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Surv Ind: Indicator for security in Surveillance Measure

nse_nseegr_orderentry_nnfdirect_v1_3.surv_ind = {}

-- Size: Surv Ind
nse_nseegr_orderentry_nnfdirect_v1_3.surv_ind.size = 2

-- Parse: Surv Ind
nse_nseegr_orderentry_nnfdirect_v1_3.surv_ind.parse = TvbRange.int

-- Display: Surv Ind
nse_nseegr_orderentry_nnfdirect_v1_3.surv_ind.display = function(value)
  return "Surv Ind: "..value
end

-- Dissect: Surv Ind
nse_nseegr_orderentry_nnfdirect_v1_3.surv_ind.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.surv_ind.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.surv_ind.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.surv_ind.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.surv_ind, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Suspended: This field specifies whether the security is suspended or not

nse_nseegr_orderentry_nnfdirect_v1_3.suspended = {}

-- Size: Suspended
nse_nseegr_orderentry_nnfdirect_v1_3.suspended.size = 1

-- Parse: Suspended
nse_nseegr_orderentry_nnfdirect_v1_3.suspended.parse = TvbRange.string

-- Display: Suspended
nse_nseegr_orderentry_nnfdirect_v1_3.suspended.display = function(value)
  return "Suspended: "..value
end

-- Dissect: Suspended
nse_nseegr_orderentry_nnfdirect_v1_3.suspended.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.suspended.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.suspended.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.suspended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.suspended, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Symbol of the security

nse_nseegr_orderentry_nnfdirect_v1_3.symbol = {}

-- Size: Symbol
nse_nseegr_orderentry_nnfdirect_v1_3.symbol.size = 10

-- Display: Symbol
nse_nseegr_orderentry_nnfdirect_v1_3.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nse_nseegr_orderentry_nnfdirect_v1_3.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Terminal Idle Time: This field contains the idle time of the TWS terminal

nse_nseegr_orderentry_nnfdirect_v1_3.terminal_idle_time = {}

-- Size: Terminal Idle Time
nse_nseegr_orderentry_nnfdirect_v1_3.terminal_idle_time.size = 2

-- Parse: Terminal Idle Time
nse_nseegr_orderentry_nnfdirect_v1_3.terminal_idle_time.parse = TvbRange.int

-- Display: Terminal Idle Time
nse_nseegr_orderentry_nnfdirect_v1_3.terminal_idle_time.display = function(value)
  return "Terminal Idle Time: "..value
end

-- Dissect: Terminal Idle Time
nse_nseegr_orderentry_nnfdirect_v1_3.terminal_idle_time.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.terminal_idle_time.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.terminal_idle_time.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.terminal_idle_time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.terminal_idle_time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Default Settlement Period: Default Settlement Period

nse_nseegr_orderentry_nnfdirect_v1_3.third_default_settlement_period = {}

-- Size: Third Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.third_default_settlement_period.size = 2

-- Parse: Third Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.third_default_settlement_period.parse = TvbRange.int

-- Display: Third Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.third_default_settlement_period.display = function(value)
  return "Third Default Settlement Period: "..value
end

-- Dissect: Third Default Settlement Period
nse_nseegr_orderentry_nnfdirect_v1_3.third_default_settlement_period.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.third_default_settlement_period.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.third_default_settlement_period.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.third_default_settlement_period.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.third_default_settlement_period, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Reserved 16: Reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16 = {}

-- Size: Third Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.size = 16

-- Parse: Third Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.parse = TvbRange.bytes

-- Display: Third Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.display = function(value)
  return "Third Reserved 16: "..value
end

-- Dissect: Third Reserved 16
nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.third_reserved_16, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Third Reserved 2: This field is reserved for future use

nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2 = {}

-- Size: Third Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2.size = 2

-- Parse: Third Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2.parse = TvbRange.bytes

-- Display: Third Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2.display = function(value)
  return "Third Reserved 2: "..value
end

-- Dissect: Third Reserved 2
nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2.parse(range):tohex(false, " ")
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.third_reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size: This field contains the Tick size

nse_nseegr_orderentry_nnfdirect_v1_3.tick_size = {}

-- Size: Tick Size
nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.size = 4

-- Parse: Tick Size
nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.parse = TvbRange.int

-- Display: Tick Size
nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Translate: Tick Size
nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.translate = function(raw)
  return raw/100
end

-- Dissect: Tick Size
nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Stamp 1: Time the message arrived at the trading system host, in jiffies; zero when sent to
-- the host

nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_1 = {}

-- Size: Time Stamp 1
nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_1.size = 8

-- Parse: Time Stamp 1
nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_1.parse = TvbRange.uint64

-- Dissect: Time Stamp 1
nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_1.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_1.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_1.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.time_stamp_1
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 3 then field = omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.time_stamp_1_utc end

  if value == UInt64(0x00000000, 0x00000000) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Time Stamp 1: No Value")
    return offset + length, value
  end

  if value == UInt64(0x30303030, 0x30303030) then
    -- Null: keeps the field's type, reads as its name
    local item = tree.add(parent, field, range, NSTime.new(0, 0))
    item:set_text("Time Stamp 1: Zero Digits")
    return offset + length, value
  end

  -- The Dos epoch is the first of January 1980, moved here onto the unix one;
  -- a jiffy is a 65536th of a second, its remainder scaled to nanoseconds
  local seconds = (value / 65536):tonumber() + 315532800
  local nanos = math.floor((value % 65536):tonumber() * 1000000000 / 65536)

  -- Kept in Asia/Kolkata: the count as it is sent is the zone's own date and clock
  if nse_nseegr_orderentry_nnfdirect_v1_3.timestamp_format == 4 then
    local item = tree.add(parent, field, range, NSTime.new(seconds, nanos))
    item:set_text("Time Stamp 1: "..os.date("!%Y-%m-%d %H:%M:%S.", seconds)..string.format("%09d", nanos).." Asia/Kolkata")
    return offset + length, value
  end

  -- An instant is the source's clock less the offset the reader states for its zone
  tree.add(parent, field, range, NSTime.new(seconds - nse_nseegr_orderentry_nnfdirect_v1_3.zone_offset, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Time Stamp 2: Set by the host: the number of the machine the packet comes from on an order entry
-- connection, the stream number on a drop copy one; zero when sent to the host

nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_2 = {}

-- Size: Time Stamp 2
nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_2.size = 8

-- Parse: Time Stamp 2
nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_2.parse = TvbRange.uint64

-- Display: Time Stamp 2
nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_2.display = function(value)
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
nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_2.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_2.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_2.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.time_stamp_2, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Token: This field contains the token number of the security being updated

nse_nseegr_orderentry_nnfdirect_v1_3.token = {}

-- Size: Token
nse_nseegr_orderentry_nnfdirect_v1_3.token.size = 4

-- Parse: Token
nse_nseegr_orderentry_nnfdirect_v1_3.token.parse = TvbRange.int

-- Display: Token
nse_nseegr_orderentry_nnfdirect_v1_3.token.display = function(value)
  return "Token: "..value
end

-- Dissect: Token
nse_nseegr_orderentry_nnfdirect_v1_3.token.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.token.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.token.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.token.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.token, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Buy: Total buy quantity in the auction

nse_nseegr_orderentry_nnfdirect_v1_3.total_buy = {}

-- Size: Total Buy
nse_nseegr_orderentry_nnfdirect_v1_3.total_buy.size = 4

-- Parse: Total Buy
nse_nseegr_orderentry_nnfdirect_v1_3.total_buy.parse = TvbRange.int

-- Display: Total Buy
nse_nseegr_orderentry_nnfdirect_v1_3.total_buy.display = function(value)
  return "Total Buy: "..value
end

-- Dissect: Total Buy
nse_nseegr_orderentry_nnfdirect_v1_3.total_buy.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.total_buy.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.total_buy.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.total_buy.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.total_buy, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Sell: Total sell quantity in the auction

nse_nseegr_orderentry_nnfdirect_v1_3.total_sell = {}

-- Size: Total Sell
nse_nseegr_orderentry_nnfdirect_v1_3.total_sell.size = 4

-- Parse: Total Sell
nse_nseegr_orderentry_nnfdirect_v1_3.total_sell.parse = TvbRange.int

-- Display: Total Sell
nse_nseegr_orderentry_nnfdirect_v1_3.total_sell.display = function(value)
  return "Total Sell: "..value
end

-- Dissect: Total Sell
nse_nseegr_orderentry_nnfdirect_v1_3.total_sell.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.total_sell.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.total_sell.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.total_sell.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.total_sell, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Vol Remaining: This field specifies the total quantity remaining from the original quantity
-- after trade(s)

nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining = {}

-- Size: Total Vol Remaining
nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.size = 4

-- Parse: Total Vol Remaining
nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.parse = TvbRange.int

-- Display: Total Vol Remaining
nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.display = function(value)
  return "Total Vol Remaining: "..value
end

-- Dissect: Total Vol Remaining
nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.total_vol_remaining, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trader Id: This field should contain the user ID

nse_nseegr_orderentry_nnfdirect_v1_3.trader_id = {}

-- Size: Trader Id
nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.size = 4

-- Parse: Trader Id
nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.parse = TvbRange.int

-- Display: Trader Id
nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.display = function(value)
  return "Trader Id: "..value
end

-- Dissect: Trader Id
nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trader_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trader Name: This field when received from the host contains the user’s name

nse_nseegr_orderentry_nnfdirect_v1_3.trader_name = {}

-- Size: Trader Name
nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.size = 26

-- Display: Trader Name
nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.display = function(value)
  return "Trader Name: "..value
end

-- Dissect: Trader Name
nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trader_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trader Num: This field contains the trader’s or user ID

nse_nseegr_orderentry_nnfdirect_v1_3.trader_num = {}

-- Size: Trader Num
nse_nseegr_orderentry_nnfdirect_v1_3.trader_num.size = 4

-- Parse: Trader Num
nse_nseegr_orderentry_nnfdirect_v1_3.trader_num.parse = TvbRange.int

-- Display: Trader Num
nse_nseegr_orderentry_nnfdirect_v1_3.trader_num.display = function(value)
  return "Trader Num: "..value
end

-- Dissect: Trader Num
nse_nseegr_orderentry_nnfdirect_v1_3.trader_num.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.trader_num.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.trader_num.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.trader_num.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trader_num, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Code: Type of message sent or received

nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code = {}

-- Size: Transaction Code
nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.size = 2

-- Parse: Transaction Code
nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.parse = TvbRange.int

-- Display: Transaction Code
nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.labels = {
  [18017] = "Transaction Code: Auction Inquiry Response Message (18017)",
  [5717] = "Transaction Code: Branch Order Value Limit Update Out Message (5717)",
  [5716] = "Transaction Code: Branch Order Value Limit Update In Message (5716)",
  [5790] = "Transaction Code: Cancel On Logout Status Request Message (5790)",
  [5791] = "Transaction Code: Cancel On Logout Status Response Message (5791)",
  [2302] = "Transaction Code: Error Response Message (2302)",
  [7000] = "Transaction Code: Message Download Request Message (7000)",
  [23008] = "Transaction Code: Secure Box Registration Request Message (23008)",
  [18016] = "Transaction Code: Auction Inquiry Request Message (18016)",
  [20322] = "Transaction Code: Box Sign Off Message (20322)",
  [23000] = "Transaction Code: Box Sign On Request Message (23000)",
  [23001] = "Transaction Code: Box Sign On Response Message (23001)",
  [2400] = "Transaction Code: Gateway Router Request Message (2400)",
  [2401] = "Transaction Code: Gateway Router Response Message (2401)",
  [5295] = "Transaction Code: Control Message To Trader Message (5295)",
  [2212] = "Transaction Code: Trade Confirmation Message (2212)",
  [2222] = "Transaction Code: Trade Confirmation Message (2222)",
  [2282] = "Transaction Code: Trade Confirmation Message (2282)",
  [2286] = "Transaction Code: Trade Confirmation Message (2286)",
  [2287] = "Transaction Code: Trade Confirmation Message (2287)",
  [2012] = "Transaction Code: Order Entry Out Message (2012)",
  [2042] = "Transaction Code: Order Entry Out Message (2042)",
  [2061] = "Transaction Code: Order Entry Out Message (2061)",
  [2072] = "Transaction Code: Order Entry Out Message (2072)",
  [2073] = "Transaction Code: Order Entry Out Message (2073)",
  [2074] = "Transaction Code: Order Entry Out Message (2074)",
  [2075] = "Transaction Code: Order Entry Out Message (2075)",
  [2170] = "Transaction Code: Order Entry Out Message (2170)",
  [2231] = "Transaction Code: Order Entry Out Message (2231)",
  [9002] = "Transaction Code: Order Entry Out Message (9002)",
  [2001] = "Transaction Code: Order Entry Short Message (2001)",
  [2071] = "Transaction Code: Order Entry Short Message (2071)",
  [2000] = "Transaction Code: Order Entry In Message (2000)",
  [2040] = "Transaction Code: Order Entry In Message (2040)",
  [2062] = "Transaction Code: Order Entry In Message (2062)",
  [2070] = "Transaction Code: Order Entry In Message (2070)",
  [5722] = "Transaction Code: Order Limit Update Out Message (5722)",
  [5721] = "Transaction Code: Order Limit Update In Message (5721)",
  [5739] = "Transaction Code: Password Reset Out Message (5739)",
  [5738] = "Transaction Code: Password Reset In Message (5738)",
  [18130] = "Transaction Code: Security Status Change Message (18130)",
  [18707] = "Transaction Code: Security Status Change Message (18707)",
  [18720] = "Transaction Code: Security Master Change Message (18720)",
  [5724] = "Transaction Code: Sign On Request Out Message (5724)",
  [2300] = "Transaction Code: Sign On Request In Message (2300)",
  [5723] = "Transaction Code: Sign On Request In Message (5723)",
  [2301] = "Transaction Code: Sign On Response Message (2301)",
  [1601] = "Transaction Code: System Information Message (1601)",
  [7321] = "Transaction Code: System Information Message (7321)",
  [2223] = "Transaction Code: Trade Inquiry Out Message (2223)",
  [5441] = "Transaction Code: Trade Inquiry Out Message (5441)",
  [5440] = "Transaction Code: Trade Inquiry In Message (5440)",
  [5445] = "Transaction Code: Trade Inquiry In Message (5445)",
  [7307] = "Transaction Code: Update Local Database Header Message (7307)",
  [7308] = "Transaction Code: Update Local Database Trailer Message (7308)",
  [7300] = "Transaction Code: Update Local Database Request Message (7300)",
  [5792] = "Transaction Code: Trade Modification Cancellation Status Request Message (5792)",
  [5575] = "Transaction Code: User Unlock Approval Rejection Message (5575)",
  [5579] = "Transaction Code: User Unlock Approval Rejection Message (5579)",
  [5424] = "Transaction Code: User Unlock Request Message (5424)",
  [5425] = "Transaction Code: User Unlock Requested Response Message (5425)",
  [5720] = "Transaction Code: User Order Value Limit Update Out Message (5720)",
  [5719] = "Transaction Code: User Order Value Limit Update In Message (5719)",
  [5793] = "Transaction Code: Trade Modification Cancellation Status Response Message (5793)",
  [2321] = "Transaction Code: Sign Off Confirmation Message (2321)",
  [7011] = "Transaction Code: Header Record Message (7011)",
  [7021] = "Transaction Code: Message Record Message (7021)",
  [7031] = "Transaction Code: Trailer Record Message (7031)",
  [1600] = "Transaction Code: System Information Request Message (1600)",
  [23009] = "Transaction Code: Secure Box Registration Response Message (23009)",
  [7304] = "Transaction Code: Update Local Database Data Message (7304)",
}

nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.display = function(value)
  return nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.labels[value] or "Transaction Code: Unknown("..value..")"
end

-- Dissect: Transaction Code
nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.transaction_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trd Mod Cxl Bit: This field should contain user’s Trade Cancellation Status to be set

nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit = {}

-- Size: Trd Mod Cxl Bit
nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.size = 1

-- Parse: Trd Mod Cxl Bit
nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.parse = TvbRange.string

-- Display: Trd Mod Cxl Bit
nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.display = function(value)
  return "Trd Mod Cxl Bit: "..value
end

-- Dissect: Trd Mod Cxl Bit
nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trd_mod_cxl_bit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trigger Price: This field is applicable only for a Stop Loss order and should be a multiple of
-- the tick size

nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price = {}

-- Size: Trigger Price
nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.size = 4

-- Parse: Trigger Price
nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.parse = TvbRange.int

-- Display: Trigger Price
nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.display = function(value)
  return "Trigger Price: "..value
end

-- Translate: Trigger Price
nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.translate = function(raw)
  return raw/100
end

-- Dissect: Trigger Price
nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trigger_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Id: This field should contain User ID of user/broker

nse_nseegr_orderentry_nnfdirect_v1_3.user_id = {}

-- Size: User Id
nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size = 4

-- Parse: User Id
nse_nseegr_orderentry_nnfdirect_v1_3.user_id.parse = TvbRange.int

-- Display: User Id
nse_nseegr_orderentry_nnfdirect_v1_3.user_id.display = function(value)
  return "User Id: "..value
end

-- Dissect: User Id
nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Order Buy Value Limit: Buy value limit set for the user

nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit = {}

-- Size: User Order Buy Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.size = 8

-- Parse: User Order Buy Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.parse = TvbRange.float

-- Display: User Order Buy Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.display = function(value)
  return "User Order Buy Value Limit: "..value
end

-- Translate: User Order Buy Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.translate = function(raw)
  return raw/10000000
end

-- Dissect: User Order Buy Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_order_buy_value_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Order Sell Value Limit: Sell value limit set for the user

nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit = {}

-- Size: User Order Sell Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.size = 8

-- Parse: User Order Sell Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.parse = TvbRange.float

-- Display: User Order Sell Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.display = function(value)
  return "User Order Sell Value Limit: "..value
end

-- Translate: User Order Sell Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.translate = function(raw)
  return raw/10000000
end

-- Dissect: User Order Sell Value Limit
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.size
  local range = buffer(offset, length)
  local raw = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.parse(range)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.translate(raw)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_order_sell_value_limit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- User Type: This field indicates the type of user

nse_nseegr_orderentry_nnfdirect_v1_3.user_type = {}

-- Size: User Type
nse_nseegr_orderentry_nnfdirect_v1_3.user_type.size = 2

-- Parse: User Type
nse_nseegr_orderentry_nnfdirect_v1_3.user_type.parse = TvbRange.int

-- Display: User Type
nse_nseegr_orderentry_nnfdirect_v1_3.user_type.display = function(value)
  return "User Type: "..value
end

-- Dissect: User Type
nse_nseegr_orderentry_nnfdirect_v1_3.user_type.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.user_type.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.user_type.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.user_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Version Number: This field should contain the version number of the trading system

nse_nseegr_orderentry_nnfdirect_v1_3.version_number = {}

-- Size: Version Number
nse_nseegr_orderentry_nnfdirect_v1_3.version_number.size = 4

-- Parse: Version Number
nse_nseegr_orderentry_nnfdirect_v1_3.version_number.parse = TvbRange.int

-- Display: Version Number
nse_nseegr_orderentry_nnfdirect_v1_3.version_number.display = function(value)
  return "Version Number: "..value
end

-- Dissect: Version Number
nse_nseegr_orderentry_nnfdirect_v1_3.version_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.version_number.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.version_number.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.version_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.version_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Vol Filled Today: This field contains the quantity traded today

nse_nseegr_orderentry_nnfdirect_v1_3.vol_filled_today = {}

-- Size: Vol Filled Today
nse_nseegr_orderentry_nnfdirect_v1_3.vol_filled_today.size = 4

-- Parse: Vol Filled Today
nse_nseegr_orderentry_nnfdirect_v1_3.vol_filled_today.parse = TvbRange.int

-- Display: Vol Filled Today
nse_nseegr_orderentry_nnfdirect_v1_3.vol_filled_today.display = function(value)
  return "Vol Filled Today: "..value
end

-- Dissect: Vol Filled Today
nse_nseegr_orderentry_nnfdirect_v1_3.vol_filled_today.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.vol_filled_today.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.vol_filled_today.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.vol_filled_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.vol_filled_today, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: This field should specify the quantity of the order placed

nse_nseegr_orderentry_nnfdirect_v1_3.volume = {}

-- Size: Volume
nse_nseegr_orderentry_nnfdirect_v1_3.volume.size = 4

-- Parse: Volume
nse_nseegr_orderentry_nnfdirect_v1_3.volume.parse = TvbRange.int

-- Display: Volume
nse_nseegr_orderentry_nnfdirect_v1_3.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nse_nseegr_orderentry_nnfdirect_v1_3.volume.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.volume.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.volume.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Filled Today: This field contains the total quantity traded in a day

nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today = {}

-- Size: Volume Filled Today
nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.size = 4

-- Parse: Volume Filled Today
nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.parse = TvbRange.int

-- Display: Volume Filled Today
nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.display = function(value)
  return "Volume Filled Today: "..value
end

-- Dissect: Volume Filled Today
nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.volume_filled_today, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Freeze Percent: This field will be no longer applicable

nse_nseegr_orderentry_nnfdirect_v1_3.volume_freeze_percent = {}

-- Size: Volume Freeze Percent
nse_nseegr_orderentry_nnfdirect_v1_3.volume_freeze_percent.size = 2

-- Parse: Volume Freeze Percent
nse_nseegr_orderentry_nnfdirect_v1_3.volume_freeze_percent.parse = TvbRange.int

-- Display: Volume Freeze Percent
nse_nseegr_orderentry_nnfdirect_v1_3.volume_freeze_percent.display = function(value)
  return "Volume Freeze Percent: "..value
end

-- Dissect: Volume Freeze Percent
nse_nseegr_orderentry_nnfdirect_v1_3.volume_freeze_percent.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.volume_freeze_percent.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.volume_freeze_percent.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.volume_freeze_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.volume_freeze_percent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Warning Percent: This field contains the warning percentage

nse_nseegr_orderentry_nnfdirect_v1_3.warning_percent = {}

-- Size: Warning Percent
nse_nseegr_orderentry_nnfdirect_v1_3.warning_percent.size = 2

-- Parse: Warning Percent
nse_nseegr_orderentry_nnfdirect_v1_3.warning_percent.parse = TvbRange.int

-- Display: Warning Percent
nse_nseegr_orderentry_nnfdirect_v1_3.warning_percent.display = function(value)
  return "Warning Percent: "..value
end

-- Dissect: Warning Percent
nse_nseegr_orderentry_nnfdirect_v1_3.warning_percent.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.warning_percent.size
  local range = buffer(offset, length)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.warning_percent.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.warning_percent.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.warning_percent, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Workstation Number

nse_nseegr_orderentry_nnfdirect_v1_3.workstation_number = {}

-- Size: Workstation Number
nse_nseegr_orderentry_nnfdirect_v1_3.workstation_number.size = 14

-- Display: Workstation Number
nse_nseegr_orderentry_nnfdirect_v1_3.workstation_number.display = function(value)
  return "Workstation Number: "..value
end

-- Dissect: Workstation Number
nse_nseegr_orderentry_nnfdirect_v1_3.workstation_number.dissect = function(buffer, offset, packet, parent)
  local length = nse_nseegr_orderentry_nnfdirect_v1_3.workstation_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.workstation_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.workstation_number, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nse NseEgr OrderEntry NnfDirect 1.3
-----------------------------------------------------------------------

-- ***********************************************************************
-- Local Database Data: Record body selected by Inner Transaction Code

nse_nseegr_orderentry_nnfdirect_v1_3.local_database_data = {}

-- Display: Local Database Data
nse_nseegr_orderentry_nnfdirect_v1_3.local_database_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Local Database Data
nse_nseegr_orderentry_nnfdirect_v1_3.local_database_data.fields = function(buffer, offset, packet, parent, size_of_local_database_data)
  local index = offset

  -- Dependency for Data Payload
  local end_of_payload = offset + size_of_local_database_data

  -- Data Payload: 0 Byte
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, data_payload = nse_nseegr_orderentry_nnfdirect_v1_3.data_payload.dissect(buffer, index, packet, parent, end_of_payload - index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Local Database Data
nse_nseegr_orderentry_nnfdirect_v1_3.local_database_data.dissect = function(buffer, offset, packet, parent, size_of_local_database_data)
  local index = offset + size_of_local_database_data

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.local_database_data, buffer(offset, 0))
    local decoded, failure = pcall(nse_nseegr_orderentry_nnfdirect_v1_3.local_database_data.fields, bounded, offset, packet, parent, size_of_local_database_data)
    if not decoded then
      undecoded(failure, parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.undecoded, "Local Database Data does not decode within its "..size_of_local_database_data.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Local Database Data reads "..(failure - offset).." of its "..size_of_local_database_data.." bytes")
    end
    tree.set_len(parent, size_of_local_database_data)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.local_database_data.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nse_nseegr_orderentry_nnfdirect_v1_3.local_database_data.fields, bounded, offset, packet, parent, size_of_local_database_data)
    if not decoded then
      undecoded(failure, parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.undecoded, "Local Database Data does not decode within its "..size_of_local_database_data.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Local Database Data reads "..(failure - offset).." of its "..size_of_local_database_data.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Inner Header: Forty byte header prefacing each downloaded record

nse_nseegr_orderentry_nnfdirect_v1_3.inner_header = {}

-- Size: Inner Header
nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.inner_trader_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.inner_log_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.inner_alpha_char.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.inner_transaction_code.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.inner_error_code.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.inner_timestamp.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_2.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.inner_message_length.size

-- Display: Inner Header
nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inner Header
nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inner Trader Id: LONG
  index, inner_trader_id = nse_nseegr_orderentry_nnfdirect_v1_3.inner_trader_id.dissect(buffer, index, packet, parent)

  -- Inner Log Time: LONG
  index, inner_log_time = nse_nseegr_orderentry_nnfdirect_v1_3.inner_log_time.dissect(buffer, index, packet, parent)

  -- Inner Alpha Char: CHAR
  index, inner_alpha_char = nse_nseegr_orderentry_nnfdirect_v1_3.inner_alpha_char.dissect(buffer, index, packet, parent)

  -- Inner Transaction Code: SHORT
  index, inner_transaction_code = nse_nseegr_orderentry_nnfdirect_v1_3.inner_transaction_code.dissect(buffer, index, packet, parent)

  -- Inner Error Code: SHORT
  index, inner_error_code = nse_nseegr_orderentry_nnfdirect_v1_3.inner_error_code.dissect(buffer, index, packet, parent)

  -- Inner Timestamp: LONG LONG
  index, inner_timestamp = nse_nseegr_orderentry_nnfdirect_v1_3.inner_timestamp.dissect(buffer, index, packet, parent)

  -- Inner Time Stamp 1: CHAR
  index, inner_time_stamp_1 = nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_1.dissect(buffer, index, packet, parent)

  -- Inner Time Stamp 2: CHAR
  index, inner_time_stamp_2 = nse_nseegr_orderentry_nnfdirect_v1_3.inner_time_stamp_2.dissect(buffer, index, packet, parent)

  -- Inner Message Length: SHORT
  index, inner_message_length = nse_nseegr_orderentry_nnfdirect_v1_3.inner_message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inner Header
nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inner_header, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Update Local Database Data Message: Carries one local database record wrapped in an inner header

nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_data_message = {}

-- Calculate size of: Update Local Database Data Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_data_message.size = function(buffer, offset)
  local index = 0

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.size

  -- Parse runtime size of: Local Database Data
  index = index + buffer(offset + index - 42, 2):int()

  return index
end

-- Display: Update Local Database Data Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_data_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Data Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_data_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inner Header: Struct of 9 fields
  index, inner_header = nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):int()

  -- Runtime Size Of: Local Database Data
  index, local_database_data = nse_nseegr_orderentry_nnfdirect_v1_3.local_database_data.dissect(buffer, index, packet, parent, message_length)

  return index
end

-- Dissect: Update Local Database Data Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_data_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.update_local_database_data_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_data_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_data_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_data_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Secure Box Registration Response Message: The trading system answers a secure box registration

nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_response_message = {}

-- Display: Secure Box Registration Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_response_message.display = function(packet, parent, length)
  return "Secure Box Registration Response Message"
end


-- Dissect: Secure Box Registration Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_response_message.dissect = function(buffer, offset, packet, parent)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_response_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Trailer Record Message: Signals the message download is complete for a stream

nse_nseegr_orderentry_nnfdirect_v1_3.trailer_record_message = {}

-- Display: Trailer Record Message
nse_nseegr_orderentry_nnfdirect_v1_3.trailer_record_message.display = function(packet, parent, length)
  return "Trailer Record Message"
end


-- Dissect: Trailer Record Message
nse_nseegr_orderentry_nnfdirect_v1_3.trailer_record_message.dissect = function(buffer, offset, packet, parent)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.trailer_record_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Message Download Data: Record body selected by Inner Transaction Code

nse_nseegr_orderentry_nnfdirect_v1_3.message_download_data = {}

-- Display: Message Download Data
nse_nseegr_orderentry_nnfdirect_v1_3.message_download_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Download Data
nse_nseegr_orderentry_nnfdirect_v1_3.message_download_data.fields = function(buffer, offset, packet, parent, size_of_message_download_data)
  local index = offset

  -- Dependency for Data Payload
  local end_of_payload = offset + size_of_message_download_data

  -- Data Payload: 0 Byte
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index
    index, data_payload = nse_nseegr_orderentry_nnfdirect_v1_3.data_payload.dissect(buffer, index, packet, parent, end_of_payload - index)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end

-- Dissect: Message Download Data
nse_nseegr_orderentry_nnfdirect_v1_3.message_download_data.dissect = function(buffer, offset, packet, parent, size_of_message_download_data)
  local index = offset + size_of_message_download_data

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.message_download_data, buffer(offset, 0))
    local decoded, failure = pcall(nse_nseegr_orderentry_nnfdirect_v1_3.message_download_data.fields, bounded, offset, packet, parent, size_of_message_download_data)
    if not decoded then
      undecoded(failure, parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.undecoded, "Message Download Data does not decode within its "..size_of_message_download_data.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message Download Data reads "..(failure - offset).." of its "..size_of_message_download_data.." bytes")
    end
    tree.set_len(parent, size_of_message_download_data)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.message_download_data.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nse_nseegr_orderentry_nnfdirect_v1_3.message_download_data.fields, bounded, offset, packet, parent, size_of_message_download_data)
    if not decoded then
      undecoded(failure, parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.undecoded, "Message Download Data does not decode within its "..size_of_message_download_data.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Message Download Data reads "..(failure - offset).." of its "..size_of_message_download_data.." bytes")
    end

    return index
  end
end

-- ***********************************************************************
-- Message Record Message: Carries one message download record wrapped in an inner header (Table
-- 18). The list of transaction codes sizes MESSAGE_RECORD at 40 bytes, the header alone; Table 18
-- prints 80 to 512 bytes with a Data field after the header, and its fields are transcribed

nse_nseegr_orderentry_nnfdirect_v1_3.message_record_message = {}

-- Calculate size of: Message Record Message
nse_nseegr_orderentry_nnfdirect_v1_3.message_record_message.size = function(buffer, offset)
  local index = 0

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.size

  -- Parse runtime size of: Message Download Data
  index = index + buffer(offset + index - 42, 2):int()

  return index
end

-- Display: Message Record Message
nse_nseegr_orderentry_nnfdirect_v1_3.message_record_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Record Message
nse_nseegr_orderentry_nnfdirect_v1_3.message_record_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Inner Header: Struct of 9 fields
  index, inner_header = nse_nseegr_orderentry_nnfdirect_v1_3.inner_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Length
  local message_length = buffer(offset - 2, 2):int()

  -- Runtime Size Of: Message Download Data
  index, message_download_data = nse_nseegr_orderentry_nnfdirect_v1_3.message_download_data.dissect(buffer, index, packet, parent, message_length)

  return index
end

-- Dissect: Message Record Message
nse_nseegr_orderentry_nnfdirect_v1_3.message_record_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.message_record_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.message_record_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.message_record_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.message_record_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Header Record Message: Opens the message download for a stream

nse_nseegr_orderentry_nnfdirect_v1_3.header_record_message = {}

-- Display: Header Record Message
nse_nseegr_orderentry_nnfdirect_v1_3.header_record_message.display = function(packet, parent, length)
  return "Header Record Message"
end


-- Dissect: Header Record Message
nse_nseegr_orderentry_nnfdirect_v1_3.header_record_message.dissect = function(buffer, offset, packet, parent)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.header_record_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Sign Off Confirmation Message: The trading system confirms the trader is signed off

nse_nseegr_orderentry_nnfdirect_v1_3.sign_off_confirmation_message = {}

-- Display: Sign Off Confirmation Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_off_confirmation_message.display = function(packet, parent, length)
  return "Sign Off Confirmation Message"
end


-- Dissect: Sign Off Confirmation Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_off_confirmation_message.dissect = function(buffer, offset, packet, parent)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.sign_off_confirmation_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Trade Modification Cancellation Status Response Message: Sent as TRD_MOD_CXL_STATUS_CHANGE _OUT

nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_response_message = {}

-- Size: Trade Modification Cancellation Status Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_response_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size

-- Display: Trade Modification Cancellation Status Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Modification Cancellation Status Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Trd Mod Cxl Bit: CHAR
  index, trd_mod_cxl_bit = nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  return index
end

-- Dissect: Trade Modification Cancellation Status Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trade_modification_cancellation_status_response_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- User Limits: USER_LIMITS

nse_nseegr_orderentry_nnfdirect_v1_3.user_limits = {}

-- Size: User Limits
nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size

-- Display: User Limits
nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Limits
nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.size
  end

  -- User Order Buy Value Limit: DOUBLE
  index, user_order_buy_value_limit = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_buy_value_limit.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.size
  end

  -- User Order Sell Value Limit: DOUBLE
  index, user_order_sell_value_limit = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_sell_value_limit.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size
  end

  return index
end

-- Dissect: User Limits
nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_limits, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- User Order Value Limit Update Out Message: Sent as USER_ORDER_LIMIT_UPDATE_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_out_message = {}

-- Size: User Order Value Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_out_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.size

-- Display: User Order Value Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Order Value Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Branch: SHORT
  index, branch = nse_nseegr_orderentry_nnfdirect_v1_3.branch.dissect(buffer, index, packet, parent)

  -- Reserved 26: CHAR
  if show.padding then
    index, reserved_26 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.size
  end

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- User Limits: Struct of 5 fields
  index, user_limits = nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Order Value Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_order_value_limit_update_out_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_out_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- User Unlock Requested Response Message: Sent as USER_ADDR_UNLOCK_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_requested_response_message = {}

-- Size: User Unlock Requested Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_requested_response_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size

-- Display: User Unlock Requested Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_requested_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Unlock Requested Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_requested_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Unlock Requested Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_requested_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_unlock_requested_response_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_requested_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_requested_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_requested_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- User Unlock Approval Rejection Message: Sent as USER_ADDR_UNLOCK_APPROVE_OUT,
-- USER_ADDR_UNLOCK_REJECT_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_approval_rejection_message = {}

-- Size: User Unlock Approval Rejection Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_approval_rejection_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size

-- Display: User Unlock Approval Rejection Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_approval_rejection_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Unlock Approval Rejection Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_approval_rejection_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Unlock Approval Rejection Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_approval_rejection_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_unlock_approval_rejection_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_approval_rejection_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_approval_rejection_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_approval_rejection_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Update Local Database Trailer Message: Sent as UPDATE_LOCALDB_TRAILER

nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_trailer_message = {}

-- Size: Update Local Database Trailer Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_trailer_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size

-- Display: Update Local Database Trailer Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_trailer_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Trailer Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_trailer_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size
  end

  return index
end

-- Dissect: Update Local Database Trailer Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_trailer_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.update_local_database_trailer_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_trailer_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_trailer_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_trailer_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Update Local Database Header Message: Sent as UPDATE_LOCALDB_HEADER

nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_header_message = {}

-- Size: Update Local Database Header Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_header_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size

-- Display: Update Local Database Header Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_header_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Header Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_header_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size
  end

  return index
end

-- Dissect: Update Local Database Header Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_header_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.update_local_database_header_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_header_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_header_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_header_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sec Info: SEC_INFO

nse_nseegr_orderentry_nnfdirect_v1_3.sec_info = {}

-- Size: Sec Info
nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.symbol.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.series.size

-- Display: Sec Info
nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sec Info
nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Symbol: CHAR
  index, symbol = nse_nseegr_orderentry_nnfdirect_v1_3.symbol.dissect(buffer, index, packet, parent)

  -- Series: CHAR
  index, series = nse_nseegr_orderentry_nnfdirect_v1_3.series.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sec Info
nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sec_info, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Inquiry Out Message: Sent as TRADE_ERROR, TRADE_CANCEL_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_out_message = {}

-- Size: Trade Inquiry Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_out_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.market_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.buy_broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sell_broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.buy_account_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sell_account_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.buy_pan.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sell_pan.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.size

-- Display: Trade Inquiry Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Inquiry Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nse_nseegr_orderentry_nnfdirect_v1_3.market_type.dissect(buffer, index, packet, parent)

  -- New Volume: LONG
  index, new_volume = nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.size
  end

  -- Buy Broker Id: CHAR
  index, buy_broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.buy_broker_id.dissect(buffer, index, packet, parent)

  -- Sell Broker Id: CHAR
  index, sell_broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.sell_broker_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.dissect(buffer, index, packet, parent)

  -- Requested By: SHORT
  index, requested_by = nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.dissect(buffer, index, packet, parent)

  -- Buy Account Number: CHAR
  index, buy_account_number = nse_nseegr_orderentry_nnfdirect_v1_3.buy_account_number.dissect(buffer, index, packet, parent)

  -- Sell Account Number: CHAR
  index, sell_account_number = nse_nseegr_orderentry_nnfdirect_v1_3.sell_account_number.dissect(buffer, index, packet, parent)

  -- Buy Pan: CHAR
  index, buy_pan = nse_nseegr_orderentry_nnfdirect_v1_3.buy_pan.dissect(buffer, index, packet, parent)

  -- Sell Pan: CHAR
  index, sell_pan = nse_nseegr_orderentry_nnfdirect_v1_3.sell_pan.dissect(buffer, index, packet, parent)

  -- Reserved 60: CHAR
  if show.padding then
    index, reserved_60 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.size
  end

  return index
end

-- Dissect: Trade Inquiry Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trade_inquiry_out_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_out_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Eligible Indicator: Flags packed into 1 byte

nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator = {}

-- Size: Security Eligible Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.size = 1

-- Parse: Security Eligible Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.parse = TvbRange.le_uint

-- Display: Security Eligible Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Books Merged flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Books Merged"
  end
  -- Is Minimum Fill flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Minimum Fill"
  end
  -- Is Aon flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Aon"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Eligible Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.bits = function(range, value, packet, parent)

  -- Security Eligible Reserved: 5 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_eligible_reserved, range, value)

  -- Books Merged: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.books_merged, range, value)

  -- Minimum Fill: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.minimum_fill, range, value)

  -- Aon: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.aon, range, value)
end

-- Dissect: Security Eligible Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.size
  local range = buffer(offset, size)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_eligible_indicator, range, display)

  if show.structs then
    nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Security Eligible Indicators

nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicators = {}

-- Size: Security Eligible Indicators
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicators.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size

-- Display: Security Eligible Indicators
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicators.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Eligible Indicators
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicators.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Security Eligible Indicator: Struct of 4 fields
  index, security_eligible_indicator = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  return index
end

-- Dissect: Security Eligible Indicators
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicators.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_eligible_indicators, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicators.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicators.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicators.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Information Message: Sent as SYSTEM_INFORMATION_OUT, PARTIAL_SYSTEM_INFORMATION

nse_nseegr_orderentry_nnfdirect_v1_3.system_information_message = {}

-- Size: System Information Message
nse_nseegr_orderentry_nnfdirect_v1_3.system_information_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.normal.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.oddlot.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.spot.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.auction.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.market_index.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.default_settlement_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_default_settlement_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.third_default_settlement_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.warning_percent.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.volume_freeze_percent.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.terminal_idle_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.maximum_gtc_days.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicators.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_quantity_percent_allowed.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6.size

-- Display: System Information Message
nse_nseegr_orderentry_nnfdirect_v1_3.system_information_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Information Message
nse_nseegr_orderentry_nnfdirect_v1_3.system_information_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Normal: SHORT
  index, normal = nse_nseegr_orderentry_nnfdirect_v1_3.normal.dissect(buffer, index, packet, parent)

  -- Oddlot: SHORT
  index, oddlot = nse_nseegr_orderentry_nnfdirect_v1_3.oddlot.dissect(buffer, index, packet, parent)

  -- Spot: SHORT
  index, spot = nse_nseegr_orderentry_nnfdirect_v1_3.spot.dissect(buffer, index, packet, parent)

  -- Auction: SHORT
  index, auction = nse_nseegr_orderentry_nnfdirect_v1_3.auction.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size
  end

  -- Second Reserved 2: SHORT
  if show.padding then
    index, second_reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_2.size
  end

  -- Market Index: LONG
  index, market_index = nse_nseegr_orderentry_nnfdirect_v1_3.market_index.dissect(buffer, index, packet, parent)

  -- Default Settlement Period: SHORT
  index, default_settlement_period = nse_nseegr_orderentry_nnfdirect_v1_3.default_settlement_period.dissect(buffer, index, packet, parent)

  -- Second Default Settlement Period: SHORT
  index, second_default_settlement_period = nse_nseegr_orderentry_nnfdirect_v1_3.second_default_settlement_period.dissect(buffer, index, packet, parent)

  -- Third Default Settlement Period: SHORT
  index, third_default_settlement_period = nse_nseegr_orderentry_nnfdirect_v1_3.third_default_settlement_period.dissect(buffer, index, packet, parent)

  -- Competitor Period: SHORT
  index, competitor_period = nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.dissect(buffer, index, packet, parent)

  -- Warning Percent: SHORT
  index, warning_percent = nse_nseegr_orderentry_nnfdirect_v1_3.warning_percent.dissect(buffer, index, packet, parent)

  -- Volume Freeze Percent: SHORT
  index, volume_freeze_percent = nse_nseegr_orderentry_nnfdirect_v1_3.volume_freeze_percent.dissect(buffer, index, packet, parent)

  -- Third Reserved 2: SHORT
  if show.padding then
    index, third_reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_2.size
  end

  -- Terminal Idle Time: SHORT
  index, terminal_idle_time = nse_nseegr_orderentry_nnfdirect_v1_3.terminal_idle_time.dissect(buffer, index, packet, parent)

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.dissect(buffer, index, packet, parent)

  -- Maximum Gtc Days: SHORT
  index, maximum_gtc_days = nse_nseegr_orderentry_nnfdirect_v1_3.maximum_gtc_days.dissect(buffer, index, packet, parent)

  -- Security Eligible Indicators: Struct of 2 fields
  index, security_eligible_indicators = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligible_indicators.dissect(buffer, index, packet, parent)

  -- Disclosed Quantity Percent Allowed: SHORT
  index, disclosed_quantity_percent_allowed = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_quantity_percent_allowed.dissect(buffer, index, packet, parent)

  -- Reserved 6: CHAR
  if show.padding then
    index, reserved_6 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_6.size
  end

  return index
end

-- Dissect: System Information Message
nse_nseegr_orderentry_nnfdirect_v1_3.system_information_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.system_information_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.system_information_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.system_information_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.system_information_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broker Eligibility Per Market Out: Flags packed into 2 bytes

nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out = {}

-- Size: Broker Eligibility Per Market Out
nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.size = 2

-- Parse: Broker Eligibility Per Market Out
nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.parse = TvbRange.uint

-- Display: Broker Eligibility Per Market Out
nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Preopen flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Preopen"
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

-- Dissect Bit Fields: Broker Eligibility Per Market Out
nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.bits = function(range, value, packet, parent)

  -- Preopen: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.preopen, range, value)

  -- Broker Eligibility Reserved Upper: 7 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_upper, range, value)

  -- Broker Eligibility Reserved Lower: 2 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_lower, range, value)

  -- Broker Eligibility Reserved Eleven: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_eleven, range, value)

  -- Broker Eligibility Reserved Twelve: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_twelve, range, value)

  -- Auction Market: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_market, range, value)

  -- Spot Market: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.spot_market, range, value)

  -- Oddlot Market: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.oddlot_market, range, value)

  -- Normal Market: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.normal_market, range, value)
end

-- Dissect: Broker Eligibility Per Market Out
nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.dissect = function(buffer, offset, packet, parent)
  local size = nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.size
  local range = buffer(offset, size)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_per_market_out, range, display)

  if show.structs then
    nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Sign On Response Message: Sent as SIGN_ON_REQUEST_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_response_message = {}

-- Size: Sign On Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_response_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.password.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.new_password.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.version_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.end_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.size

-- Display: Sign On Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sign On Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size
  end

  -- Password: CHAR
  index, password = nse_nseegr_orderentry_nnfdirect_v1_3.password.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.size
  end

  -- New Password: CHAR
  index, new_password = nse_nseegr_orderentry_nnfdirect_v1_3.new_password.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.dissect(buffer, index, packet, parent)

  -- Last Password Change Date: LONG
  index, last_password_change_date = nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Branch Id: SHORT
  index, branch_id = nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.dissect(buffer, index, packet, parent)

  -- Version Number: LONG
  index, version_number = nse_nseegr_orderentry_nnfdirect_v1_3.version_number.dissect(buffer, index, packet, parent)

  -- End Time: LONG
  index, end_time = nse_nseegr_orderentry_nnfdirect_v1_3.end_time.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.size
  end

  -- User Type: SHORT
  index, user_type = nse_nseegr_orderentry_nnfdirect_v1_3.user_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: DOUBLE
  index, sequence_number = nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.size
  end

  -- Broker Status: CHAR
  index, broker_status = nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.size
  end

  -- Broker Eligibility Per Market Out: Struct of 9 fields
  index, broker_eligibility_per_market_out = nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market_out.dissect(buffer, index, packet, parent)

  -- Broker Name: CHAR
  index, broker_name = nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.dissect(buffer, index, packet, parent)

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.size
  end

  -- Second Reserved 16: CHAR
  if show.padding then
    index, second_reserved_16 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.size
  end

  -- Third Reserved 16: CHAR
  if show.padding then
    index, third_reserved_16 = nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.size
  end

  return index
end

-- Dissect: Sign On Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sign_on_response_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broker Eligibility Per Market: Flags packed into 2 bytes

nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market = {}

-- Size: Broker Eligibility Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.size = 2

-- Parse: Broker Eligibility Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.parse = TvbRange.uint

-- Display: Broker Eligibility Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Preopen flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Preopen"
  end
  -- Is Auction Market flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Auction Market"
  end
  -- Is Normal Market flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Normal Market"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Broker Eligibility Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.bits = function(range, value, packet, parent)

  -- Preopen: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.preopen, range, value)

  -- Broker Eligibility Reserved Upper: 7 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_upper, range, value)

  -- Broker Eligibility Reserved Lower: 2 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_lower, range, value)

  -- Broker Eligibility Reserved Eleven: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_eleven, range, value)

  -- Broker Eligibility Reserved Twelve: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_twelve, range, value)

  -- Auction Market: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_market, range, value)

  -- Broker Eligibility Reserved Fourteen: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_fourteen, range, value)

  -- Broker Eligibility Reserved Fifteen: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_reserved_fifteen, range, value)

  -- Normal Market: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.normal_market, range, value)
end

-- Dissect: Broker Eligibility Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.dissect = function(buffer, offset, packet, parent)
  local size = nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.size
  local range = buffer(offset, size)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.broker_eligibility_per_market, range, display)

  if show.structs then
    nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Sign On Request Out Message: Sent as SIGN_OFF_TRADER_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_out_message = {}

-- Size: Sign On Request Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_out_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.password.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.new_password.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.version_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.workstation_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.show_index.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.size

-- Display: Sign On Request Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sign On Request Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size
  end

  -- Password: CHAR
  index, password = nse_nseegr_orderentry_nnfdirect_v1_3.password.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.size
  end

  -- New Password: CHAR
  index, new_password = nse_nseegr_orderentry_nnfdirect_v1_3.new_password.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.dissect(buffer, index, packet, parent)

  -- Last Password Change Date Time: LONG
  index, last_password_change_date_time = nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date_time.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Branch Id: SHORT
  index, branch_id = nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.dissect(buffer, index, packet, parent)

  -- Version Number: LONG
  index, version_number = nse_nseegr_orderentry_nnfdirect_v1_3.version_number.dissect(buffer, index, packet, parent)

  -- Reserved 56: CHAR
  if show.padding then
    index, reserved_56 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.size
  end

  -- User Type: SHORT
  index, user_type = nse_nseegr_orderentry_nnfdirect_v1_3.user_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: DOUBLE
  index, sequence_number = nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Workstation Number: CHAR
  index, workstation_number = nse_nseegr_orderentry_nnfdirect_v1_3.workstation_number.dissect(buffer, index, packet, parent)

  -- Broker Status: CHAR
  index, broker_status = nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.dissect(buffer, index, packet, parent)

  -- Show Index: CHAR
  index, show_index = nse_nseegr_orderentry_nnfdirect_v1_3.show_index.dissect(buffer, index, packet, parent)

  -- Broker Eligibility Per Market: Struct of 9 fields
  index, broker_eligibility_per_market = nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.dissect(buffer, index, packet, parent)

  -- Broker Name: CHAR
  index, broker_name = nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.dissect(buffer, index, packet, parent)

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.size
  end

  -- Second Reserved 16: CHAR
  if show.padding then
    index, second_reserved_16 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.size
  end

  -- Third Reserved 16: CHAR
  if show.padding then
    index, third_reserved_16 = nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.size
  end

  return index
end

-- Dissect: Sign On Request Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sign_on_request_out_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_out_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Purpose Indicator: Flags packed into 1 byte

nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator = {}

-- Size: Purpose Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.size = 1

-- Parse: Purpose Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.parse = TvbRange.le_uint

-- Display: Purpose Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Egm flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Egm"
  end
  -- Is Agm flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Agm"
  end
  -- Is Interest flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Interest"
  end
  -- Is Bonus flag set?
  if bit.band(value, 0x20) ~= 0 then
    flags[#flags + 1] = "Bonus"
  end
  -- Is Rights flag set?
  if bit.band(value, 0x40) ~= 0 then
    flags[#flags + 1] = "Rights"
  end
  -- Is Dividend flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Dividend"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Purpose Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.bits = function(range, value, packet, parent)

  -- Purpose Reserved: 2 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.purpose_reserved, range, value)

  -- Egm: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.egm, range, value)

  -- Agm: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.agm, range, value)

  -- Interest: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.interest, range, value)

  -- Bonus: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.bonus, range, value)

  -- Rights: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.rights, range, value)

  -- Dividend: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.dividend, range, value)
end

-- Dissect: Purpose Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.size
  local range = buffer(offset, size)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.purpose_indicator, range, display)

  if show.structs then
    nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Purpose

nse_nseegr_orderentry_nnfdirect_v1_3.purpose = {}

-- Size: Purpose
nse_nseegr_orderentry_nnfdirect_v1_3.purpose.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size

-- Display: Purpose
nse_nseegr_orderentry_nnfdirect_v1_3.purpose.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Purpose
nse_nseegr_orderentry_nnfdirect_v1_3.purpose.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Purpose Indicator: Struct of 7 fields
  index, purpose_indicator = nse_nseegr_orderentry_nnfdirect_v1_3.purpose_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  return index
end

-- Dissect: Purpose
nse_nseegr_orderentry_nnfdirect_v1_3.purpose.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.purpose, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.purpose.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.purpose.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.purpose.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Eligiblity Indicator: Flags packed into 1 byte

nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator = {}

-- Size: Eligiblity Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.size = 1

-- Parse: Eligiblity Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.parse = TvbRange.le_uint

-- Display: Eligiblity Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Participate In Market Index flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Participate In Market Index"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Eligiblity Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.bits = function(range, value, packet, parent)

  -- Eligibility Reserved: 5 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligibility_reserved, range, value)

  -- Eligibility Reserved Six: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligibility_reserved_six, range, value)

  -- Eligibility Reserved Seven: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligibility_reserved_seven, range, value)

  -- Participate In Market Index: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.participate_in_market_index, range, value)
end

-- Dissect: Eligiblity Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.size
  local range = buffer(offset, size)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligiblity_indicator, range, display)

  if show.structs then
    nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Eligiblity Indicators

nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicators = {}

-- Size: Eligiblity Indicators
nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicators.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size

-- Display: Eligiblity Indicators
nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicators.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Eligiblity Indicators
nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicators.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Eligiblity Indicator: Struct of 4 fields
  index, eligiblity_indicator = nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  return index
end

-- Dissect: Eligiblity Indicators
nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicators.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligiblity_indicators, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicators.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicators.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicators.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Eligibility Indicator: Flags packed into 1 byte

nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator = {}

-- Size: Security Eligibility Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.size = 1

-- Parse: Security Eligibility Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.parse = TvbRange.le_uint

-- Display: Security Eligibility Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Eligibility flag set?
  if bit.band(value, 0x80) ~= 0 then
    flags[#flags + 1] = "Eligibility"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Security Eligibility Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.bits = function(range, value, packet, parent)

  -- Security Eligibility Reserved: 7 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_eligibility_reserved, range, value)

  -- Eligibility: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.eligibility, range, value)
end

-- Dissect: Security Eligibility Indicator
nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.dissect = function(buffer, offset, packet, parent)
  local size = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.size
  local range = buffer(offset, size)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_eligibility_indicator, range, display)

  if show.structs then
    nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Secuirity Eligibility Per Market

nse_nseegr_orderentry_nnfdirect_v1_3.secuirity_eligibility_per_market = {}

-- Size: Secuirity Eligibility Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.secuirity_eligibility_per_market.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.status.size

-- Display: Secuirity Eligibility Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.secuirity_eligibility_per_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Secuirity Eligibility Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.secuirity_eligibility_per_market.fields = function(buffer, offset, packet, parent, secuirity_eligibility_per_market_index)
  local index = offset

  -- Implicit Secuirity Eligibility Per Market Index
  if secuirity_eligibility_per_market_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.secuirity_eligibility_per_market_index, secuirity_eligibility_per_market_index)
    tree.set_generated(iteration)
  end

  -- Security Eligibility Indicator: Struct of 2 fields
  index, security_eligibility_indicator = nse_nseegr_orderentry_nnfdirect_v1_3.security_eligibility_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Status: SHORT
  index, status = nse_nseegr_orderentry_nnfdirect_v1_3.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Secuirity Eligibility Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.secuirity_eligibility_per_market.dissect = function(buffer, offset, packet, parent, secuirity_eligibility_per_market_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.secuirity_eligibility_per_market, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.secuirity_eligibility_per_market.fields(buffer, offset, packet, parent, secuirity_eligibility_per_market_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.secuirity_eligibility_per_market.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.secuirity_eligibility_per_market.fields(buffer, offset, packet, parent, secuirity_eligibility_per_market_index)
  end
end

-- ***********************************************************************
-- Security Master Change Message: Sent as BCAST_SECURITY_MSTR_CHG

nse_nseegr_orderentry_nnfdirect_v1_3.security_master_change_message = {}

-- Size: Security Master Change Message
nse_nseegr_orderentry_nnfdirect_v1_3.security_master_change_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.token.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.instrument_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.permitted_to_trade.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.issued_capital.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.freeze_percent.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.credit_rating.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  6 * nse_nseegr_orderentry_nnfdirect_v1_3.secuirity_eligibility_per_market.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.surv_ind.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.issue_start_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.interest_payment_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.issue_maturity_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.name.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.listing_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.expulsion_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.re_admission_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.record_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.expiry_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_start_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_end_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicators.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_start_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_end_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.purpose.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.local_update_date_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.delete_flag.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.remark.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.face_value.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.isin_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size

-- Display: Security Master Change Message
nse_nseegr_orderentry_nnfdirect_v1_3.security_master_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Master Change Message
nse_nseegr_orderentry_nnfdirect_v1_3.security_master_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Token: LONG
  index, token = nse_nseegr_orderentry_nnfdirect_v1_3.token.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Instrument Type: SHORT
  index, instrument_type = nse_nseegr_orderentry_nnfdirect_v1_3.instrument_type.dissect(buffer, index, packet, parent)

  -- Permitted To Trade: SHORT
  index, permitted_to_trade = nse_nseegr_orderentry_nnfdirect_v1_3.permitted_to_trade.dissect(buffer, index, packet, parent)

  -- Issued Capital: DOUBLE
  index, issued_capital = nse_nseegr_orderentry_nnfdirect_v1_3.issued_capital.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.dissect(buffer, index, packet, parent)

  -- Freeze Percent: SHORT
  index, freeze_percent = nse_nseegr_orderentry_nnfdirect_v1_3.freeze_percent.dissect(buffer, index, packet, parent)

  -- Credit Rating: CHAR
  index, credit_rating = nse_nseegr_orderentry_nnfdirect_v1_3.credit_rating.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Array Of: Secuirity Eligibility Per Market
  for secuirity_eligibility_per_market_index = 1, 6 do
    index, secuirity_eligibility_per_market = nse_nseegr_orderentry_nnfdirect_v1_3.secuirity_eligibility_per_market.dissect(buffer, index, packet, parent, secuirity_eligibility_per_market_index)
  end

  -- Surv Ind: SHORT
  index, surv_ind = nse_nseegr_orderentry_nnfdirect_v1_3.surv_ind.dissect(buffer, index, packet, parent)

  -- Issue Start Date: LONG
  index, issue_start_date = nse_nseegr_orderentry_nnfdirect_v1_3.issue_start_date.dissect(buffer, index, packet, parent)

  -- Interest Payment Date: LONG
  index, interest_payment_date = nse_nseegr_orderentry_nnfdirect_v1_3.interest_payment_date.dissect(buffer, index, packet, parent)

  -- Issue Maturity Date: LONG
  index, issue_maturity_date = nse_nseegr_orderentry_nnfdirect_v1_3.issue_maturity_date.dissect(buffer, index, packet, parent)

  -- Board Lot Quantity: LONG
  index, board_lot_quantity = nse_nseegr_orderentry_nnfdirect_v1_3.board_lot_quantity.dissect(buffer, index, packet, parent)

  -- Tick Size: LONG
  index, tick_size = nse_nseegr_orderentry_nnfdirect_v1_3.tick_size.dissect(buffer, index, packet, parent)

  -- Name: CHAR
  index, name = nse_nseegr_orderentry_nnfdirect_v1_3.name.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.size
  end

  -- Listing Date: LONG
  index, listing_date = nse_nseegr_orderentry_nnfdirect_v1_3.listing_date.dissect(buffer, index, packet, parent)

  -- Expulsion Date: LONG
  index, expulsion_date = nse_nseegr_orderentry_nnfdirect_v1_3.expulsion_date.dissect(buffer, index, packet, parent)

  -- Re Admission Date: LONG
  index, re_admission_date = nse_nseegr_orderentry_nnfdirect_v1_3.re_admission_date.dissect(buffer, index, packet, parent)

  -- Record Date: LONG
  index, record_date = nse_nseegr_orderentry_nnfdirect_v1_3.record_date.dissect(buffer, index, packet, parent)

  -- Expiry Date: LONG
  index, expiry_date = nse_nseegr_orderentry_nnfdirect_v1_3.expiry_date.dissect(buffer, index, packet, parent)

  -- No Delivery Start Date: LONG
  index, no_delivery_start_date = nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_start_date.dissect(buffer, index, packet, parent)

  -- No Delivery End Date: LONG
  index, no_delivery_end_date = nse_nseegr_orderentry_nnfdirect_v1_3.no_delivery_end_date.dissect(buffer, index, packet, parent)

  -- Eligiblity Indicators: Struct of 2 fields
  index, eligiblity_indicators = nse_nseegr_orderentry_nnfdirect_v1_3.eligiblity_indicators.dissect(buffer, index, packet, parent)

  -- Book Closure Start Date: LONG
  index, book_closure_start_date = nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_start_date.dissect(buffer, index, packet, parent)

  -- Book Closure End Date: LONG
  index, book_closure_end_date = nse_nseegr_orderentry_nnfdirect_v1_3.book_closure_end_date.dissect(buffer, index, packet, parent)

  -- Purpose: Struct of 2 fields
  index, purpose = nse_nseegr_orderentry_nnfdirect_v1_3.purpose.dissect(buffer, index, packet, parent)

  -- Local Update Date Time: LONG
  index, local_update_date_time = nse_nseegr_orderentry_nnfdirect_v1_3.local_update_date_time.dissect(buffer, index, packet, parent)

  -- Delete Flag: CHAR
  index, delete_flag = nse_nseegr_orderentry_nnfdirect_v1_3.delete_flag.dissect(buffer, index, packet, parent)

  -- Remark: CHAR
  index, remark = nse_nseegr_orderentry_nnfdirect_v1_3.remark.dissect(buffer, index, packet, parent)

  -- Face Value: LONG
  index, face_value = nse_nseegr_orderentry_nnfdirect_v1_3.face_value.dissect(buffer, index, packet, parent)

  -- Isin Number: CHAR
  index, isin_number = nse_nseegr_orderentry_nnfdirect_v1_3.isin_number.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.size
  end

  -- Second Reserved 4: CHAR
  if show.padding then
    index, second_reserved_4 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.size
  end

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size
  end

  return index
end

-- Dissect: Security Master Change Message
nse_nseegr_orderentry_nnfdirect_v1_3.security_master_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_master_change_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.security_master_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.security_master_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.security_master_change_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Security Status Per Market

nse_nseegr_orderentry_nnfdirect_v1_3.security_status_per_market = {}

-- Size: Security Status Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.security_status_per_market.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.status.size

-- Display: Security Status Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.security_status_per_market.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.security_status_per_market.fields = function(buffer, offset, packet, parent, security_status_per_market_index)
  local index = offset

  -- Implicit Security Status Per Market Index
  if security_status_per_market_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_status_per_market_index, security_status_per_market_index)
    tree.set_generated(iteration)
  end

  -- Status: SHORT
  index, status = nse_nseegr_orderentry_nnfdirect_v1_3.status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Security Status Per Market
nse_nseegr_orderentry_nnfdirect_v1_3.security_status_per_market.dissect = function(buffer, offset, packet, parent, security_status_per_market_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_status_per_market, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.security_status_per_market.fields(buffer, offset, packet, parent, security_status_per_market_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.security_status_per_market.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.security_status_per_market.fields(buffer, offset, packet, parent, security_status_per_market_index)
  end
end

-- ***********************************************************************
-- Token And Eligibility

nse_nseegr_orderentry_nnfdirect_v1_3.token_and_eligibility = {}

-- Size: Token And Eligibility
nse_nseegr_orderentry_nnfdirect_v1_3.token_and_eligibility.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.token.size + 
  6 * nse_nseegr_orderentry_nnfdirect_v1_3.security_status_per_market.size

-- Display: Token And Eligibility
nse_nseegr_orderentry_nnfdirect_v1_3.token_and_eligibility.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Token And Eligibility
nse_nseegr_orderentry_nnfdirect_v1_3.token_and_eligibility.fields = function(buffer, offset, packet, parent, token_and_eligibility_index)
  local index = offset

  -- Implicit Token And Eligibility Index
  if token_and_eligibility_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.token_and_eligibility_index, token_and_eligibility_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nse_nseegr_orderentry_nnfdirect_v1_3.token.dissect(buffer, index, packet, parent)

  -- Array Of: Security Status Per Market
  for security_status_per_market_index = 1, 6 do
    index, security_status_per_market = nse_nseegr_orderentry_nnfdirect_v1_3.security_status_per_market.dissect(buffer, index, packet, parent, security_status_per_market_index)
  end

  return index
end

-- Dissect: Token And Eligibility
nse_nseegr_orderentry_nnfdirect_v1_3.token_and_eligibility.dissect = function(buffer, offset, packet, parent, token_and_eligibility_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.token_and_eligibility, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.token_and_eligibility.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.token_and_eligibility.fields(buffer, offset, packet, parent, token_and_eligibility_index)
  end
end

-- ***********************************************************************
-- Security Status Change Message: Sent as BCAST_SECURITY_STATUS_CHG, BCAST_SECURITY_STATUS_CHG_PREO

nse_nseegr_orderentry_nnfdirect_v1_3.security_status_change_message = {}

-- Size: Security Status Change Message
nse_nseegr_orderentry_nnfdirect_v1_3.security_status_change_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.size + 
  25 * nse_nseegr_orderentry_nnfdirect_v1_3.token_and_eligibility.size

-- Display: Security Status Change Message
nse_nseegr_orderentry_nnfdirect_v1_3.security_status_change_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Security Status Change Message
nse_nseegr_orderentry_nnfdirect_v1_3.security_status_change_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Token And Eligibility
  for token_and_eligibility_index = 1, 25 do
    index, token_and_eligibility = nse_nseegr_orderentry_nnfdirect_v1_3.token_and_eligibility.dissect(buffer, index, packet, parent, token_and_eligibility_index)
  end

  return index
end

-- Dissect: Security Status Change Message
nse_nseegr_orderentry_nnfdirect_v1_3.security_status_change_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.security_status_change_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.security_status_change_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.security_status_change_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.security_status_change_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Password Reset Out Message: Sent as RESET_PASSWORD_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_out_message = {}

-- Size: Password Reset Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_out_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.size

-- Display: Password Reset Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Password Reset Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.size
  end

  return index
end

-- Dissect: Password Reset Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.password_reset_out_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_out_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Limit Update Out Message: Sent as DEALER_LIMIT_UPDATE_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_out_message = {}

-- Size: Order Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_out_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size

-- Display: Order Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Order Qty Limit: DOUBLE
  index, order_qty_limit = nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.dissect(buffer, index, packet, parent)

  -- Order Val Limit: DOUBLE
  index, order_val_limit = nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size
  end

  return index
end

-- Dissect: Order Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_limit_update_out_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_out_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- St Order Flags: Flags packed into 2 bytes

nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags = {}

-- Size: St Order Flags
nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.size = 2

-- Parse: St Order Flags
nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.parse = TvbRange.uint

-- Display: St Order Flags
nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Stpc flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Stpc"
  end
  -- Is Preopen flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Preopen"
  end
  -- Is Frozen flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Frozen"
  end
  -- Is Modified flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Modified"
  end
  -- Is Traded flag set?
  if bit.band(value, 0x0040) ~= 0 then
    flags[#flags + 1] = "Traded"
  end
  -- Is Ioc flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Ioc"
  end
  -- Is Day flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Day"
  end
  -- Is On Stop flag set?
  if bit.band(value, 0x2000) ~= 0 then
    flags[#flags + 1] = "On Stop"
  end
  -- Is Mkt flag set?
  if bit.band(value, 0x4000) ~= 0 then
    flags[#flags + 1] = "Mkt"
  end
  -- Is Ato flag set?
  if bit.band(value, 0x8000) ~= 0 then
    flags[#flags + 1] = "Ato"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: St Order Flags
nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.bits = function(range, value, packet, parent)

  -- Order Flags Reserved One: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_one, range, value)

  -- Stpc: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.stpc, range, value)

  -- Order Flags Reserved Three: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_three, range, value)

  -- Preopen: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.preopen, range, value)

  -- Frozen: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.frozen, range, value)

  -- Modified: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.modified, range, value)

  -- Traded: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.traded, range, value)

  -- Order Flags Reserved Eight: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_eight, range, value)

  -- Order Flags Reserved Nine: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_nine, range, value)

  -- Order Flags Reserved Ten: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_ten, range, value)

  -- Ioc: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.ioc, range, value)

  -- Order Flags Reserved Twelve: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_flags_reserved_twelve, range, value)

  -- Day: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.day, range, value)

  -- On Stop: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.on_stop, range, value)

  -- Mkt: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.mkt, range, value)

  -- Ato: 1 Bit
  tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.ato, range, value)
end

-- Dissect: St Order Flags
nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.dissect = function(buffer, offset, packet, parent)
  local size = nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.size
  local range = buffer(offset, size)
  local value = nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.parse(range)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.st_order_flags, range, display)

  if show.structs then
    nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Order Entry Short Message: Sent as BOARD_LOT_OUT, ORDER_CANCEL_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_short_message = {}

-- Size: Order Entry Short Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_short_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.suspended.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.order_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.account_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.book_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.volume.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.settlor.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.size

-- Display: Order Entry Short Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry Short Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Type: CHAR
  index, participant_type = nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Competitor Period: SHORT
  index, competitor_period = nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.dissect(buffer, index, packet, parent)

  -- Mod Cxl By: CHAR
  index, mod_cxl_by = nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.dissect(buffer, index, packet, parent)

  -- Filler 9: CHAR
  if show.padding then
    index, filler_9 = nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.size
  end

  -- Reason Code: SHORT
  index, reason_code = nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.size
  end

  -- Sec Info: Struct of 2 fields
  index, sec_info = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nse_nseegr_orderentry_nnfdirect_v1_3.suspended.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nse_nseegr_orderentry_nnfdirect_v1_3.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nse_nseegr_orderentry_nnfdirect_v1_3.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nse_nseegr_orderentry_nnfdirect_v1_3.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining: LONG
  index, total_vol_remaining = nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nse_nseegr_orderentry_nnfdirect_v1_3.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nseegr_orderentry_nnfdirect_v1_3.price.dissect(buffer, index, packet, parent)

  -- Trigger Price: LONG
  index, trigger_price = nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.dissect(buffer, index, packet, parent)

  -- Good Till Date: LONG
  index, good_till_date = nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.dissect(buffer, index, packet, parent)

  -- Min Fill Aon: LONG
  index, min_fill_aon = nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Oe Remarks: CHAR
  index, oe_remarks = nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nse_nseegr_orderentry_nnfdirect_v1_3.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.dissect(buffer, index, packet, parent)

  -- Exec Time Stamp: DOUBLE
  index, exec_time_stamp = nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.dissect(buffer, index, packet, parent)

  -- Second Reserved 4: CHAR
  if show.padding then
    index, second_reserved_4 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.size
  end

  return index
end

-- Dissect: Order Entry Short Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_entry_short_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Entry Out Message: Sent as PRICE_CONFIRMATION, ORDER_MOD_REJECT, QUICK_CANCEL_OUT,
-- ORDER_CANCEL_REJECT, and others

nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message = {}

-- Size: Order Entry Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.suspended.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.order_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.account_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.book_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.volume.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.settlor.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.pan.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.size

-- Display: Order Entry Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Type: CHAR
  index, participant_type = nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Competitor Period: SHORT
  index, competitor_period = nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.dissect(buffer, index, packet, parent)

  -- Mod Cxl By: CHAR
  index, mod_cxl_by = nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.dissect(buffer, index, packet, parent)

  -- Filler 9: CHAR
  if show.padding then
    index, filler_9 = nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.size
  end

  -- Reason Code: SHORT
  index, reason_code = nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.size
  end

  -- Sec Info: Struct of 2 fields
  index, sec_info = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nse_nseegr_orderentry_nnfdirect_v1_3.suspended.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nse_nseegr_orderentry_nnfdirect_v1_3.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nse_nseegr_orderentry_nnfdirect_v1_3.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nse_nseegr_orderentry_nnfdirect_v1_3.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining: LONG
  index, total_vol_remaining = nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nse_nseegr_orderentry_nnfdirect_v1_3.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nseegr_orderentry_nnfdirect_v1_3.price.dissect(buffer, index, packet, parent)

  -- Trigger Price: LONG
  index, trigger_price = nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.dissect(buffer, index, packet, parent)

  -- Good Till Date: LONG
  index, good_till_date = nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.dissect(buffer, index, packet, parent)

  -- Min Fill Aon: LONG
  index, min_fill_aon = nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Oe Remarks: CHAR
  index, oe_remarks = nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nse_nseegr_orderentry_nnfdirect_v1_3.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.dissect(buffer, index, packet, parent)

  -- Exec Time Stamp: DOUBLE
  index, exec_time_stamp = nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.dissect(buffer, index, packet, parent)

  -- Second Reserved 4: CHAR
  if show.padding then
    index, second_reserved_4 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.size
  end

  -- Pan: CHAR
  index, pan = nse_nseegr_orderentry_nnfdirect_v1_3.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.size
  end

  return index
end

-- Dissect: Order Entry Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_entry_out_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Confirmation Message: Sent as ON_STOP_NOTIFICATION, TRADE_CONFIRMATION,
-- TRADE_CANCEL_CONFIRM, TRADE_CANCEL_REJECT, and others

nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message = {}

-- Size: Trade Confirmation Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.response_order_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_num.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.account_num.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.original_vol.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.remaining_vol.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.gtd.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.vol_filled_today.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.activity_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.activity_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.op_order_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.book_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.pan.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.size

-- Display: Trade Confirmation Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Confirmation Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Response Order Number: DOUBLE
  index, response_order_number = nse_nseegr_orderentry_nnfdirect_v1_3.response_order_number.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Trader Num: LONG
  index, trader_num = nse_nseegr_orderentry_nnfdirect_v1_3.trader_num.dissect(buffer, index, packet, parent)

  -- Account Num: CHAR
  index, account_num = nse_nseegr_orderentry_nnfdirect_v1_3.account_num.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Original Vol: LONG
  index, original_vol = nse_nseegr_orderentry_nnfdirect_v1_3.original_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Remaining Vol: LONG
  index, remaining_vol = nse_nseegr_orderentry_nnfdirect_v1_3.remaining_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nseegr_orderentry_nnfdirect_v1_3.price.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.dissect(buffer, index, packet, parent)

  -- Gtd: LONG
  index, gtd = nse_nseegr_orderentry_nnfdirect_v1_3.gtd.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.dissect(buffer, index, packet, parent)

  -- Vol Filled Today: LONG
  index, vol_filled_today = nse_nseegr_orderentry_nnfdirect_v1_3.vol_filled_today.dissect(buffer, index, packet, parent)

  -- Activity Type: CHAR
  index, activity_type = nse_nseegr_orderentry_nnfdirect_v1_3.activity_type.dissect(buffer, index, packet, parent)

  -- Activity Time: LONG
  index, activity_time = nse_nseegr_orderentry_nnfdirect_v1_3.activity_time.dissect(buffer, index, packet, parent)

  -- Op Order Number: DOUBLE
  index, op_order_number = nse_nseegr_orderentry_nnfdirect_v1_3.op_order_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.dissect(buffer, index, packet, parent)

  -- Sec Info: Struct of 2 fields
  index, sec_info = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Second Reserved 1: CHAR
  if show.padding then
    index, second_reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_1.size
  end

  -- Book Type: SHORT
  index, book_type = nse_nseegr_orderentry_nnfdirect_v1_3.book_type.dissect(buffer, index, packet, parent)

  -- New Volume: LONG
  index, new_volume = nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.dissect(buffer, index, packet, parent)

  -- Pan: CHAR
  index, pan = nse_nseegr_orderentry_nnfdirect_v1_3.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.size
  end

  return index
end

-- Dissect: Trade Confirmation Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trade_confirmation_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Control Message To Trader Message: Sent as CTRL_MSG_TO_TRADER

nse_nseegr_orderentry_nnfdirect_v1_3.control_message_to_trader_message = {}

-- Size: Control Message To Trader Message
nse_nseegr_orderentry_nnfdirect_v1_3.control_message_to_trader_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.action_code.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.msg_length.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.msg.size

-- Display: Control Message To Trader Message
nse_nseegr_orderentry_nnfdirect_v1_3.control_message_to_trader_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Control Message To Trader Message
nse_nseegr_orderentry_nnfdirect_v1_3.control_message_to_trader_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Trader Id: LONG
  index, trader_id = nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.dissect(buffer, index, packet, parent)

  -- Action Code: CHAR
  index, action_code = nse_nseegr_orderentry_nnfdirect_v1_3.action_code.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Msg Length: SHORT
  index, msg_length = nse_nseegr_orderentry_nnfdirect_v1_3.msg_length.dissect(buffer, index, packet, parent)

  -- Msg: CHAR
  index, msg = nse_nseegr_orderentry_nnfdirect_v1_3.msg.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Control Message To Trader Message
nse_nseegr_orderentry_nnfdirect_v1_3.control_message_to_trader_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.control_message_to_trader_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.control_message_to_trader_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.control_message_to_trader_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.control_message_to_trader_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Gateway Router Response Message: Sent as GR_RESPONSE

nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_response_message = {}

-- Size: Gateway Router Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_response_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.box_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.filler.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.ip_address.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.port.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.session_key.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_key.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_iv.size

-- Display: Gateway Router Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gateway Router Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nseegr_orderentry_nnfdirect_v1_3.box_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nse_nseegr_orderentry_nnfdirect_v1_3.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.filler.size
  end

  -- Ip Address: CHAR
  index, ip_address = nse_nseegr_orderentry_nnfdirect_v1_3.ip_address.dissect(buffer, index, packet, parent)

  -- Port: LONG
  index, port = nse_nseegr_orderentry_nnfdirect_v1_3.port.dissect(buffer, index, packet, parent)

  -- Session Key: CHAR
  index, session_key = nse_nseegr_orderentry_nnfdirect_v1_3.session_key.dissect(buffer, index, packet, parent)

  -- Cryptographic Key: CHAR
  index, cryptographic_key = nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_key.dissect(buffer, index, packet, parent)

  -- Cryptographic Iv: CHAR
  index, cryptographic_iv = nse_nseegr_orderentry_nnfdirect_v1_3.cryptographic_iv.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Gateway Router Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.gateway_router_response_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Box Sign On Response Message: Sent as BOX_SIGN_ON_REQUEST_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_response_message = {}

-- Size: Box Sign On Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_response_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.box_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10.size

-- Display: Box Sign On Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Box Sign On Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nseegr_orderentry_nnfdirect_v1_3.box_id.dissect(buffer, index, packet, parent)

  -- Reserved 10: CHAR
  if show.padding then
    index, reserved_10 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_10.size
  end

  return index
end

-- Dissect: Box Sign On Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.box_sign_on_response_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Secure Box Registration Request Message: Sent as SECURE_BOX_REGISTRATION_REQUE

nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_request_message = {}

-- Size: Secure Box Registration Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_request_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.box_id.size

-- Display: Secure Box Registration Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Secure Box Registration Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nseegr_orderentry_nnfdirect_v1_3.box_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Secure Box Registration Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.secure_box_registration_request_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Error Response Message: Sent as ERROR_RESPONSE_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.error_response_message = {}

-- Size: Error Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.error_response_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.error_message.size

-- Display: Error Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.error_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Error Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.error_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Error Message: CHAR
  index, error_message = nse_nseegr_orderentry_nnfdirect_v1_3.error_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Error Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.error_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.error_response_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.error_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.error_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.error_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel On Logout Status Response Message: Sent as COL_USER_STATUS_CHANGE _OUT

nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_response_message = {}

-- Size: Cancel On Logout Status Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_response_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size

-- Display: Cancel On Logout Status Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel On Logout Status Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Colo User Bit: CHAR
  index, colo_user_bit = nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  return index
end

-- Dissect: Cancel On Logout Status Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.cancel_on_logout_status_response_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Branch Limit: BRANCH_LIMIT

nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit = {}

-- Size: Branch Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.size

-- Display: Branch Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Branch Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Branch Buy Value Limit: DOUBLE
  index, branch_buy_value_limit = nse_nseegr_orderentry_nnfdirect_v1_3.branch_buy_value_limit.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size
  end

  -- Branch Sell Value Limit: DOUBLE
  index, branch_sell_value_limit = nse_nseegr_orderentry_nnfdirect_v1_3.branch_sell_value_limit.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.size
  end

  return index
end

-- Dissect: Branch Limit
nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_limit, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Branch Order Value Limit Update Out Message: Sent as BRANCH_ORDER_LIMIT_UPDATE_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_out_message = {}

-- Size: Branch Order Value Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_out_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.size

-- Display: Branch Order Value Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_out_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Branch Order Value Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_out_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 25: CHAR
  if show.padding then
    index, reserved_25 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.size
  end

  -- Branch: SHORT
  index, branch = nse_nseegr_orderentry_nnfdirect_v1_3.branch.dissect(buffer, index, packet, parent)

  -- Branch Limit: Struct of 4 fields
  index, branch_limit = nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Branch Order Value Limit Update Out Message
nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_out_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_order_value_limit_update_out_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_out_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_out_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_out_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Inquirydata

nse_nseegr_orderentry_nnfdirect_v1_3.inquirydata = {}

-- Size: Inquirydata
nse_nseegr_orderentry_nnfdirect_v1_3.inquirydata.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.token.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.initiator_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.total_buy.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.total_sell.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.auction_quantity.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.settlement_period.size

-- Display: Inquirydata
nse_nseegr_orderentry_nnfdirect_v1_3.inquirydata.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Inquirydata
nse_nseegr_orderentry_nnfdirect_v1_3.inquirydata.fields = function(buffer, offset, packet, parent, inquirydata_index)
  local index = offset

  -- Implicit Inquirydata Index
  if inquirydata_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inquirydata_index, inquirydata_index)
    tree.set_generated(iteration)
  end

  -- Token: LONG
  index, token = nse_nseegr_orderentry_nnfdirect_v1_3.token.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.dissect(buffer, index, packet, parent)

  -- Auction Status: SHORT
  index, auction_status = nse_nseegr_orderentry_nnfdirect_v1_3.auction_status.dissect(buffer, index, packet, parent)

  -- Initiator Type: SHORT
  index, initiator_type = nse_nseegr_orderentry_nnfdirect_v1_3.initiator_type.dissect(buffer, index, packet, parent)

  -- Total Buy: LONG
  index, total_buy = nse_nseegr_orderentry_nnfdirect_v1_3.total_buy.dissect(buffer, index, packet, parent)

  -- Best Buy Price: LONG
  index, best_buy_price = nse_nseegr_orderentry_nnfdirect_v1_3.best_buy_price.dissect(buffer, index, packet, parent)

  -- Total Sell: LONG
  index, total_sell = nse_nseegr_orderentry_nnfdirect_v1_3.total_sell.dissect(buffer, index, packet, parent)

  -- Best Sell Price: LONG
  index, best_sell_price = nse_nseegr_orderentry_nnfdirect_v1_3.best_sell_price.dissect(buffer, index, packet, parent)

  -- Auctioin Price: LONG
  index, auctioin_price = nse_nseegr_orderentry_nnfdirect_v1_3.auctioin_price.dissect(buffer, index, packet, parent)

  -- Auction Quantity: LONG
  index, auction_quantity = nse_nseegr_orderentry_nnfdirect_v1_3.auction_quantity.dissect(buffer, index, packet, parent)

  -- Settlement Period: SHORT
  index, settlement_period = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_period.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Inquirydata
nse_nseegr_orderentry_nnfdirect_v1_3.inquirydata.dissect = function(buffer, offset, packet, parent, inquirydata_index)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.inquirydata, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.inquirydata.fields(buffer, offset, packet, parent, inquirydata_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.inquirydata.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.inquirydata.fields(buffer, offset, packet, parent, inquirydata_index)
  end
end

-- ***********************************************************************
-- Auction Inquiry Response Message: Sent as AUCTION_INQUIRY_OUT

nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_response_message = {}

-- Size: Auction Inquiry Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_response_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.size + 
  5 * nse_nseegr_orderentry_nnfdirect_v1_3.inquirydata.size

-- Display: Auction Inquiry Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Inquiry Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Number Of Records: SHORT
  index, number_of_records = nse_nseegr_orderentry_nnfdirect_v1_3.number_of_records.dissect(buffer, index, packet, parent)

  -- Array Of: Inquirydata
  for inquirydata_index = 1, 5 do
    index, inquirydata = nse_nseegr_orderentry_nnfdirect_v1_3.inquirydata.dissect(buffer, index, packet, parent, inquirydata_index)
  end

  return index
end

-- Dissect: Auction Inquiry Response Message
nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_inquiry_response_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_response_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Message Payload: Branch

nse_nseegr_orderentry_nnfdirect_v1_3.server_message_payload = {}

-- Dispatch: Server Message Payload
nse_nseegr_orderentry_nnfdirect_v1_3.server_message_payload.dispatch = {
  [18017] = nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_response_message.dissect,
  [5717] = nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_out_message.dissect,
  [5791] = nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_response_message.dissect,
  [2302] = nse_nseegr_orderentry_nnfdirect_v1_3.error_response_message.dissect,
  [23008] = nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_request_message.dissect,
  [23001] = nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_response_message.dissect,
  [2401] = nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_response_message.dissect,
  [5295] = nse_nseegr_orderentry_nnfdirect_v1_3.control_message_to_trader_message.dissect,
  [2212] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.dissect,
  [2222] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.dissect,
  [2282] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.dissect,
  [2286] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.dissect,
  [2287] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_confirmation_message.dissect,
  [2012] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect,
  [2042] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect,
  [2061] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect,
  [2072] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect,
  [2073] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect,
  [2074] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect,
  [2075] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect,
  [2170] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect,
  [2231] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect,
  [9002] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_out_message.dissect,
  [2001] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_short_message.dissect,
  [2071] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_short_message.dissect,
  [5722] = nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_out_message.dissect,
  [5739] = nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_out_message.dissect,
  [18130] = nse_nseegr_orderentry_nnfdirect_v1_3.security_status_change_message.dissect,
  [18707] = nse_nseegr_orderentry_nnfdirect_v1_3.security_status_change_message.dissect,
  [18720] = nse_nseegr_orderentry_nnfdirect_v1_3.security_master_change_message.dissect,
  [5724] = nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_out_message.dissect,
  [2301] = nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_response_message.dissect,
  [1601] = nse_nseegr_orderentry_nnfdirect_v1_3.system_information_message.dissect,
  [7321] = nse_nseegr_orderentry_nnfdirect_v1_3.system_information_message.dissect,
  [2223] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_out_message.dissect,
  [5441] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_out_message.dissect,
  [7307] = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_header_message.dissect,
  [7308] = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_trailer_message.dissect,
  [5575] = nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_approval_rejection_message.dissect,
  [5579] = nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_approval_rejection_message.dissect,
  [5425] = nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_requested_response_message.dissect,
  [5720] = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_out_message.dissect,
  [5793] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_response_message.dissect,
  [2321] = nse_nseegr_orderentry_nnfdirect_v1_3.sign_off_confirmation_message.dissect,
  [7011] = nse_nseegr_orderentry_nnfdirect_v1_3.header_record_message.dissect,
  [7021] = nse_nseegr_orderentry_nnfdirect_v1_3.message_record_message.dissect,
  [7031] = nse_nseegr_orderentry_nnfdirect_v1_3.trailer_record_message.dissect,
  [23009] = nse_nseegr_orderentry_nnfdirect_v1_3.secure_box_registration_response_message.dissect,
  [7304] = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_data_message.dissect,
}

-- Dissect: Server Message Payload
nse_nseegr_orderentry_nnfdirect_v1_3.server_message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nse_nseegr_orderentry_nnfdirect_v1_3.server_message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: MESSAGE_HEADER

nse_nseegr_orderentry_nnfdirect_v1_3.message_header = {}

-- Size: Message Header
nse_nseegr_orderentry_nnfdirect_v1_3.message_header.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.log_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.alpha_char.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.error_code.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.header_timestamp.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_2.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.message_length.size

-- Display: Message Header
nse_nseegr_orderentry_nnfdirect_v1_3.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nse_nseegr_orderentry_nnfdirect_v1_3.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Transaction Code: SHORT
  index, transaction_code = nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.dissect(buffer, index, packet, parent)

  -- Log Time: LONG
  index, log_time = nse_nseegr_orderentry_nnfdirect_v1_3.log_time.dissect(buffer, index, packet, parent)

  -- Alpha Char: CHAR
  index, alpha_char = nse_nseegr_orderentry_nnfdirect_v1_3.alpha_char.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.dissect(buffer, index, packet, parent)

  -- Error Code: SHORT
  index, error_code = nse_nseegr_orderentry_nnfdirect_v1_3.error_code.dissect(buffer, index, packet, parent)

  -- Header Timestamp: LONG LONG
  index, header_timestamp = nse_nseegr_orderentry_nnfdirect_v1_3.header_timestamp.dissect(buffer, index, packet, parent)

  -- Time Stamp 1: CHAR
  index, time_stamp_1 = nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_1.dissect(buffer, index, packet, parent)

  -- Time Stamp 2: CHAR
  index, time_stamp_2 = nse_nseegr_orderentry_nnfdirect_v1_3.time_stamp_2.dissect(buffer, index, packet, parent)

  -- Message Length: SHORT
  index, message_length = nse_nseegr_orderentry_nnfdirect_v1_3.message_length.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nse_nseegr_orderentry_nnfdirect_v1_3.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.message_header, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Message Data: The message data the exchange sends, a Message Header first, as every
-- interactive message has; on an encrypting connection, what is encrypted

nse_nseegr_orderentry_nnfdirect_v1_3.server_message_data = {}

-- Calculate size of: Server Message Data
nse_nseegr_orderentry_nnfdirect_v1_3.server_message_data.size = function(buffer, offset)
  local index = 0

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.message_header.size

  -- Calculate runtime size of Server Message Payload field
  local server_message_payload_offset = offset + index
  local server_message_payload_type = buffer(server_message_payload_offset - 40, 2):int()
  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.server_message_payload.size(buffer, server_message_payload_offset, server_message_payload_type)

  return index
end

-- Display: Server Message Data
nse_nseegr_orderentry_nnfdirect_v1_3.server_message_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Message Data
nse_nseegr_orderentry_nnfdirect_v1_3.server_message_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 9 fields
  index, message_header = nse_nseegr_orderentry_nnfdirect_v1_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Server Message Payload: Runtime Type with 31 branches
  index = nse_nseegr_orderentry_nnfdirect_v1_3.server_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Server Message Data
nse_nseegr_orderentry_nnfdirect_v1_3.server_message_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.server_message_data, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.server_message_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.server_message_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.server_message_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Session Packet: Every packet the exchange sends after its registration response

nse_nseegr_orderentry_nnfdirect_v1_3.server_session_packet = {}

-- Calculate size of: Server Session Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_session_packet.size = function(buffer, offset)
  local index = 0

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.checksum.size

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.server_message_data.size(buffer, offset + index)

  return index
end

-- Display: Server Session Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_session_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Session Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_session_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Checksum: 16 Byte
  index, checksum = nse_nseegr_orderentry_nnfdirect_v1_3.checksum.dissect(buffer, index, packet, parent)

  -- Server Message Data: Struct of 2 fields
  index, server_message_data = nse_nseegr_orderentry_nnfdirect_v1_3.server_message_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Session Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_session_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.server_session_packet, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.server_session_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.server_session_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.server_session_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Registration Packet: Secure Box Registration Response, the exchange's first packet on the
-- connection, never encrypted

nse_nseegr_orderentry_nnfdirect_v1_3.server_registration_packet = {}

-- Calculate size of: Server Registration Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_registration_packet.size = function(buffer, offset)
  local index = 0

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.size

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.message_header.size

  -- Calculate runtime size of Server Message Payload field
  local server_message_payload_offset = offset + index
  local server_message_payload_type = buffer(server_message_payload_offset - 40, 2):int()
  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.server_message_payload.size(buffer, server_message_payload_offset, server_message_payload_type)

  return index
end

-- Display: Server Registration Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_registration_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Registration Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_registration_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Registration Checksum: 16 Byte
  index, registration_checksum = nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 9 fields
  index, message_header = nse_nseegr_orderentry_nnfdirect_v1_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Server Message Payload: Runtime Type with 31 branches
  index = nse_nseegr_orderentry_nnfdirect_v1_3.server_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Server Registration Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_registration_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.server_registration_packet, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.server_registration_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.server_registration_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.server_registration_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Packet Body: Branch

nse_nseegr_orderentry_nnfdirect_v1_3.server_packet_body = {}

-- Dispatch: Server Packet Body
nse_nseegr_orderentry_nnfdirect_v1_3.server_packet_body.dispatch = {
  [23009] = nse_nseegr_orderentry_nnfdirect_v1_3.server_registration_packet.dissect,
}

-- Dissect: Server Packet Body
nse_nseegr_orderentry_nnfdirect_v1_3.server_packet_body.dissect = function(buffer, offset, packet, parent)
  local transaction_code = buffer(offset + 16, 2):int()
  local dissect = nse_nseegr_orderentry_nnfdirect_v1_3.server_packet_body.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Server Session Packet
  return nse_nseegr_orderentry_nnfdirect_v1_3.server_session_packet.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Packet Header: Packet Length and Sequence number, the first six bytes of the direct interface's
-- twenty two byte packet header; its last sixteen open each packet body branch

nse_nseegr_orderentry_nnfdirect_v1_3.packet_header = {}

-- Size: Packet Header
nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.packet_length.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.packet_sequence_number.size

-- Display: Packet Header
nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nse_nseegr_orderentry_nnfdirect_v1_3.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Sequence Number: 4 Byte Unsigned Fixed Width Integer
  index, packet_sequence_number = nse_nseegr_orderentry_nnfdirect_v1_3.packet_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Packet Header
nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.packet_header, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Direct Packet: One framed interactive message sent by the exchange

nse_nseegr_orderentry_nnfdirect_v1_3.server_direct_packet = {}

-- Display: Server Direct Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_direct_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Direct Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_direct_packet.fields = function(buffer, offset, packet, parent, size_of_server_direct_packet)
  local index = offset

  -- Packet Header: Struct of 2 fields
  index, packet_header = nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.dissect(buffer, index, packet, parent)

  -- Server Packet Body: Runtime Type with 2 branches
  index = nse_nseegr_orderentry_nnfdirect_v1_3.server_packet_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Direct Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_direct_packet.dissect = function(buffer, offset, packet, parent, size_of_server_direct_packet)
  local index = offset + size_of_server_direct_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.server_direct_packet, buffer(offset, 0))
    local decoded, failure = pcall(nse_nseegr_orderentry_nnfdirect_v1_3.server_direct_packet.fields, bounded, offset, packet, parent, size_of_server_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.undecoded, "Server Direct Packet does not decode within its "..size_of_server_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Direct Packet reads "..(failure - offset).." of its "..size_of_server_direct_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_direct_packet)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.server_direct_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nse_nseegr_orderentry_nnfdirect_v1_3.server_direct_packet.fields, bounded, offset, packet, parent, size_of_server_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.undecoded, "Server Direct Packet does not decode within its "..size_of_server_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Direct Packet reads "..(failure - offset).." of its "..size_of_server_direct_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Direct Packet
local server_direct_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: Nnf direct interface Tcp block of one or more packets sent by the exchange

nse_nseegr_orderentry_nnfdirect_v1_3.server_packet = {}

-- Verify required size of Tcp packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.size + 16 + nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.size
end

-- Dissect Server Packet
nse_nseegr_orderentry_nnfdirect_v1_3.server_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Server Direct Packet
  local end_of_payload = buffer:len()

  -- Server Direct Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_direct_packet = server_direct_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_direct_packet < 6 then
      parent:add_proto_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.packet_length_too_small, "Server Direct Packet of "..size_of_server_direct_packet.." bytes ends inside its Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_direct_packet):tvb()
      index = nse_nseegr_orderentry_nnfdirect_v1_3.server_direct_packet.dissect(frame, index, packet, parent, size_of_server_direct_packet)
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

-- ***********************************************************************
-- System Information Request Message: A trader asks the trading system for its system information

nse_nseegr_orderentry_nnfdirect_v1_3.system_information_request_message = {}

-- Display: System Information Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.system_information_request_message.display = function(packet, parent, length)
  return "System Information Request Message"
end


-- Dissect: System Information Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.system_information_request_message.dissect = function(buffer, offset, packet, parent)
  local display = nse_nseegr_orderentry_nnfdirect_v1_3.system_information_request_message.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- User Order Value Limit Update In Message: Sent as USER_ORDER_LIMIT_UPDATE_IN

nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_in_message = {}

-- Size: User Order Value Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_in_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.size

-- Display: User Order Value Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Order Value Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Branch: SHORT
  index, branch = nse_nseegr_orderentry_nnfdirect_v1_3.branch.dissect(buffer, index, packet, parent)

  -- Reserved 26: CHAR
  if show.padding then
    index, reserved_26 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_26.size
  end

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- User Limits: Struct of 5 fields
  index, user_limits = nse_nseegr_orderentry_nnfdirect_v1_3.user_limits.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: User Order Value Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_order_value_limit_update_in_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_in_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- User Unlock Request Message: Sent as USER_ADDR_UNLOCK_IN

nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_request_message = {}

-- Size: User Unlock Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_request_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.size

-- Display: User Unlock Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: User Unlock Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.size
  end

  return index
end

-- Dissect: User Unlock Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.user_unlock_request_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Modification Cancellation Status Request Message: Sent as TRD_MOD_CXL_STATUS_CHANGE _IN

nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_request_message = {}

-- Size: Trade Modification Cancellation Status Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_request_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.size

-- Display: Trade Modification Cancellation Status Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Modification Cancellation Status Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Trd Mod Cxl Bit: CHAR
  index, trd_mod_cxl_bit = nse_nseegr_orderentry_nnfdirect_v1_3.trd_mod_cxl_bit.dissect(buffer, index, packet, parent)

  -- Reserved 7: CHAR
  if show.padding then
    index, reserved_7 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.size
  end

  return index
end

-- Dissect: Trade Modification Cancellation Status Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trade_modification_cancellation_status_request_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Update Local Database Request Message: Sent as UPDATE_LOCALDB_IN

nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_request_message = {}

-- Size: Update Local Database Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_request_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.last_update_security_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.last_update_participant_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.request_for_open_orders.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.normal_market_status.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.odd_lot_market_status.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.spot_market_status.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.auction_market_status.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_1_market_status.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_2_market_status.size

-- Display: Update Local Database Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Update Local Database Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Last Update Security Time: LONG
  index, last_update_security_time = nse_nseegr_orderentry_nnfdirect_v1_3.last_update_security_time.dissect(buffer, index, packet, parent)

  -- Last Update Participant Time: LONG
  index, last_update_participant_time = nse_nseegr_orderentry_nnfdirect_v1_3.last_update_participant_time.dissect(buffer, index, packet, parent)

  -- Request For Open Orders: CHAR
  index, request_for_open_orders = nse_nseegr_orderentry_nnfdirect_v1_3.request_for_open_orders.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Normal Market Status: SHORT
  index, normal_market_status = nse_nseegr_orderentry_nnfdirect_v1_3.normal_market_status.dissect(buffer, index, packet, parent)

  -- Odd Lot Market Status: SHORT
  index, odd_lot_market_status = nse_nseegr_orderentry_nnfdirect_v1_3.odd_lot_market_status.dissect(buffer, index, packet, parent)

  -- Spot Market Status: SHORT
  index, spot_market_status = nse_nseegr_orderentry_nnfdirect_v1_3.spot_market_status.dissect(buffer, index, packet, parent)

  -- Auction Market Status: SHORT
  index, auction_market_status = nse_nseegr_orderentry_nnfdirect_v1_3.auction_market_status.dissect(buffer, index, packet, parent)

  -- Call Auction 1 Market Status: SHORT
  index, call_auction_1_market_status = nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_1_market_status.dissect(buffer, index, packet, parent)

  -- Call Auction 2 Market Status: SHORT
  index, call_auction_2_market_status = nse_nseegr_orderentry_nnfdirect_v1_3.call_auction_2_market_status.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Update Local Database Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.update_local_database_request_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Inquiry In Message: Sent as TRADE_CANCEL_IN, TRADE_MOD_IN

nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_in_message = {}

-- Size: Trade Inquiry In Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_in_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.market_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.buy_broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sell_broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.buy_account_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sell_account_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.buy_pan.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sell_pan.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.size

-- Display: Trade Inquiry In Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Inquiry In Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Fill Number: LONG
  index, fill_number = nse_nseegr_orderentry_nnfdirect_v1_3.fill_number.dissect(buffer, index, packet, parent)

  -- Fill Qty: LONG
  index, fill_qty = nse_nseegr_orderentry_nnfdirect_v1_3.fill_qty.dissect(buffer, index, packet, parent)

  -- Fill Price: LONG
  index, fill_price = nse_nseegr_orderentry_nnfdirect_v1_3.fill_price.dissect(buffer, index, packet, parent)

  -- Market Type: SHORT
  index, market_type = nse_nseegr_orderentry_nnfdirect_v1_3.market_type.dissect(buffer, index, packet, parent)

  -- New Volume: LONG
  index, new_volume = nse_nseegr_orderentry_nnfdirect_v1_3.new_volume.dissect(buffer, index, packet, parent)

  -- Reserved 24: CHAR
  if show.padding then
    index, reserved_24 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_24.size
  end

  -- Buy Broker Id: CHAR
  index, buy_broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.buy_broker_id.dissect(buffer, index, packet, parent)

  -- Sell Broker Id: CHAR
  index, sell_broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.sell_broker_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.dissect(buffer, index, packet, parent)

  -- Requested By: SHORT
  index, requested_by = nse_nseegr_orderentry_nnfdirect_v1_3.requested_by.dissect(buffer, index, packet, parent)

  -- Buy Account Number: CHAR
  index, buy_account_number = nse_nseegr_orderentry_nnfdirect_v1_3.buy_account_number.dissect(buffer, index, packet, parent)

  -- Sell Account Number: CHAR
  index, sell_account_number = nse_nseegr_orderentry_nnfdirect_v1_3.sell_account_number.dissect(buffer, index, packet, parent)

  -- Buy Pan: CHAR
  index, buy_pan = nse_nseegr_orderentry_nnfdirect_v1_3.buy_pan.dissect(buffer, index, packet, parent)

  -- Sell Pan: CHAR
  index, sell_pan = nse_nseegr_orderentry_nnfdirect_v1_3.sell_pan.dissect(buffer, index, packet, parent)

  -- Reserved 60: CHAR
  if show.padding then
    index, reserved_60 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_60.size
  end

  return index
end

-- Dissect: Trade Inquiry In Message
nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.trade_inquiry_in_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_in_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sign On Request In Message: Sent as SIGN_ON_REQUEST_IN, SIGN_OFF_TRADER_IN

nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_in_message = {}

-- Size: Sign On Request In Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_in_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.password.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.new_password.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.version_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.workstation_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.show_index.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.size

-- Display: Sign On Request In Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sign On Request In Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 8: CHAR
  if show.padding then
    index, reserved_8 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_8.size
  end

  -- Password: CHAR
  index, password = nse_nseegr_orderentry_nnfdirect_v1_3.password.dissect(buffer, index, packet, parent)

  -- Second Reserved 8: CHAR
  if show.padding then
    index, second_reserved_8 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_8.size
  end

  -- New Password: CHAR
  index, new_password = nse_nseegr_orderentry_nnfdirect_v1_3.new_password.dissect(buffer, index, packet, parent)

  -- Trader Name: CHAR
  index, trader_name = nse_nseegr_orderentry_nnfdirect_v1_3.trader_name.dissect(buffer, index, packet, parent)

  -- Last Password Change Date Time: LONG
  index, last_password_change_date_time = nse_nseegr_orderentry_nnfdirect_v1_3.last_password_change_date_time.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Branch Id: SHORT
  index, branch_id = nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.dissect(buffer, index, packet, parent)

  -- Version Number: LONG
  index, version_number = nse_nseegr_orderentry_nnfdirect_v1_3.version_number.dissect(buffer, index, packet, parent)

  -- Reserved 56: CHAR
  if show.padding then
    index, reserved_56 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_56.size
  end

  -- User Type: SHORT
  index, user_type = nse_nseegr_orderentry_nnfdirect_v1_3.user_type.dissect(buffer, index, packet, parent)

  -- Sequence Number: DOUBLE
  index, sequence_number = nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Workstation Number: CHAR
  index, workstation_number = nse_nseegr_orderentry_nnfdirect_v1_3.workstation_number.dissect(buffer, index, packet, parent)

  -- Broker Status: CHAR
  index, broker_status = nse_nseegr_orderentry_nnfdirect_v1_3.broker_status.dissect(buffer, index, packet, parent)

  -- Show Index: CHAR
  index, show_index = nse_nseegr_orderentry_nnfdirect_v1_3.show_index.dissect(buffer, index, packet, parent)

  -- Broker Eligibility Per Market: Struct of 9 fields
  index, broker_eligibility_per_market = nse_nseegr_orderentry_nnfdirect_v1_3.broker_eligibility_per_market.dissect(buffer, index, packet, parent)

  -- Broker Name: CHAR
  index, broker_name = nse_nseegr_orderentry_nnfdirect_v1_3.broker_name.dissect(buffer, index, packet, parent)

  -- Reserved 16: CHAR
  if show.padding then
    index, reserved_16 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_16.size
  end

  -- Second Reserved 16: CHAR
  if show.padding then
    index, second_reserved_16 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_16.size
  end

  -- Third Reserved 16: CHAR
  if show.padding then
    index, third_reserved_16 = nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.third_reserved_16.size
  end

  return index
end

-- Dissect: Sign On Request In Message
nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.sign_on_request_in_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_in_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Password Reset In Message: Sent as RESET_PASSWORD_IN

nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_in_message = {}

-- Size: Password Reset In Message
nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_in_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.size

-- Display: Password Reset In Message
nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Password Reset In Message
nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Reserved 14: CHAR
  if show.padding then
    index, reserved_14 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_14.size
  end

  return index
end

-- Dissect: Password Reset In Message
nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.password_reset_in_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_in_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Limit Update In Message: Sent as DEALER_LIMIT_UPDATE_IN

nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_in_message = {}

-- Size: Order Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_in_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size

-- Display: Order Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Order Qty Limit: DOUBLE
  index, order_qty_limit = nse_nseegr_orderentry_nnfdirect_v1_3.order_qty_limit.dissect(buffer, index, packet, parent)

  -- Order Val Limit: DOUBLE
  index, order_val_limit = nse_nseegr_orderentry_nnfdirect_v1_3.order_val_limit.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size
  end

  return index
end

-- Dissect: Order Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_limit_update_in_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_in_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Entry In Message: Sent as BOARD_LOT_IN, ORDER_MOD_IN, KILL_SWITCH_IN, ORDER_CANCEL_IN

nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message = {}

-- Size: Order Entry In Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.suspended.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.order_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.account_number.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.book_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.volume.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.settlor.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.pan.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.size

-- Display: Order Entry In Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Entry In Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Participant Type: CHAR
  index, participant_type = nse_nseegr_orderentry_nnfdirect_v1_3.participant_type.dissect(buffer, index, packet, parent)

  -- Reserved 1: CHAR
  if show.padding then
    index, reserved_1 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_1.size
  end

  -- Competitor Period: SHORT
  index, competitor_period = nse_nseegr_orderentry_nnfdirect_v1_3.competitor_period.dissect(buffer, index, packet, parent)

  -- Solicitor Period: SHORT
  index, solicitor_period = nse_nseegr_orderentry_nnfdirect_v1_3.solicitor_period.dissect(buffer, index, packet, parent)

  -- Mod Cxl By: CHAR
  index, mod_cxl_by = nse_nseegr_orderentry_nnfdirect_v1_3.mod_cxl_by.dissect(buffer, index, packet, parent)

  -- Filler 9: CHAR
  if show.padding then
    index, filler_9 = nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.filler_9.size
  end

  -- Reason Code: SHORT
  index, reason_code = nse_nseegr_orderentry_nnfdirect_v1_3.reason_code.dissect(buffer, index, packet, parent)

  -- Reserved 4: CHAR
  if show.padding then
    index, reserved_4 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_4.size
  end

  -- Sec Info: Struct of 2 fields
  index, sec_info = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Auction Number: SHORT
  index, auction_number = nse_nseegr_orderentry_nnfdirect_v1_3.auction_number.dissect(buffer, index, packet, parent)

  -- Op Broker Id: CHAR
  index, op_broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.op_broker_id.dissect(buffer, index, packet, parent)

  -- Suspended: CHAR
  index, suspended = nse_nseegr_orderentry_nnfdirect_v1_3.suspended.dissect(buffer, index, packet, parent)

  -- Order Number: DOUBLE
  index, order_number = nse_nseegr_orderentry_nnfdirect_v1_3.order_number.dissect(buffer, index, packet, parent)

  -- Account Number: CHAR
  index, account_number = nse_nseegr_orderentry_nnfdirect_v1_3.account_number.dissect(buffer, index, packet, parent)

  -- Book Type: SHORT
  index, book_type = nse_nseegr_orderentry_nnfdirect_v1_3.book_type.dissect(buffer, index, packet, parent)

  -- Buy Sell: SHORT
  index, buy_sell = nse_nseegr_orderentry_nnfdirect_v1_3.buy_sell.dissect(buffer, index, packet, parent)

  -- Disclosed Vol: LONG
  index, disclosed_vol = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol.dissect(buffer, index, packet, parent)

  -- Disclosed Vol Remaining: LONG
  index, disclosed_vol_remaining = nse_nseegr_orderentry_nnfdirect_v1_3.disclosed_vol_remaining.dissect(buffer, index, packet, parent)

  -- Total Vol Remaining: LONG
  index, total_vol_remaining = nse_nseegr_orderentry_nnfdirect_v1_3.total_vol_remaining.dissect(buffer, index, packet, parent)

  -- Volume: LONG
  index, volume = nse_nseegr_orderentry_nnfdirect_v1_3.volume.dissect(buffer, index, packet, parent)

  -- Volume Filled Today: LONG
  index, volume_filled_today = nse_nseegr_orderentry_nnfdirect_v1_3.volume_filled_today.dissect(buffer, index, packet, parent)

  -- Price: LONG
  index, price = nse_nseegr_orderentry_nnfdirect_v1_3.price.dissect(buffer, index, packet, parent)

  -- Trigger Price: LONG
  index, trigger_price = nse_nseegr_orderentry_nnfdirect_v1_3.trigger_price.dissect(buffer, index, packet, parent)

  -- Good Till Date: LONG
  index, good_till_date = nse_nseegr_orderentry_nnfdirect_v1_3.good_till_date.dissect(buffer, index, packet, parent)

  -- Entry Date Time: LONG
  index, entry_date_time = nse_nseegr_orderentry_nnfdirect_v1_3.entry_date_time.dissect(buffer, index, packet, parent)

  -- Min Fill Aon: LONG
  index, min_fill_aon = nse_nseegr_orderentry_nnfdirect_v1_3.min_fill_aon.dissect(buffer, index, packet, parent)

  -- Last Modified: LONG
  index, last_modified = nse_nseegr_orderentry_nnfdirect_v1_3.last_modified.dissect(buffer, index, packet, parent)

  -- St Order Flags: Struct of 16 fields
  index, st_order_flags = nse_nseegr_orderentry_nnfdirect_v1_3.st_order_flags.dissect(buffer, index, packet, parent)

  -- Branch Id: SHORT
  index, branch_id = nse_nseegr_orderentry_nnfdirect_v1_3.branch_id.dissect(buffer, index, packet, parent)

  -- Trader Id: LONG
  index, trader_id = nse_nseegr_orderentry_nnfdirect_v1_3.trader_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Oe Remarks: CHAR
  index, oe_remarks = nse_nseegr_orderentry_nnfdirect_v1_3.oe_remarks.dissect(buffer, index, packet, parent)

  -- Settlor: CHAR
  index, settlor = nse_nseegr_orderentry_nnfdirect_v1_3.settlor.dissect(buffer, index, packet, parent)

  -- Pro Client: SHORT
  index, pro_client = nse_nseegr_orderentry_nnfdirect_v1_3.pro_client.dissect(buffer, index, packet, parent)

  -- Settlement Type: SHORT
  index, settlement_type = nse_nseegr_orderentry_nnfdirect_v1_3.settlement_type.dissect(buffer, index, packet, parent)

  -- Nnf Field: DOUBLE
  index, nnf_field = nse_nseegr_orderentry_nnfdirect_v1_3.nnf_field.dissect(buffer, index, packet, parent)

  -- Exec Time Stamp: DOUBLE
  index, exec_time_stamp = nse_nseegr_orderentry_nnfdirect_v1_3.exec_time_stamp.dissect(buffer, index, packet, parent)

  -- Second Reserved 4: CHAR
  if show.padding then
    index, second_reserved_4 = nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.second_reserved_4.size
  end

  -- Pan: CHAR
  index, pan = nse_nseegr_orderentry_nnfdirect_v1_3.pan.dissect(buffer, index, packet, parent)

  -- Algo Id: LONG
  index, algo_id = nse_nseegr_orderentry_nnfdirect_v1_3.algo_id.dissect(buffer, index, packet, parent)

  -- Reserved 2: SHORT
  if show.padding then
    index, reserved_2 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_2.size
  end

  -- Last Activity Reference: LONG LONG
  index, last_activity_reference = nse_nseegr_orderentry_nnfdirect_v1_3.last_activity_reference.dissect(buffer, index, packet, parent)

  -- Reserved 52: CHAR
  if show.padding then
    index, reserved_52 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_52.size
  end

  return index
end

-- Dissect: Order Entry In Message
nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.order_entry_in_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Gateway Router Request Message: Sent as GR_REQUEST

nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_request_message = {}

-- Size: Gateway Router Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_request_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.box_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.filler.size

-- Display: Gateway Router Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Gateway Router Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nseegr_orderentry_nnfdirect_v1_3.box_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Filler: CHAR
  if show.padding then
    index, filler = nse_nseegr_orderentry_nnfdirect_v1_3.filler.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.filler.size
  end

  return index
end

-- Dissect: Gateway Router Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.gateway_router_request_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Box Sign On Request Message: Sent as BOX_SIGN_ON_REQUEST_IN

nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_request_message = {}

-- Size: Box Sign On Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_request_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.box_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.session_key.size

-- Display: Box Sign On Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Box Sign On Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nseegr_orderentry_nnfdirect_v1_3.box_id.dissect(buffer, index, packet, parent)

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 5: CHAR
  if show.padding then
    index, reserved_5 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_5.size
  end

  -- Session Key: CHAR
  index, session_key = nse_nseegr_orderentry_nnfdirect_v1_3.session_key.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Box Sign On Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.box_sign_on_request_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Box Sign Off Message: Sent as BOX_SIGN_OFF

nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_off_message = {}

-- Size: Box Sign Off Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_off_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.box_id.size

-- Display: Box Sign Off Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_off_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Box Sign Off Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_off_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Box Id: SHORT
  index, box_id = nse_nseegr_orderentry_nnfdirect_v1_3.box_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Box Sign Off Message
nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_off_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.box_sign_off_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_off_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_off_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_off_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Inquiry Request Message: Sent as AUCTION_INQUIRY_IN

nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_request_message = {}

-- Size: Auction Inquiry Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_request_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.auction_no.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.page_indicator.size

-- Display: Auction Inquiry Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Inquiry Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sec Info: Struct of 2 fields
  index, sec_info = nse_nseegr_orderentry_nnfdirect_v1_3.sec_info.dissect(buffer, index, packet, parent)

  -- Auction No: SHORT
  index, auction_no = nse_nseegr_orderentry_nnfdirect_v1_3.auction_no.dissect(buffer, index, packet, parent)

  -- Page Indicator: CHAR
  index, page_indicator = nse_nseegr_orderentry_nnfdirect_v1_3.page_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Inquiry Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.auction_inquiry_request_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message Download Request Message: Sent as DOWNLOAD_REQUEST

nse_nseegr_orderentry_nnfdirect_v1_3.message_download_request_message = {}

-- Size: Message Download Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.message_download_request_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.size

-- Display: Message Download Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.message_download_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Download Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.message_download_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: DOUBLE
  index, sequence_number = nse_nseegr_orderentry_nnfdirect_v1_3.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Download Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.message_download_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.message_download_request_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.message_download_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.message_download_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.message_download_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Cancel On Logout Status Request Message: Sent as COL_USER_STATUS_CHANGE _IN

nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_request_message = {}

-- Size: Cancel On Logout Status Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_request_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.user_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.size

-- Display: Cancel On Logout Status Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Cancel On Logout Status Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- User Id: LONG
  index, user_id = nse_nseegr_orderentry_nnfdirect_v1_3.user_id.dissect(buffer, index, packet, parent)

  -- Colo User Bit: CHAR
  index, colo_user_bit = nse_nseegr_orderentry_nnfdirect_v1_3.colo_user_bit.dissect(buffer, index, packet, parent)

  -- Reserved 7: CHAR
  if show.padding then
    index, reserved_7 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_7.size
  end

  return index
end

-- Dissect: Cancel On Logout Status Request Message
nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.cancel_on_logout_status_request_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_request_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Branch Order Value Limit Update In Message: Sent as BRANCH_ORDER_LIMIT_UPDATE_IN

nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_in_message = {}

-- Size: Branch Order Value Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_in_message.size =
  nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch.size + 
  nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.size

-- Display: Branch Order Value Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_in_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Branch Order Value Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_in_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Broker Id: CHAR
  index, broker_id = nse_nseegr_orderentry_nnfdirect_v1_3.broker_id.dissect(buffer, index, packet, parent)

  -- Reserved 25: CHAR
  if show.padding then
    index, reserved_25 = nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.dissect(buffer, index, packet, parent)
  else
    index = index + nse_nseegr_orderentry_nnfdirect_v1_3.reserved_25.size
  end

  -- Branch: SHORT
  index, branch = nse_nseegr_orderentry_nnfdirect_v1_3.branch.dissect(buffer, index, packet, parent)

  -- Branch Limit: Struct of 4 fields
  index, branch_limit = nse_nseegr_orderentry_nnfdirect_v1_3.branch_limit.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Branch Order Value Limit Update In Message
nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_in_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.branch_order_value_limit_update_in_message, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_in_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_in_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_in_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Message Payload: Branch

nse_nseegr_orderentry_nnfdirect_v1_3.client_message_payload = {}

-- Dispatch: Client Message Payload
nse_nseegr_orderentry_nnfdirect_v1_3.client_message_payload.dispatch = {
  [5716] = nse_nseegr_orderentry_nnfdirect_v1_3.branch_order_value_limit_update_in_message.dissect,
  [5790] = nse_nseegr_orderentry_nnfdirect_v1_3.cancel_on_logout_status_request_message.dissect,
  [7000] = nse_nseegr_orderentry_nnfdirect_v1_3.message_download_request_message.dissect,
  [18016] = nse_nseegr_orderentry_nnfdirect_v1_3.auction_inquiry_request_message.dissect,
  [20322] = nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_off_message.dissect,
  [23000] = nse_nseegr_orderentry_nnfdirect_v1_3.box_sign_on_request_message.dissect,
  [2400] = nse_nseegr_orderentry_nnfdirect_v1_3.gateway_router_request_message.dissect,
  [2000] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.dissect,
  [2040] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.dissect,
  [2062] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.dissect,
  [2070] = nse_nseegr_orderentry_nnfdirect_v1_3.order_entry_in_message.dissect,
  [5721] = nse_nseegr_orderentry_nnfdirect_v1_3.order_limit_update_in_message.dissect,
  [5738] = nse_nseegr_orderentry_nnfdirect_v1_3.password_reset_in_message.dissect,
  [2300] = nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_in_message.dissect,
  [5723] = nse_nseegr_orderentry_nnfdirect_v1_3.sign_on_request_in_message.dissect,
  [5440] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_in_message.dissect,
  [5445] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_inquiry_in_message.dissect,
  [7300] = nse_nseegr_orderentry_nnfdirect_v1_3.update_local_database_request_message.dissect,
  [5792] = nse_nseegr_orderentry_nnfdirect_v1_3.trade_modification_cancellation_status_request_message.dissect,
  [5424] = nse_nseegr_orderentry_nnfdirect_v1_3.user_unlock_request_message.dissect,
  [5719] = nse_nseegr_orderentry_nnfdirect_v1_3.user_order_value_limit_update_in_message.dissect,
  [1600] = nse_nseegr_orderentry_nnfdirect_v1_3.system_information_request_message.dissect,
}

-- Dissect: Client Message Payload
nse_nseegr_orderentry_nnfdirect_v1_3.client_message_payload.dissect = function(buffer, offset, packet, parent, transaction_code)
  local dissect = nse_nseegr_orderentry_nnfdirect_v1_3.client_message_payload.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Message Data: The message data the firm sends, a Message Header first, as every
-- interactive message has; on an encrypting connection, what is encrypted

nse_nseegr_orderentry_nnfdirect_v1_3.client_message_data = {}

-- Calculate size of: Client Message Data
nse_nseegr_orderentry_nnfdirect_v1_3.client_message_data.size = function(buffer, offset)
  local index = 0

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.message_header.size

  -- Calculate runtime size of Client Message Payload field
  local client_message_payload_offset = offset + index
  local client_message_payload_type = buffer(client_message_payload_offset - 40, 2):int()
  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.client_message_payload.size(buffer, client_message_payload_offset, client_message_payload_type)

  return index
end

-- Display: Client Message Data
nse_nseegr_orderentry_nnfdirect_v1_3.client_message_data.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Message Data
nse_nseegr_orderentry_nnfdirect_v1_3.client_message_data.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Header: Struct of 9 fields
  index, message_header = nse_nseegr_orderentry_nnfdirect_v1_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Client Message Payload: Runtime Type with 17 branches
  index = nse_nseegr_orderentry_nnfdirect_v1_3.client_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Client Message Data
nse_nseegr_orderentry_nnfdirect_v1_3.client_message_data.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.client_message_data, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.client_message_data.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.client_message_data.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.client_message_data.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Session Packet: Every packet the firm sends after its registration

nse_nseegr_orderentry_nnfdirect_v1_3.client_session_packet = {}

-- Calculate size of: Client Session Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_session_packet.size = function(buffer, offset)
  local index = 0

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.checksum.size

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.client_message_data.size(buffer, offset + index)

  return index
end

-- Display: Client Session Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_session_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Session Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_session_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Checksum: 16 Byte
  index, checksum = nse_nseegr_orderentry_nnfdirect_v1_3.checksum.dissect(buffer, index, packet, parent)

  -- Client Message Data: Struct of 2 fields
  index, client_message_data = nse_nseegr_orderentry_nnfdirect_v1_3.client_message_data.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Session Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_session_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.client_session_packet, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.client_session_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.client_session_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.client_session_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Registration Packet: Secure Box Registration Request, the firm's first packet on the
-- connection, never encrypted

nse_nseegr_orderentry_nnfdirect_v1_3.client_registration_packet = {}

-- Calculate size of: Client Registration Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_registration_packet.size = function(buffer, offset)
  local index = 0

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.size

  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.message_header.size

  -- Calculate runtime size of Client Message Payload field
  local client_message_payload_offset = offset + index
  local client_message_payload_type = buffer(client_message_payload_offset - 40, 2):int()
  index = index + nse_nseegr_orderentry_nnfdirect_v1_3.client_message_payload.size(buffer, client_message_payload_offset, client_message_payload_type)

  return index
end

-- Display: Client Registration Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_registration_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Registration Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_registration_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Registration Checksum: 16 Byte
  index, registration_checksum = nse_nseegr_orderentry_nnfdirect_v1_3.registration_checksum.dissect(buffer, index, packet, parent)

  -- Message Header: Struct of 9 fields
  index, message_header = nse_nseegr_orderentry_nnfdirect_v1_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Transaction Code
  local transaction_code = buffer(index - 40, 2):int()

  -- Client Message Payload: Runtime Type with 17 branches
  index = nse_nseegr_orderentry_nnfdirect_v1_3.client_message_payload.dissect(buffer, index, packet, parent, transaction_code)

  return index
end

-- Dissect: Client Registration Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_registration_packet.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.client_registration_packet, buffer(offset, 0))
    local index = nse_nseegr_orderentry_nnfdirect_v1_3.client_registration_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.client_registration_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nse_nseegr_orderentry_nnfdirect_v1_3.client_registration_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Packet Body: Branch

nse_nseegr_orderentry_nnfdirect_v1_3.client_packet_body = {}

-- Dispatch: Client Packet Body
nse_nseegr_orderentry_nnfdirect_v1_3.client_packet_body.dispatch = {
  [23008] = nse_nseegr_orderentry_nnfdirect_v1_3.client_registration_packet.dissect,
}

-- Dissect: Client Packet Body
nse_nseegr_orderentry_nnfdirect_v1_3.client_packet_body.dissect = function(buffer, offset, packet, parent)
  local transaction_code = buffer(offset + 16, 2):int()
  local dissect = nse_nseegr_orderentry_nnfdirect_v1_3.client_packet_body.dispatch[transaction_code]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Dissect Client Session Packet
  return nse_nseegr_orderentry_nnfdirect_v1_3.client_session_packet.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Client Direct Packet: One framed interactive message sent by the firm

nse_nseegr_orderentry_nnfdirect_v1_3.client_direct_packet = {}

-- Display: Client Direct Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_direct_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Direct Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_direct_packet.fields = function(buffer, offset, packet, parent, size_of_client_direct_packet)
  local index = offset

  -- Packet Header: Struct of 2 fields
  index, packet_header = nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.dissect(buffer, index, packet, parent)

  -- Client Packet Body: Runtime Type with 2 branches
  index = nse_nseegr_orderentry_nnfdirect_v1_3.client_packet_body.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Direct Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_direct_packet.dissect = function(buffer, offset, packet, parent, size_of_client_direct_packet)
  local index = offset + size_of_client_direct_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.fields.client_direct_packet, buffer(offset, 0))
    local decoded, failure = pcall(nse_nseegr_orderentry_nnfdirect_v1_3.client_direct_packet.fields, bounded, offset, packet, parent, size_of_client_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.undecoded, "Client Direct Packet does not decode within its "..size_of_client_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Direct Packet reads "..(failure - offset).." of its "..size_of_client_direct_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_direct_packet)
    local display = nse_nseegr_orderentry_nnfdirect_v1_3.client_direct_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nse_nseegr_orderentry_nnfdirect_v1_3.client_direct_packet.fields, bounded, offset, packet, parent, size_of_client_direct_packet)
    if not decoded then
      undecoded(failure, parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.undecoded, "Client Direct Packet does not decode within its "..size_of_client_direct_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Direct Packet reads "..(failure - offset).." of its "..size_of_client_direct_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Direct Packet
local client_direct_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint()

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: Nnf direct interface Tcp block of one or more packets sent by the firm

nse_nseegr_orderentry_nnfdirect_v1_3.client_packet = {}

-- Verify required size of Tcp packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nse_nseegr_orderentry_nnfdirect_v1_3.packet_header.size + 16 + nse_nseegr_orderentry_nnfdirect_v1_3.transaction_code.size
end

-- Dissect Client Packet
nse_nseegr_orderentry_nnfdirect_v1_3.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Direct Packet
  local end_of_payload = buffer:len()

  -- Client Direct Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_direct_packet = client_direct_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_direct_packet < 6 then
      parent:add_proto_expert_info(omi_nse_nseegr_orderentry_nnfdirect_v1_3.experts.packet_length_too_small, "Client Direct Packet of "..size_of_client_direct_packet.." bytes ends inside its Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_direct_packet):tvb()
      index = nse_nseegr_orderentry_nnfdirect_v1_3.client_direct_packet.dissect(frame, index, packet, parent, size_of_client_direct_packet)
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
function omi_nse_nseegr_orderentry_nnfdirect_v1_3.init()
end

-- Connection roles for Nse NseEgr OrderEntry NnfDirect 1.3: Client is the initiator, Server is the acceptor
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
nse_nseegr_orderentry_nnfdirect_v1_3.role = function(packet, buffer)
  if omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.acceptor_port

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
    if buffer ~= nil and not nse_nseegr_orderentry_nnfdirect_v1_3.client_packet.fingerprint(buffer) and nse_nseegr_orderentry_nnfdirect_v1_3.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nse_nseegr_orderentry_nnfdirect_v1_3.prefs.swap_sides then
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
nse_nseegr_orderentry_nnfdirect_v1_3.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nse NseEgr OrderEntry NnfDirect 1.3
function omi_nse_nseegr_orderentry_nnfdirect_v1_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nse_nseegr_orderentry_nnfdirect_v1_3.name

  local role = nse_nseegr_orderentry_nnfdirect_v1_3.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3, buffer(), omi_nse_nseegr_orderentry_nnfdirect_v1_3.description, "("..buffer:len().." Bytes)")
    return nse_nseegr_orderentry_nnfdirect_v1_3.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nse_nseegr_orderentry_nnfdirect_v1_3, buffer(), omi_nse_nseegr_orderentry_nnfdirect_v1_3.description, "("..buffer:len().." Bytes)")
  return nse_nseegr_orderentry_nnfdirect_v1_3.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nse_nseegr_orderentry_nnfdirect_v1_3.client_packet.fingerprint = function(buffer)
  if buffer:len() < 24 then
    return false
  end

  local transaction_code = buffer(22, 2):int()

  -- Client Registration Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if transaction_code == 23008 then
    if buffer:len() < 24 then
      return false
    end

    local transaction_code = buffer(22, 2):int()

    -- Branch Order Value Limit Update In Message
    if transaction_code == 5716 then
      return true
    end

    -- Cancel On Logout Status Request Message
    if transaction_code == 5790 then
      return true
    end

    -- Message Download Request Message
    if transaction_code == 7000 then
      return true
    end

    -- Auction Inquiry Request Message
    if transaction_code == 18016 then
      return true
    end

    -- Box Sign Off Message
    if transaction_code == 20322 then
      return true
    end

    -- Box Sign On Request Message
    if transaction_code == 23000 then
      return true
    end

    -- Gateway Router Request Message
    if transaction_code == 2400 then
      return true
    end

    -- Order Entry In Message
    if transaction_code == 2000 then
      return true
    end

    -- Order Entry In Message
    if transaction_code == 2040 then
      return true
    end

    -- Order Entry In Message
    if transaction_code == 2062 then
      return true
    end

    -- Order Entry In Message
    if transaction_code == 2070 then
      return true
    end

    -- Order Limit Update In Message
    if transaction_code == 5721 then
      return true
    end

    -- Password Reset In Message
    if transaction_code == 5738 then
      return true
    end

    -- Sign On Request In Message
    if transaction_code == 2300 then
      return true
    end

    -- Sign On Request In Message
    if transaction_code == 5723 then
      return true
    end

    -- Trade Inquiry In Message
    if transaction_code == 5440 then
      return true
    end

    -- Trade Inquiry In Message
    if transaction_code == 5445 then
      return true
    end

    -- Update Local Database Request Message
    if transaction_code == 7300 then
      return true
    end

    -- Trade Modification Cancellation Status Request Message
    if transaction_code == 5792 then
      return true
    end

    -- User Unlock Request Message
    if transaction_code == 5424 then
      return true
    end

    -- User Order Value Limit Update In Message
    if transaction_code == 5719 then
      return true
    end

    -- System Information Request Message
    if transaction_code == 1600 then
      return true
    end

    return false
  end

  -- Client Session Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if buffer:len() < 24 then
    return false
  end

  local transaction_code = buffer(22, 2):int()

  -- Branch Order Value Limit Update In Message
  if transaction_code == 5716 then
    return true
  end

  -- Cancel On Logout Status Request Message
  if transaction_code == 5790 then
    return true
  end

  -- Message Download Request Message
  if transaction_code == 7000 then
    return true
  end

  -- Auction Inquiry Request Message
  if transaction_code == 18016 then
    return true
  end

  -- Box Sign Off Message
  if transaction_code == 20322 then
    return true
  end

  -- Box Sign On Request Message
  if transaction_code == 23000 then
    return true
  end

  -- Gateway Router Request Message
  if transaction_code == 2400 then
    return true
  end

  -- Order Entry In Message
  if transaction_code == 2000 then
    return true
  end

  -- Order Entry In Message
  if transaction_code == 2040 then
    return true
  end

  -- Order Entry In Message
  if transaction_code == 2062 then
    return true
  end

  -- Order Entry In Message
  if transaction_code == 2070 then
    return true
  end

  -- Order Limit Update In Message
  if transaction_code == 5721 then
    return true
  end

  -- Password Reset In Message
  if transaction_code == 5738 then
    return true
  end

  -- Sign On Request In Message
  if transaction_code == 2300 then
    return true
  end

  -- Sign On Request In Message
  if transaction_code == 5723 then
    return true
  end

  -- Trade Inquiry In Message
  if transaction_code == 5440 then
    return true
  end

  -- Trade Inquiry In Message
  if transaction_code == 5445 then
    return true
  end

  -- Update Local Database Request Message
  if transaction_code == 7300 then
    return true
  end

  -- Trade Modification Cancellation Status Request Message
  if transaction_code == 5792 then
    return true
  end

  -- User Unlock Request Message
  if transaction_code == 5424 then
    return true
  end

  -- User Order Value Limit Update In Message
  if transaction_code == 5719 then
    return true
  end

  -- System Information Request Message
  if transaction_code == 1600 then
    return true
  end


  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nse_nseegr_orderentry_nnfdirect_v1_3.server_packet.fingerprint = function(buffer)
  if buffer:len() < 24 then
    return false
  end

  local transaction_code = buffer(22, 2):int()

  -- Server Registration Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if transaction_code == 23009 then
    if buffer:len() < 24 then
      return false
    end

    local transaction_code = buffer(22, 2):int()

    -- Auction Inquiry Response Message
    if transaction_code == 18017 then
      return true
    end

    -- Branch Order Value Limit Update Out Message
    if transaction_code == 5717 then
      return true
    end

    -- Cancel On Logout Status Response Message
    if transaction_code == 5791 then
      return true
    end

    -- Error Response Message
    if transaction_code == 2302 then
      return true
    end

    -- Secure Box Registration Request Message
    if transaction_code == 23008 then
      return true
    end

    -- Box Sign On Response Message
    if transaction_code == 23001 then
      return true
    end

    -- Gateway Router Response Message
    if transaction_code == 2401 then
      return true
    end

    -- Control Message To Trader Message
    if transaction_code == 5295 then
      return true
    end

    -- Trade Confirmation Message
    if transaction_code == 2212 then
      return true
    end

    -- Trade Confirmation Message
    if transaction_code == 2222 then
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

    -- Order Entry Out Message
    if transaction_code == 2012 then
      return true
    end

    -- Order Entry Out Message
    if transaction_code == 2042 then
      return true
    end

    -- Order Entry Out Message
    if transaction_code == 2061 then
      return true
    end

    -- Order Entry Out Message
    if transaction_code == 2072 then
      return true
    end

    -- Order Entry Out Message
    if transaction_code == 2073 then
      return true
    end

    -- Order Entry Out Message
    if transaction_code == 2074 then
      return true
    end

    -- Order Entry Out Message
    if transaction_code == 2075 then
      return true
    end

    -- Order Entry Out Message
    if transaction_code == 2170 then
      return true
    end

    -- Order Entry Out Message
    if transaction_code == 2231 then
      return true
    end

    -- Order Entry Out Message
    if transaction_code == 9002 then
      return true
    end

    -- Order Entry Short Message
    if transaction_code == 2001 then
      return true
    end

    -- Order Entry Short Message
    if transaction_code == 2071 then
      return true
    end

    -- Order Limit Update Out Message
    if transaction_code == 5722 then
      return true
    end

    -- Password Reset Out Message
    if transaction_code == 5739 then
      return true
    end

    -- Security Status Change Message
    if transaction_code == 18130 then
      return true
    end

    -- Security Status Change Message
    if transaction_code == 18707 then
      return true
    end

    -- Security Master Change Message
    if transaction_code == 18720 then
      return true
    end

    -- Sign On Request Out Message
    if transaction_code == 5724 then
      return true
    end

    -- Sign On Response Message
    if transaction_code == 2301 then
      return true
    end

    -- System Information Message
    if transaction_code == 1601 then
      return true
    end

    -- System Information Message
    if transaction_code == 7321 then
      return true
    end

    -- Trade Inquiry Out Message
    if transaction_code == 2223 then
      return true
    end

    -- Trade Inquiry Out Message
    if transaction_code == 5441 then
      return true
    end

    -- Update Local Database Header Message
    if transaction_code == 7307 then
      return true
    end

    -- Update Local Database Trailer Message
    if transaction_code == 7308 then
      return true
    end

    -- User Unlock Approval Rejection Message
    if transaction_code == 5575 then
      return true
    end

    -- User Unlock Approval Rejection Message
    if transaction_code == 5579 then
      return true
    end

    -- User Unlock Requested Response Message
    if transaction_code == 5425 then
      return true
    end

    -- User Order Value Limit Update Out Message
    if transaction_code == 5720 then
      return true
    end

    -- Trade Modification Cancellation Status Response Message
    if transaction_code == 5793 then
      return true
    end

    -- Sign Off Confirmation Message
    if transaction_code == 2321 then
      return true
    end

    -- Header Record Message
    if transaction_code == 7011 then
      return true
    end

    -- Message Record Message
    if transaction_code == 7021 then
      return true
    end

    -- Trailer Record Message
    if transaction_code == 7031 then
      return true
    end

    -- Secure Box Registration Response Message
    if transaction_code == 23009 then
      return true
    end

    -- Update Local Database Data Message
    if transaction_code == 7304 then
      return true
    end

    return false
  end

  -- Server Session Packet: carries the application messages, which tell this protocol from others sharing the session framing
  if buffer:len() < 24 then
    return false
  end

  local transaction_code = buffer(22, 2):int()

  -- Auction Inquiry Response Message
  if transaction_code == 18017 then
    return true
  end

  -- Branch Order Value Limit Update Out Message
  if transaction_code == 5717 then
    return true
  end

  -- Cancel On Logout Status Response Message
  if transaction_code == 5791 then
    return true
  end

  -- Error Response Message
  if transaction_code == 2302 then
    return true
  end

  -- Secure Box Registration Request Message
  if transaction_code == 23008 then
    return true
  end

  -- Box Sign On Response Message
  if transaction_code == 23001 then
    return true
  end

  -- Gateway Router Response Message
  if transaction_code == 2401 then
    return true
  end

  -- Control Message To Trader Message
  if transaction_code == 5295 then
    return true
  end

  -- Trade Confirmation Message
  if transaction_code == 2212 then
    return true
  end

  -- Trade Confirmation Message
  if transaction_code == 2222 then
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

  -- Order Entry Out Message
  if transaction_code == 2012 then
    return true
  end

  -- Order Entry Out Message
  if transaction_code == 2042 then
    return true
  end

  -- Order Entry Out Message
  if transaction_code == 2061 then
    return true
  end

  -- Order Entry Out Message
  if transaction_code == 2072 then
    return true
  end

  -- Order Entry Out Message
  if transaction_code == 2073 then
    return true
  end

  -- Order Entry Out Message
  if transaction_code == 2074 then
    return true
  end

  -- Order Entry Out Message
  if transaction_code == 2075 then
    return true
  end

  -- Order Entry Out Message
  if transaction_code == 2170 then
    return true
  end

  -- Order Entry Out Message
  if transaction_code == 2231 then
    return true
  end

  -- Order Entry Out Message
  if transaction_code == 9002 then
    return true
  end

  -- Order Entry Short Message
  if transaction_code == 2001 then
    return true
  end

  -- Order Entry Short Message
  if transaction_code == 2071 then
    return true
  end

  -- Order Limit Update Out Message
  if transaction_code == 5722 then
    return true
  end

  -- Password Reset Out Message
  if transaction_code == 5739 then
    return true
  end

  -- Security Status Change Message
  if transaction_code == 18130 then
    return true
  end

  -- Security Status Change Message
  if transaction_code == 18707 then
    return true
  end

  -- Security Master Change Message
  if transaction_code == 18720 then
    return true
  end

  -- Sign On Request Out Message
  if transaction_code == 5724 then
    return true
  end

  -- Sign On Response Message
  if transaction_code == 2301 then
    return true
  end

  -- System Information Message
  if transaction_code == 1601 then
    return true
  end

  -- System Information Message
  if transaction_code == 7321 then
    return true
  end

  -- Trade Inquiry Out Message
  if transaction_code == 2223 then
    return true
  end

  -- Trade Inquiry Out Message
  if transaction_code == 5441 then
    return true
  end

  -- Update Local Database Header Message
  if transaction_code == 7307 then
    return true
  end

  -- Update Local Database Trailer Message
  if transaction_code == 7308 then
    return true
  end

  -- User Unlock Approval Rejection Message
  if transaction_code == 5575 then
    return true
  end

  -- User Unlock Approval Rejection Message
  if transaction_code == 5579 then
    return true
  end

  -- User Unlock Requested Response Message
  if transaction_code == 5425 then
    return true
  end

  -- User Order Value Limit Update Out Message
  if transaction_code == 5720 then
    return true
  end

  -- Trade Modification Cancellation Status Response Message
  if transaction_code == 5793 then
    return true
  end

  -- Sign Off Confirmation Message
  if transaction_code == 2321 then
    return true
  end

  -- Header Record Message
  if transaction_code == 7011 then
    return true
  end

  -- Message Record Message
  if transaction_code == 7021 then
    return true
  end

  -- Trailer Record Message
  if transaction_code == 7031 then
    return true
  end

  -- Secure Box Registration Response Message
  if transaction_code == 23009 then
    return true
  end

  -- Update Local Database Data Message
  if transaction_code == 7304 then
    return true
  end


  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nse NseEgr OrderEntry NnfDirect 1.3 (Tcp)
local function omi_nse_nseegr_orderentry_nnfdirect_v1_3_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nse_nseegr_orderentry_nnfdirect_v1_3.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nse_nseegr_orderentry_nnfdirect_v1_3.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nse_nseegr_orderentry_nnfdirect_v1_3
  omi_nse_nseegr_orderentry_nnfdirect_v1_3.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nse NseEgr OrderEntry NnfDirect 1.3 (Tcp)
local function omi_nse_nseegr_orderentry_nnfdirect_v1_3_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nse_nseegr_orderentry_nnfdirect_v1_3.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nse_nseegr_orderentry_nnfdirect_v1_3.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nse_nseegr_orderentry_nnfdirect_v1_3
  omi_nse_nseegr_orderentry_nnfdirect_v1_3.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nse NseEgr OrderEntry NnfDirect 1.3 (Tcp): apply the heuristic of the sender's connection role
local function omi_nse_nseegr_orderentry_nnfdirect_v1_3_tcp_heuristic(buffer, packet, parent)
  local role = nse_nseegr_orderentry_nnfdirect_v1_3.role(packet)
  local initiator = omi_nse_nseegr_orderentry_nnfdirect_v1_3_tcp_initiator_heuristic
  local acceptor = omi_nse_nseegr_orderentry_nnfdirect_v1_3_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nse_nseegr_orderentry_nnfdirect_v1_3.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nse_nseegr_orderentry_nnfdirect_v1_3.swap(packet)

  return false
end

-- Register Heuristics for Nse NseEgr OrderEntry NnfDirect 1.3
omi_nse_nseegr_orderentry_nnfdirect_v1_3:register_heuristic("tcp", omi_nse_nseegr_orderentry_nnfdirect_v1_3_tcp_heuristic)

-- Register Nse NseEgr OrderEntry NnfDirect 1.3 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nse_nseegr_orderentry_nnfdirect_v1_3)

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
